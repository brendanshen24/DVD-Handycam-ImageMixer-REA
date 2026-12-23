p = r"D:\imx_re\disasm\Imxinput_exe_ann.asm"
lines = open(p, 'r', encoding='utf-8', errors='replace').read().splitlines()
for i, l in enumerate(lines[:30000]):
    if '0040E690' in l or '0040EAE0' in l or '0040EB30' in l or '40E690' in l or '40EAE0' in l:
        print(f"L{i+1}: {l}")
        for k in range(max(0, i-6), min(len(lines), i+6)):
            print("   ", lines[k])
