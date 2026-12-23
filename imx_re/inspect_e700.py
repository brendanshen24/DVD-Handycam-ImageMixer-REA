p = r"D:\imx_re\disasm\Imxinput_exe_ann.asm"
lines = open(p, 'r', encoding='utf-8', errors='replace').read().splitlines()
for i, l in enumerate(lines[:30000]):
    if '0040E70' in l[:18]:
        print("=== 0040E700+ (when count > 0 in 0040E690) ===")
        for k in range(i, min(len(lines), i+65)):
            print("  ", lines[k])
        break
