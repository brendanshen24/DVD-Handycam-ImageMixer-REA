import os, re, winreg

XP_PIX = r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer"
DISASM = r"D:\imx_re\disasm"

print("=== STRINGS SCAN IN EXECUTABLES & PLUGINS ===")
bins = ["ImageMix.exe", "Imxinput.exe", "ImxLay.exe", "PartialMovieEdit.exe", "IMxVCDDVD.exe",
        "DVDControl00.pii", "FileControl00.pii", "CdControl00.pii", "MicControl00.pii",
        "PxDVDMRd.dll", "DVDRCTRL.dll", "sonypvi2.dll", "dvdcdlib.dll", "APENGINE.dll"]
pats = re.compile(rb"SOFTWARE\\PIXELA|ImageMixer(?:\.mf|\.exe)?|Imxinput|ImxLay|PartialMovieEdit|IMxVCDDVD|wnaspi32|UDFFS|UDF2|DVD_RTAV|VR_MANGR|VIDEO_TS|Ddx00|HKEY_|Perflib|\.ax\b|DirectDraw|DirectSound|SonyPVC", re.IGNORECASE)
for b in bins:
    p = os.path.join(XP_PIX, b)
    if not os.path.exists(p):
        p = os.path.join(r"D:\imx_re\xp_extract\WINDOWS\system32", b)
    data = open(p, "rb").read()
    found = sorted(set(m.group(0).decode("ascii", "ignore") for m in re.finditer(rb"[\x20-\x7e]{4,}", data) if pats.search(m.group(0))))
    print(f"\n[{b}] ({len(found)} hits)")
    for s in found[:30]:
        print("  ", s[:110])

print("\n=== LOCAL WIN10 REGISTRY (PIXELA & VIRTUALSTORE) ===")
def dump_tree(hive, path, depth=0):
    try:
        k = winreg.OpenKey(hive, path)
    except OSError:
        return
    print("  " * depth + "[" + path + "]")
    i = 0
    while True:
        try:
            n, v, t = winreg.EnumValue(k, i)
            print("  " * (depth + 1) + f"{n} = {v!r}")
            i += 1
        except OSError:
            break
    i = 0
    while True:
        try:
            sub = winreg.EnumKey(k, i)
            dump_tree(hive, path + "\\" + sub, depth + 1)
            i += 1
        except OSError:
            break
    winreg.CloseKey(k)

dump_tree(winreg.HKEY_LOCAL_MACHINE, r"SOFTWARE\WOW6432Node\PIXELA")
dump_tree(winreg.HKEY_CURRENT_USER, r"Software\PIXELA")
dump_tree(winreg.HKEY_CURRENT_USER, r"Software\Classes\VirtualStore\MACHINE\SOFTWARE\WOW6432Node\PIXELA")

print("\n=== EXTRA ASM LINES ===")
def grep_line(fname, needle):
    with open(os.path.join(DISASM, fname), "r", encoding="utf-8", errors="replace") as f:
        for i, l in enumerate(f, 1):
            if needle in l:
                print(f"{fname}:{i}: {l.strip()[:90]}")
                break

grep_line("ImageMix_ann.asm", "4340D4")
grep_line("ImxLay_exe_ann.asm", "4BB538")
grep_line("DVDRCTRL_ann.asm", "10005F20:")
grep_line("DVDRCTRL_ann.asm", "10005BD0:")
grep_line("APENGINE_dll_ann.asm", "1001168F:")
grep_line("APENGINE_dll_ann.asm", "10012717:")
grep_line("CdControl00_pii_ann.asm", "10002650:")
grep_line("ImageMix_ann.asm", "401A4")
