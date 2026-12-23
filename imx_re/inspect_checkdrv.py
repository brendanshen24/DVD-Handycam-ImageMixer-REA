# Find _CheckDVDDriver in DVDDataC and _CheckDVD_Driver in VroToMpeg, plus enumDevice in DVDRCTRL
for fn, pat in [
    (r"D:\imx_re\disasm\DVDDataC_dll_ann.asm", "_CheckDVDDriver"),
    (r"D:\imx_re\disasm\VroToMpeg_dll_ann.asm", "_CheckDVD_Driver"),
    (r"D:\imx_re\disasm\DVDRCTRL_ann.asm", "EXPORT: enumDevice"),
    (r"D:\imx_re\disasm\DVDRCTRL_ann.asm", "EXPORT: initializeModule"),
]:
    lines = open(fn, 'r', encoding='utf-8', errors='replace').read().splitlines()
    for i, l in enumerate(lines):
        if f"=== EXPORT: {pat}" in l or (pat.startswith("EXPORT:") and f"=== {pat}" in l):
            print(f"\n=== {fn.split(chr(92))[-1]} {pat} (L{i+1}) ===")
            for k in range(i, min(len(lines), i+45)):
                print("  ", lines[k])
            break
