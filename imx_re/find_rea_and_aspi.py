import os, glob, re, shutil

print("=== CHECK REA CLI ===")
for cand in [
    os.path.expandvars(r"%APPDATA%\npm\rea-agents.cmd"),
    os.path.expandvars(r"%LOCALAPPDATA%\npm-cache"),
    r"C:\Users\speak\.agents",
]:
    if os.path.exists(cand):
        print("Exists:", cand)
for p in glob.glob(r"C:\Users\speak\**\rea-agents*", recursive=True):
    print("Found rea-agents:", p)
print("npx:", shutil.which("npx"), "node:", shutil.which("node"))

def show_context(fname, regex_str, before=5, after=30, max_hits=6):
    path = os.path.join(r"D:\imx_re\disasm", fname)
    with open(path, "r", encoding="utf-8", errors="replace") as f:
        lines = f.readlines()
    rx = re.compile(regex_str, re.IGNORECASE)
    print(f"\n=== {fname} /{regex_str}/ ===")
    cnt = 0
    for i, l in enumerate(lines):
        if rx.search(l):
            start = max(0, i - before)
            end = min(len(lines), i + after)
            print(f"-- Lines {start+1}-{end} --")
            for k in range(start, end):
                print(f"{k+1}: {lines[k].rstrip()}")
            cnt += 1
            if cnt >= max_hits:
                break

show_context("CdControl00_pii_ann.asm", r"100320E8|10001C3C|1004|dword ptr.*1004", before=5, after=35, max_hits=2)
