import os, glob, json

for pat in [r"C:\Program Files\nodejs\node.exe", r"C:\Program Files (x86)\nodejs\node.exe",
            r"C:\Users\speak\AppData\Local\**\node.exe", r"C:\Users\speak\.nvm\**\node.exe",
            r"C:\Users\speak\scoop\**\node.exe"]:
    hits = glob.glob(pat, recursive=True)
    if hits: print(pat, "->", hits)

d = json.load(open(r"D:\imx_re\rea_evidence\sonypvd2.sys_imports.json", "r", encoding="utf-8-sig"))
print("Meta in existing REA evidence:", {k: v for k, v in d.items() if k != "normalized_result"})
