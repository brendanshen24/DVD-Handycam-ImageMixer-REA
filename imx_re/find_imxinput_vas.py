import os
p = r"D:\imx_re\disasm\Imxinput_exe_ann.asm"
lines = open(p, 'r', encoding='utf-8', errors='replace').read().splitlines()
for va in ["0040E6B", "0040EAC", "0049C34", "0049B42", "0049B62"]:
    for i, l in enumerate(lines):
        if l.strip().startswith(va):
            print(f"=== {va} at L{i+1} ===")
            for k in range(max(0, i-10), min(len(lines), i+28)):
                print("  ", lines[k])
            break
