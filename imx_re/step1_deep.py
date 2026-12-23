import os, glob, re

DISASM = r"D:\imx_re\disasm"

def scan_all_perflib():
    print("=== PERFLIB / HKEY_PERFORMANCE_DATA SCAN ===")
    for p in sorted(glob.glob(os.path.join(DISASM, "*_ann.asm"))):
        name = os.path.basename(p)
        hits = []
        with open(p, "r", encoding="utf-8", errors="replace") as f:
            lines = f.readlines()
        for i, l in enumerate(lines):
            if "Perflib" in l or ("80000004h" in l and "push" in l):
                hits.append(f"L{i+1}: {l.strip()[:90]}")
        if hits:
            print(f"  {name}: {hits[:8]}")

def scan_sif_showscrollbar():
    print("\n=== ShowScrollBar + SetScrollInfo PROXIMITY ===")
    for p in sorted(glob.glob(os.path.join(DISASM, "*_ann.asm"))):
        name = os.path.basename(p)
        with open(p, "r", encoding="utf-8", errors="replace") as f:
            lines = f.readlines()
        sb_lines = [i for i, l in enumerate(lines) if "ShowScrollBar" in l and "call" in l]
        es_lines = [i for i, l in enumerate(lines) if "EnableScrollBar" in l and "call" in l]
        ss_lines = [i for i, l in enumerate(lines) if "SetScrollInfo" in l and "call" in l]
        if sb_lines or es_lines:
            print(f"  {name}: ShowScrollBar={[x+1 for x in sb_lines]}, EnableScrollBar={[x+1 for x in es_lines]}, SetScrollInfo={[x+1 for x in ss_lines]}")

def scan_callers(fname, addrs):
    path = os.path.join(DISASM, fname)
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        lines = f.readlines()
    rx = re.compile("|".join(addrs))
    print(f"\n=== {fname} matches for {addrs} ===")
    cnt = 0
    for i, l in enumerate(lines):
        if rx.search(l):
            print(f"  L{i+1}: {l.strip()[:100]}")
            cnt += 1
            if cnt >= 25:
                break

def scan_str_refs(fname, substrs):
    path = os.path.join(DISASM, fname)
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        lines = f.readlines()
    rx = re.compile("|".join(substrs), re.IGNORECASE)
    print(f"\n=== {fname} strings {substrs} ===")
    cnt = 0
    for i, l in enumerate(lines):
        if rx.search(l):
            print(f"  L{i+1}: {l.strip()[:100]}")
            cnt += 1
            if cnt >= 25:
                break

scan_all_perflib()
scan_sif_showscrollbar()
scan_callers("ImageMix_ann.asm", ["00402270", "004022E0"])
scan_str_refs("ImageMix_ann.asm", ["ImageMixer", "SOFTWARE\\\\", "Perflib", "Capture", "Imx"])
scan_callers("APENGINE_dll_ann.asm", ["100E4C70h", "Gas"])
scan_callers("DVDControl00_ann.asm", ["SetScrollInfo", "ShowScrollBar", "EnableScrollBar", "UDFFS", "DVD_RTAV", "VIDEO_TS"])
scan_callers("PxDVDMRd_ann.asm", ["100030", "100031", "100032", "EXPORT: Search"])
scan_callers("DVDRCTRL_ann.asm", ["100053E0", "10006460"])
