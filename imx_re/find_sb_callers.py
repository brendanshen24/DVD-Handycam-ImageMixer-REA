import os, re
p = r"D:\imx_re\disasm\Imxinput_exe_ann.asm"
lines = open(p, 'r', encoding='utf-8', errors='replace').read().splitlines()
# Find callers of functions in 0040E5xx - 0040E8xx
for i, l in enumerate(lines[:30000]):
    if '0040E6' in l or '0040E5' in l or '49CC57' in l:
        if 'call' in l or '0040E6' in l[-15:]:
            print(f"L{i+1}: {l}")
