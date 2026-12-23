# 1. Inspect DVDRCTRL @ 10005F20
lines = open(r"D:\imx_re\disasm\DVDRCTRL_ann.asm", 'r', encoding='utf-8', errors='replace').read().splitlines()
for i, l in enumerate(lines):
    if l.strip().startswith("10005F20:"):
        print(f"=== DVDRCTRL 10005F20 (L{i+1}) ===")
        for k in range(i, min(len(lines), i+110)):
            print("  ", lines[k])
        break

# 2. Check DVDControl00 callers of 10005EF0 (SearchDevice), 10005F80 (SearchDriveList), 10005A00 (ReadInfomationFile)
lines2 = open(r"D:\imx_re\disasm\DVDControl00_ann.asm", 'r', encoding='utf-8', errors='replace').read().splitlines()
print("\n=== DVDControl00 callers of 10005EF0 / 10005F80 / 10005A00 ===")
for i, l in enumerate(lines2):
    if any(t in l for t in ['10005EF0', '10005F80', '10005A00', '100059C0']):
        print(f"\nCaller at L{i+1}: {l.strip()}")
        for k in range(max(0, i-12), min(len(lines2), i+18)):
            print("  ", lines2[k])
