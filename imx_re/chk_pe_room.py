import os, struct

XP = r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer"
for exe in ["ImageMix.exe", "Imxinput.exe", "ImxLay.exe", "PartialMovieEdit.exe", "IMxVCDDVD.exe"]:
    p = os.path.join(XP, exe)
    raw = open(p, "rb").read()
    e_lfanew = struct.unpack_from("<I", raw, 0x3C)[0]
    nsec = struct.unpack_from("<H", raw, e_lfanew + 6)[0]
    opt_sz = struct.unpack_from("<H", raw, e_lfanew + 20)[0]
    size_img, size_hdr = struct.unpack_from("<II", raw, e_lfanew + 24 + 56)
    sec_off = e_lfanew + 24 + opt_sz
    sec_end = sec_off + nsec * 40
    free_hdr = size_hdr - sec_end
    dirs = [struct.unpack_from("<II", raw, e_lfanew + 24 + 96 + i*8) for i in range(16)]
    last_sec = struct.unpack_from("<8sIIII", raw, sec_off + (nsec-1)*40)
    raw_end = last_sec[4] + last_sec[3]
    print(f"{exe}: file={len(raw)} raw_end={raw_end} overlay={len(raw)-raw_end} free_hdr={free_hdr} SizeOfImg=0x{size_img:X}")
    print(f"  IMP={hex(dirs[1][0])},{hex(dirs[1][1])} RSRC={hex(dirs[2][0])} BOUND={hex(dirs[11][0])},{hex(dirs[11][1])} IAT={hex(dirs[12][0])},{hex(dirs[12][1])}")
