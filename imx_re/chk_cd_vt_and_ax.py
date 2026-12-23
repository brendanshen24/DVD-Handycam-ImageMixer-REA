import os, ctypes
with open(r"D:\imx_re\disasm\CdControl00_pii_ann.asm", "r", encoding="utf-8", errors="replace") as f:
    lines = f.readlines()
# Search calls to 100026E0
print("=== Callers of 100026E0 in CdControl00_pii_ann.asm ===")
for i, l in enumerate(lines):
    if "100026E0" in l or "10001D1" in l:
        for k in range(max(0, i-4), min(len(lines), i+5)):
            print(f"L{k+1}: {lines[k].rstrip()}")
        print("---")
print("\n=== Check C:\\Program Files (x86)\\PIXELA\\ImageMixer mpegEncFilter.ax & PSMulPlx.ax strings ===")
for fn in ["mpegEncFilter.ax", "PSMulPlx.ax"]:
    data = open(os.path.join(r"C:\Program Files (x86)\PIXELA\ImageMixer", fn), "rb").read()
    print(fn, b"PIXELA" in data, b"SONY" in data)
