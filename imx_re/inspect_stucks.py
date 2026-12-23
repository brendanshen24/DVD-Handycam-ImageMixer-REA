import os, re

def find_va(asm, target_va):
    lines = open(asm, 'r', encoding='utf-8', errors='replace').read().splitlines()
    for i, l in enumerate(lines):
        if target_va in l[:20]:
            print(f"=== {os.path.basename(asm)} around {target_va} (L{i+1}) ===")
            for k in range(max(0, i-25), min(len(lines), i+35)):
                print("  ", lines[k])
            break

find_va(r"D:\imx_re\disasm\ImageMix_ann.asm", "00401FC0:")
find_va(r"D:\imx_re\disasm\ImageMix_ann.asm", "00402030:")
find_va(r"D:\imx_re\disasm\Imxinput_exe_ann.asm", "0049CC9")
