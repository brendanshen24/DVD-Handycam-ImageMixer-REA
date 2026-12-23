import os
with open(r"D:\imx_re\disasm\DVDControl00_ann.asm", "r", encoding="utf-8", errors="replace") as f:
    lines = f.readlines()
for i, l in enumerate(lines, 1):
    if any(x in l for x in ["10047B9E", "10047B6F", "10047BA4", "10047CE", "10047CF"]):
        print(f"L{i}: {l.rstrip()}")
        for k in range(max(0, i-4), min(len(lines), i+6)):
            print(f"    {k+1}: {lines[k].rstrip()}")
