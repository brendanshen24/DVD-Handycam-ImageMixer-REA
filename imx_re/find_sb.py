p = r"D:\imx_re\disasm\Imxinput_exe_ann.asm"
lines = open(p, 'r', encoding='utf-8', errors='replace').read().splitlines()
# Find function start before L19804 (0040E69A) and callers of that function + 0040E6D1
for idx in range(19750, 19835):
    print(f"L{idx+1}: {lines[idx]}")
