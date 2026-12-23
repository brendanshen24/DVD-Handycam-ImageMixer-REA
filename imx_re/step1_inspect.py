import os, glob, json, shutil, re

print("=== DISK SPACE ===")
for drv in ["C:\\", "D:\\"]:
    u = shutil.disk_usage(drv)
    print(f"{drv}: free={u.free/1024**3:.2f} GB, total={u.total/1024**3:.2f} GB")

print("\n=== DISASM FILES ===")
for p in sorted(glob.glob(r"D:\imx_re\disasm\*_ann.asm")):
    print(f"{os.path.basename(p)}: {os.path.getsize(p)} bytes")

print("\n=== REA EVIDENCE ===")
for p in sorted(glob.glob(r"D:\imx_re\rea_evidence\*.json")):
    sz = os.path.getsize(p)
    try:
        d = json.load(open(p, "r", encoding="utf-8"))
        ev = d.get("evidence_id", "")
        nr = d.get("normalized_result", {})
        err = d.get("error", "")
        print(f"{os.path.basename(p)} ({sz}B): ev={ev[:24]} err={err!r} keys={list(nr.keys()) if isinstance(nr, dict) else type(nr).__name__}")
    except Exception as e:
        print(f"{os.path.basename(p)} ({sz}B): parse error {e}")

print("\n=== TOOLCHAIN CHECK ===")
for t in ["cl.exe", "link.exe", "gcc.exe", "rea-agents"]:
    print(t, "->", shutil.which(t))
vs_paths = glob.glob(r"C:\Program Files*\Microsoft Visual Studio\*\*\VC\Tools\MSVC\*\bin\Hostx*\x86\cl.exe")
print("VS x86 cl.exe:", vs_paths)
