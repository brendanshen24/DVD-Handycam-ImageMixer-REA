def show_fn(asm, va, n=80):
    lines = open(asm, 'r', encoding='utf-8', errors='replace').read().splitlines()
    for i, l in enumerate(lines):
        if l.strip().startswith(va + ":"):
            print(f"\n=== {asm.split(chr(92))[-1]} @ {va} (L{i+1}) ===")
            for k in range(i, min(len(lines), i+n)):
                print("  ", lines[k])
            return

show_fn(r"D:\imx_re\disasm\DVDDataC_dll_ann.asm", "00402980", 75)
show_fn(r"D:\imx_re\disasm\VroToMpeg_dll_ann.asm", "00402EB0", 75)
show_fn(r"D:\imx_re\disasm\DVDRCTRL_ann.asm", "10006460", 90)
show_fn(r"D:\imx_re\disasm\DVDRCTRL_ann.asm", "100053E0", 90)

# Also check DVDControl00 callers of SearchDevice / SearchDriveList / CheckDVDDriver
lines = open(r"D:\imx_re\disasm\DVDControl00_ann.asm", 'r', encoding='utf-8', errors='replace').read().splitlines()
print("\n=== DVDControl00 refs to Search / CheckDVD / Ddx / sonypv ===")
for i, l in enumerate(lines):
    if any(k in l for k in ['SearchDevice', 'SearchDriveList', 'CheckDVD', 'sonypv', 'Ddx', 'DVR']):
        print(f"  L{i+1}: {l.strip()}")
