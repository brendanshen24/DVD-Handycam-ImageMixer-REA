import os, json, subprocess, glob

NODE = r"C:\Users\speak\AppData\Local\OpenAI\Codex\runtimes\cua_node\c75e4de5fc012bdf\bin\node.exe"
REA_PKG = r"C:\Users\speak\AppData\Local\npm-cache\_npx\da7caeae9db9c589\node_modules\rea-agents\package.json"
REA_DIR = os.path.dirname(REA_PKG)
pkg = json.load(open(REA_PKG, "r", encoding="utf-8"))
print("REA pkg:", pkg.get("name"), pkg.get("version"), "bin:", pkg.get("bin"))
cli_rel = list(pkg.get("bin", {}).values())[0] if isinstance(pkg.get("bin"), dict) else pkg.get("bin")
CLI = os.path.join(REA_DIR, cli_rel)
print("CLI path:", CLI, os.path.exists(CLI))

OUT = r"D:\imx_re\rea_evidence"
os.makedirs(OUT, exist_ok=True)
TARGETS = [
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\ImageMix.exe",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\DVDControl00.pii",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\PxDVDMRd.dll",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\DVDRCTRL.dll",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\PxNT2KCL.dll",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\VroToMpeg.dll",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\mpeg1VariousEncoder_Decoder.dll",
    r"D:\imx_re\xp_extract\WINDOWS\system32\sonypvi2.dll",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\ImxPsSpl.ax",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\MPGVIDEO.AX",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\px_ac3dec.ax",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\NInFilter.ax",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\PixeDump.ax",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\BMPCapture.ax",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\Mpg2sppx.ax",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\mpegEncFilter.ax",
    r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer\PSMulPlx.ax",
]

for tgt in TARGETS:
    base = os.path.basename(tgt)
    for cmd, suffix in [("inspect-pe-imports", "imports"), ("inspect-native-exports", "exports")]:
        out_f = os.path.join(OUT, f"{base}_{suffix}.json")
        r = subprocess.run([NODE, CLI, cmd, tgt, "--json"], capture_output=True, text=True)
        if r.returncode == 0 and r.stdout.strip():
            open(out_f, "w", encoding="utf-8").write(r.stdout)
            try:
                d = json.loads(r.stdout)
                print(f"OK {base}_{suffix}: {d.get('evidence_id','')[:24]}")
            except Exception as e:
                print(f"PARSE {base}_{suffix}: {e}")
        else:
            print(f"FAIL {base}_{suffix}: rc={r.returncode} err={r.stderr[:120]}")
