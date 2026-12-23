import os
import struct

EXES = [
    "ImageMix.exe",
    "Imxinput.exe",
    "ImxLay.exe",
    "PartialMovieEdit.exe",
    "IMxVCDDVD.exe",
]

XP_DIR = r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer"
APP_DIR = r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11\app"


def align_up(v, a):
    return (v + a - 1) & ~(a - 1)


def add_compat_import(src_path, dst_path):
    raw = bytearray(open(src_path, "rb").read())
    e_lfanew = struct.unpack_from("<I", raw, 0x3C)[0]
    nsec = struct.unpack_from("<H", raw, e_lfanew + 6)[0]
    opt_sz = struct.unpack_from("<H", raw, e_lfanew + 20)[0]
    opt_off = e_lfanew + 24

    sec_align, file_align = struct.unpack_from("<II", raw, opt_off + 32)
    size_img, size_hdr = struct.unpack_from("<II", raw, opt_off + 56)
    imp_rva, imp_size = struct.unpack_from("<II", raw, opt_off + 96 + 8)

    sec_off = opt_off + opt_sz
    secs = []
    for i in range(nsec):
        off = sec_off + i * 40
        name, vsz, va, rsz, rptr = struct.unpack_from("<8sIIII", raw, off)
        chars, = struct.unpack_from("<I", raw, off + 36)
        secs.append((name, vsz, va, rsz, rptr, chars))

    def rva_to_off(rva):
        for _, vsz, va, rsz, rptr, _ in secs:
            span = max(vsz, rsz)
            if va <= rva < va + span:
                return rva - va + rptr
        raise ValueError(f"RVA 0x{rva:X} not in section")

    # Gather existing 20-byte IMAGE_IMPORT_DESCRIPTORs
    imp_off = rva_to_off(imp_rva)
    old_descs = []
    pos = imp_off
    while pos + 20 <= len(raw):
        d = bytes(raw[pos : pos + 20])
        if d == b"\x00" * 20:
            break
        old_descs.append(d)
        pos += 20

    last_name, last_vsz, last_va, last_rsz, last_rptr, _ = secs[-1]
    new_va = align_up(max(size_img, last_va + last_vsz), sec_align)
    new_rptr = align_up(last_rptr + last_rsz, file_align)
    if new_rptr > len(raw):
        raw.extend(b"\x00" * (new_rptr - len(raw)))

    # Build .imxc section layout:
    # [0 .. (N+2)*20) : new descriptor table (ImxCompat.dll first, then old_descs, then 20-byte null)
    desc_table_len = (len(old_descs) + 2) * 20
    cur = align_up(desc_table_len, 4)
    ilt_off = cur
    iat_off = cur + 8
    name_off = cur + 16
    dll_bytes = b"ImxCompat.dll\x00"
    hint_off = align_up(name_off + len(dll_bytes), 2)
    hint_bytes = b"\x00\x00ImxCompatInit\x00"

    total_used = hint_off + len(hint_bytes)
    new_rsz = align_up(total_used, file_align)
    new_vsz = align_up(total_used, sec_align)
    sec_buf = bytearray(new_rsz)

    # Descriptor 0: ImxCompat.dll
    struct.pack_into("<IIIII", sec_buf, 0,
                     new_va + ilt_off, 0, 0, new_va + name_off, new_va + iat_off)
    for idx, od in enumerate(old_descs):
        sec_buf[(idx + 1) * 20 : (idx + 2) * 20] = od

    struct.pack_into("<II", sec_buf, ilt_off, new_va + hint_off, 0)
    struct.pack_into("<II", sec_buf, iat_off, new_va + hint_off, 0)
    sec_buf[name_off : name_off + len(dll_bytes)] = dll_bytes
    sec_buf[hint_off : hint_off + len(hint_bytes)] = hint_bytes

    # Write new section header
    hdr_end = sec_off + nsec * 40
    assert hdr_end + 40 <= size_hdr, f"No header space in {src_path}"
    struct.pack_into("<8sIIIIIIHHI", raw, hdr_end,
                     b".imxc\x00\x00\x00", new_vsz, new_va, new_rsz, new_rptr,
                     0, 0, 0, 0, 0xC0000040)

    # Update PE headers
    struct.pack_into("<H", raw, e_lfanew + 6, nsec + 1)
    struct.pack_into("<I", raw, opt_off + 56, align_up(new_va + new_vsz, sec_align))
    struct.pack_into("<I", raw, opt_off + 64, 0)  # CheckSum = 0
    struct.pack_into("<II", raw, opt_off + 96 + 8, new_va, desc_table_len)
    struct.pack_into("<II", raw, opt_off + 96 + 11 * 8, 0, 0)  # Clear BOUND_IMPORT

    raw.extend(sec_buf)
    open(dst_path, "wb").write(raw)
    print(f"Patched {os.path.basename(dst_path)}: added .imxc at VA=0x{new_va:X}, imports={len(old_descs)+1}")


if __name__ == "__main__":
    for exe in EXES:
        src = os.path.join(XP_DIR, exe)
        dst = os.path.join(APP_DIR, exe)
        add_compat_import(src, dst)
