with open(r"D:\imx_re\disasm\Imxinput_exe_ann.asm", "r", encoding="utf-8", errors="replace") as f:
    lines = f.readlines()
for i, l in enumerate(lines):
    if "0049B75" in l and ":" in l[:16]:
        for k in range(max(0, i-45), min(len(lines), i+35)):
            print(f"L{k+1}: {lines[k].rstrip()}")
        break
