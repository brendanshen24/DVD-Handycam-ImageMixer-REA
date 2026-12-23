import os, re, struct

dis = r"D:\imx_re\disasm"

print("=== 1. Check exports of DVDRCTRL, PxDVDMRd, VroToMpeg, DVDDataC, PxNT2KCL, dvdcdlib ===")
for fn in ["DVDRCTRL_ann.asm", "PxDVDMRd_ann.asm", "VroToMpeg_dll_ann.asm", "DVDDataC_dll_ann.asm", "PxNT2KCL_ann.asm", "dvdcdlib_dll_ann.asm"]:
    p = os.path.join(dis, fn)
    exps = []
    for l in open(p, 'r', encoding='utf-8', errors='replace'):
        if l.startswith("; === EXPORT:"):
            exps.append(l.strip().replace("; === EXPORT: ", "").replace(" ===", ""))
    print(f"{fn} ({len(exps)} exports): {exps[:30]}" + (" ..." if len(exps)>30 else ""))

print("\n=== 2. Check SetScrollInfo / ShowScrollBar patterns across all UI EXEs/PIIs ===")
for fn in ["ImageMix_ann.asm", "ImxLay_exe_ann.asm", "IMxVCDDVD_exe_ann.asm", "PartialMovieEdit_exe_ann.asm", "DVDControl00_ann.asm", "CdControl00_pii_ann.asm", "FileControl00_pii_ann.asm"]:
    p = os.path.join(dis, fn)
    lines = open(p, 'r', encoding='utf-8', errors='replace').read().splitlines()
    hits = []
    for i, l in enumerate(lines):
        if 'ShowScrollBar' in l or 'SetScrollInfo' in l:
            hits.append(f"L{i+1}:{l.strip()}")
    if hits:
        print(f"{fn}: {len(hits)} hits -> {hits[:8]}")

print("\n=== 3. Check .ax DLL internal CLSID / Filter strings ===")
xp = r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer"
for f in sorted(os.listdir(xp)):
    if f.lower().endswith('.ax'):
        raw = open(os.path.join(xp, f), 'rb').read()
        u16 = [s.decode('utf-16le') for s in re.findall(rb'(?:[ -~]\x00){4,}', raw)]
        asc = [s.decode('ascii') for s in re.findall(rb'[ -~]{5,}', raw)]
        clsids = [s for s in u16+asc if '{' in s and '-' in s]
        names = [s for s in u16+asc if any(k in s.lower() for k in ['pixela', 'sony', 'mpeg', 'ac3', 'splitter', 'dump', 'bmp', 'mux', 'filter'])]
        print(f"  {f}: clsids={list(dict.fromkeys(clsids))[:6]} | names={list(dict.fromkeys(names))[:6]}")
