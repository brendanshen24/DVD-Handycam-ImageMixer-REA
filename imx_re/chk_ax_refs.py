import os, glob
for p in glob.glob(r"D:\imx_re\disasm\*_ann.asm"):
    txt = open(p, "r", encoding="utf-8", errors="replace").read()
    for n in ["PSMulPlx", "mpegEncFilter", "Mpg2sppx", "mpg2sppx", "BMPCapture", "PixeDump", "NInFilter"]:
        if n.lower() in txt.lower():
            print(os.path.basename(p), "references", n)
