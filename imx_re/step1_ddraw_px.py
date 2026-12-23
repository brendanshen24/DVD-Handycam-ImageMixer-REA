import os, re, glob

DISASM = r"D:\imx_re\disasm"
def grep_lines(fname, pat, maxh=20):
    rx = re.compile(pat, re.IGNORECASE)
    print(f"=== {fname} /{pat}/ ===")
    cnt = 0
    with open(os.path.join(DISASM, fname), "r", encoding="utf-8", errors="replace") as f:
        for i, l in enumerate(f, 1):
            if rx.search(l):
                print(f"  L{i}: {l.strip()[:100]}")
                cnt += 1
                if cnt >= maxh: break

grep_lines("PxDVDMRd_ann.asm", r"^  10002CD0:|^  10003F50:|^  10003E20:")
grep_lines("DVDRCTRL_ann.asm", r"1002196Ch|^  100010E0:")
for f in ["Imxinput_exe_ann.asm", "PartialMovieEdit_exe_ann.asm", "IMxVCDDVD_exe_ann.asm", "FileControl00_pii_ann.asm"]:
    grep_lines(f, r"DirectDrawCreate|overlay", 10)

print("\n=== SAMPLE FILES ON DISK ===")
for root_dir in [r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer", r"C:\Program Files (x86)\PIXELA\ImageMixer"]:
    samples = glob.glob(os.path.join(root_dir, "**", "*.mpg"), recursive=True) + glob.glob(os.path.join(root_dir, "**", "*.avi"), recursive=True)
    print(root_dir, "->", [os.path.relpath(s, root_dir) for s in samples[:10]])
