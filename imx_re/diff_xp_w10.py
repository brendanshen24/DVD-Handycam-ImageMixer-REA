import os, hashlib, glob

XP_APP = r"D:\imx_re\xp_extract\Program Files\PIXELA\ImageMixer"
W10_APP = r"C:\Program Files (x86)\PIXELA\ImageMixer"

def file_map(root):
    m = {}
    for r, _, fs in os.walk(root):
        for f in fs:
            p = os.path.join(r, f)
            rel = os.path.relpath(p, root)
            m[rel.lower()] = (rel, os.path.getsize(p), p)
    return m

xm = file_map(XP_APP)
wm = file_map(W10_APP)

only_xp = sorted(set(xm) - set(wm))
only_w10 = sorted(set(wm) - set(xm))
diff_sz = sorted(k for k in set(xm) & set(wm) if xm[k][1] != wm[k][1])
print(f"XP count={len(xm)}, W10 count={len(wm)}")
print("Only in XP:", [xm[k][0] for k in only_xp])
print("Only in W10:", [wm[k][0] for k in only_w10])
print("Size differs:", [(xm[k][0], xm[k][1], wm[k][1]) for k in diff_sz])

print("\n=== XP EXTRACT NON-PIXELA FILES ===")
for sub in ["Documents and Settings", "MWASPI", "WINDOWS"]:
    base = os.path.join(r"D:\imx_re\xp_extract", sub)
    for r, _, fs in os.walk(base):
        for f in fs:
            print(" ", os.path.relpath(os.path.join(r, f), r"D:\imx_re\xp_extract"))
