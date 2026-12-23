import os, shutil

ROOT = r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11"
APP  = os.path.join(ROOT, "app")
XP   = r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer"
SYS  = r"D:\imx_re\xp_extract\WINDOWS\system32"

for junk in ["ImxCompat.lib", "ImxCompat.exp", "wnaspi32.lib", "wnaspi32.exp"]:
    jp = os.path.join(APP, junk)
    if os.path.exists(jp):
        os.remove(jp)

shutil.copytree(XP, APP, dirs_exist_ok=True)
shutil.copy2(os.path.join(SYS, "sonypvi2.dll"), os.path.join(APP, "sonypvi2.dll"))
shutil.copy2(os.path.join(SYS, "SonyPVC2.dll"), os.path.join(APP, "SonyPVC2.dll"))

u = shutil.disk_usage("C:\\")
print(f"Deploy complete! C:\\ free = {u.free/1024**3:.2f} GB ({u.free/1024**2:.1f} MB)")
print("app/ file count:", sum(len(fs) for _, _, fs in os.walk(APP)))
