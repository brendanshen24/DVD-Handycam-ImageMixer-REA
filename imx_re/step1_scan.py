import os, glob, json, re

print("=== D:\\imx_re CONTENTS ===")
for entry in sorted(os.listdir(r"D:\imx_re")):
    p = os.path.join(r"D:\imx_re", entry)
    sz = os.path.getsize(p) if os.path.isfile(p) else -1
    print(f"  {entry} ({'dir' if sz < 0 else f'{sz}B'})")

print("\n=== XP_EXTRACT TOP-LEVEL SIZES ===")
xp_base = r"D:\imx_re\xp_extract"
for root, dirs, files in os.walk(xp_base):
    if root.count(os.sep) - xp_base.count(os.sep) <= 2:
        tot = sum(os.path.getsize(os.path.join(r, f)) for r, _, fs in os.walk(root) for f in fs)
        print(f"  {os.path.relpath(root, xp_base)}: {tot/1024/1024:.2f} MB")

print("\n=== VALID REA EVIDENCE IDs ===")
for p in sorted(glob.glob(r"D:\imx_re\rea_evidence\*.json")):
    try:
        d = json.load(open(p, "r", encoding="utf-8-sig"))
        if "error" in d:
            continue
        ev = d.get("evidence_id", "")
        nr = d.get("normalized_result", {})
        if isinstance(nr, dict):
            extra = ""
            if "imports" in nr:
                dlls = [x.get("dll") for x in nr.get("imports", [])]
                extra = f"dlls={len(dlls)} {dlls[:6]}"
            elif "exports" in nr:
                exps = nr.get("exports", [])
                extra = f"exports={len(exps)}"
            print(f"  {os.path.basename(p)}: {ev} | {extra}")
    except Exception as e:
        print(f"  {os.path.basename(p)}: ERR {e}")

print("\n=== KEY PATTERN LINE SEARCH IN *_ann.asm ===")
targets = {
    "CdControl00_pii_ann.asm": ["SendASPI32Command", "GetASPI32SupportInfo", "WNASPI32", "CreateFile"],
    "APENGINE_dll_ann.asm": ["SendASPI32Command", "GetASPI32SupportInfo", "WNASPI32"],
    "DVDControl00_ann.asm": ["SearchDevice", "SearchDriveList", "GetDriveType", "GetVolumeInformation", "initializeModule", "enumDevice", "dvr"],
    "PxDVDMRd_ann.asm": ["dvrOpen", "dvrRead", "dvrWrite", "dvrGetVolInfo", "dvrGetDeviceInfo", "Ddx", "0D056", "04100C"],
    "DVDRCTRL_ann.asm": ["dvr", "PxNT2KCL", "enumDevice"],
    "ImxLay_exe_ann.asm": ["Perflib", "80000004", "SetScrollInfo", "ImageMixer.mf", "DirectDraw", "RegCreateKeyEx"],
    "PartialMovieEdit_exe_ann.asm": ["Perflib", "80000004", "SetScrollInfo", "DirectDraw", "RegCreateKeyEx", "DllRegisterServer"],
    "IMxVCDDVD_exe_ann.asm": ["Perflib", "80000004", "SetScrollInfo", "ASPI", "APENGINE", "DirectDraw"],
    "ImageMix_ann.asm": ["CreateProcess", "ShellExecute", "ImageMixer.mf", "RegCreateKeyEx", "DirectDraw", "VIDEO_TS", "DVD_RTAV"],
    "FileControl00_pii_ann.asm": ["GetVolumeInformation", "GetDriveType", "SetScrollInfo", "RegCreateKeyEx"],
    "MicControl00_pii_ann.asm": ["Perflib", "SetScrollInfo", "DirectSound", "waveInOpen"],
}
for fname, pats in targets.items():
    path = os.path.join(r"D:\imx_re\disasm", fname)
    rx = re.compile("|".join(pats), re.IGNORECASE)
    hits = {p: [] for p in pats}
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        for i, line in enumerate(f, 1):
            m = rx.search(line)
            if m:
                for p in pats:
                    if re.search(p, line, re.IGNORECASE) and len(hits[p]) < 8:
                        hits[p].append(f"{i}:{line.strip()[:80]}")
    print(f"\n[{fname}]")
    for p, lst in hits.items():
        if lst:
            print(f"  {p}: {lst[:5]}")
