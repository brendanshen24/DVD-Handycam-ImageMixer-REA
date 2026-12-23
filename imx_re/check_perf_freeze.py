import winreg, time, os

t0 = time.time()
val, typ = winreg.QueryValueEx(winreg.HKEY_PERFORMANCE_DATA, "230")
dt = time.time() - t0
steps = max(0, (len(val) - 0x5000 + 0x3ff) // 0x400)
print(f"HKEY_PERFORMANCE_DATA Process size = {len(val)} bytes ({len(val)/1024:.1f} KB), 1 call={dt:.4f}s")
print(f"Steps from 20KB by 1KB = {steps} calls -> est. {steps*dt:.1f}s freeze!")

for fname, targets in [
    ("ImageMix_ann.asm", ["00401A40", "00401E20", "00401B30"]),
    ("ImxLay_exe_ann.asm", ["0040A0A8", "0040A650"]),
    ("Imxinput_exe_ann.asm", ["0041DB00"]),
]:
    p = f"D:\\imx_re\\disasm\\{fname}"
    lines = open(p, 'r', encoding='utf-8', errors='replace').read().splitlines()
    print(f"\n--- {fname} callers ---")
    # find exact call lines matching 401A40 / 40A0A8 / 41DB
    for i, l in enumerate(lines):
        if any(f"call        {t}" in l for t in targets) or ('00401A40' in fname or False):
            pass
    # Actually let's find callers of the function start address around 00401A40 / 0040A0A8 / 0041DB
    func_starts = {
        "ImageMix_ann.asm": ["00401A40", "00401EC0", "00401B20"],
        "ImxLay_exe_ann.asm": ["0040A0A8", "0040A541", "0040A6EE"],
        "Imxinput_exe_ann.asm": ["0041DB00", "0041DB20"],
    }[fname]
    # Also find callers of GetTaskList function wrapper around 00401EB0 / 00401B20
    pat = r'call\s+(?:00401[A-F0-9]{3}|0040A[0-9A-F]{3}|0041D[A-F0-9]{3}|0041E[0-9A-F]{3})'
    import re
    for i, l in enumerate(lines[:60000]):
        if 'call        00401A40' in l or 'call        0040A0A8' in l:
            print(f"Direct call at L{i+1}:")
            for k in range(max(0, i-15), min(len(lines), i+25)):
                print("  ", lines[k])
        if fname == "Imxinput_exe_ann.asm" and '41627' in str(i):
            pass
