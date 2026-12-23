# Find CDevObject::GetMediaFormat ([esi+0] vtable +0Ch) in PxDVDMRd_ann.asm
with open(r"D:\imx_re\disasm\PxDVDMRd_ann.asm", "r", encoding="utf-8", errors="replace") as f:
    lines = f.readlines()
for i, l in enumerate(lines):
    if "10021228" in l or "1001F220" in l:
        print(f"L{i+1}: {l.rstrip()}")
for i, l in enumerate(lines):
    if "100034A0" in l:
        print(f"L{i+1}: {l.rstrip()}")
