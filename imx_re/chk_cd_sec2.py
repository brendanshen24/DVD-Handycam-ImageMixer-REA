import struct
raw = open(r"C:\Program Files (x86)\PIXELA\ImageMixer\CdControl00.pii", "rb").read()
e_lfanew = struct.unpack_from("<I", raw, 0x3C)[0]
nsec = struct.unpack_from("<H", raw, e_lfanew + 6)[0]
opt_sz = struct.unpack_from("<H", raw, e_lfanew + 20)[0]
img_base, = struct.unpack_from("<I", raw, e_lfanew + 24 + 28)
dll_chars, = struct.unpack_from("<H", raw, e_lfanew + 24 + 70)
print(f"ImageBase=0x{img_base:08X} DllChars=0x{dll_chars:04X}")
off = e_lfanew + 24 + opt_sz
nul = b"\x00"
for i in range(nsec):
    name, vsz, va, rsz, rptr = struct.unpack_from("<8sIIII", raw, off + i*40)
    chars, = struct.unpack_from("<I", raw, off + i*40 + 36)
    sname = name.rstrip(nul).decode(errors="ignore")
    print(f"  {sname:8s} VA=0x{va:08X} VSize=0x{vsz:08X} RPtr=0x{rptr:08X} RSize=0x{rsz:08X} Chars=0x{chars:08X}")
