lines = open(r"D:\imx_re\disasm\PxDVDMRd_ann.asm", 'r', encoding='utf-8', errors='replace').read().splitlines()
for i, l in enumerate(lines):
    if "EXPORT: InitDVDMultiReader" in l or "EXPORT: SearchDriveList" in l:
        print(f"--- L{i+1} ---")
        for k in range(i, min(len(lines), i+45)):
            print("  ", lines[k])
