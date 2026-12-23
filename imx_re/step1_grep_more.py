import os, re, time, ctypes, subprocess

DISASM = r"D:\imx_re\disasm"
def grep_all(fname, pat):
    rx = re.compile(pat, re.IGNORECASE)
    print(f"=== {fname} /{pat}/ ===")
    with open(os.path.join(DISASM, fname), "r", encoding="utf-8", errors="replace") as f:
        for i, l in enumerate(f, 1):
            if rx.search(l):
                print(f"  L{i}: {l.strip()[:100]}")

grep_all("PxDVDMRd_ann.asm", r"EXPORT:|DdxFindFirst|DdxCreateFile|SearchDrive|SearchDevice")
grep_all("DVDRCTRL_ann.asm", r"^  100051A0:|^  100057A0:|DeviceIoControl|dvrOpen|EXPORT:")
grep_all("DVDControl00_ann.asm", r"^  1001AA00:")
grep_all("APENGINE_dll_ann.asm", r"100E4C70|100E3B48")
grep_all("CdControl00_pii_ann.asm", r"10002650|100026E0|\[...\+50h\]")
