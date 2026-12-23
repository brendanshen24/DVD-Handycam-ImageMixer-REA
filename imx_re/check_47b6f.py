import os, re, glob

DISASM = r"D:\imx_re\disasm"
for fn in ["DVDControl00_ann.asm", "FileControl00_pii_ann.asm", "MicControl00_pii_ann.asm"]:
    path = os.path.join(DISASM, fn)
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        lines = f.readlines()
    print(f"=== {fn} around 10047B6 ===")
    for i, l in enumerate(lines):
        if "10047B" in l and ":" in l[:18]:
            if any(x in l for x in ["10047B5", "10047B6", "10047B7"]):
                start = max(0, i-10)
                end = min(len(lines), i+15)
                for k in range(start, end):
                    print(f"  L{k+1}: {lines[k].rstrip()}")
                break
    for i, l in enumerate(lines):
        if "SetClassLong" in l or "SetWindowsHookEx" in l or "UnhookWindowsHookEx" in l:
            pass

print("\n=== CHECK COMCTL32 VERSION & ALL .AX FILES IN xp_extract ===")
for p in sorted(glob.glob(r"D:\imx_re\xp_extract\**\*.ax", recursive=True)):
    print(" ", p)
