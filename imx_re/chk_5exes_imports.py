import os, json

ROOT = r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11"
for item in ["ImageMixerWin11.exe", r"app\ImxCompat.dll", r"app\wnaspi32.dll"]:
    p = os.path.join(ROOT, item)
    print(item, "exists=", os.path.exists(p), os.path.getsize(p) if os.path.exists(p) else -1)

print("\n=== STATIC IMPORTS OF ALL 5 EXES (FROM REA EVIDENCE) ===")
for exe in ["ImageMix.exe", "Imxinput.exe", "ImxLay.exe", "PartialMovieEdit.exe", "IMxVCDDVD.exe"]:
    d = json.load(open(rf"D:\imx_re\rea_evidence\{exe}_imports.json", "r", encoding="utf-8-sig"))
    dlls = [x.get("dll_name") or x.get("dll") or x.get("name") for x in d["normalized_result"]["imports"]]
    print(f"  {exe}: {dlls}")
