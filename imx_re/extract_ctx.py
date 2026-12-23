import os, re, glob

dis_dir = r"D:\imx_re\disasm"
# Extract focused findings: section headers from compat_scan or directly inspect interesting calls with context
interesting_bins = [
    "ImageMix_ann.asm", "Imxinput_exe_ann.asm", "IMxVCDDVD_exe_ann.asm",
    "ImxLay_exe_ann.asm", "PartialMovieEdit_exe_ann.asm",
    "DVDControl00_ann.asm", "CdControl00_pii_ann.asm", "FileControl00_pii_ann.asm", "MicControl00_pii_ann.asm",
    "PxDVDMRd_ann.asm", "DVDRCTRL_ann.asm", "PxNT2KCL_ann.asm",
    "VroToMpeg_dll_ann.asm", "DVDDataC_dll_ann.asm", "dvdcdlib_dll_ann.asm", "APENGINE_dll_ann.asm"
]

report = []
for b in interesting_bins:
    p = os.path.join(dis_dir, b)
    if not os.path.exists(p):
        continue
    lines = open(p, 'r', encoding='utf-8', errors='replace').read().splitlines()
    report.append(f"\n==================== {b} ====================")
    # Check strings near GetVersion / Reg / LoadLibrary / CreateFile / DirectDraw / ASPI / IsAdmin
    api_re = re.compile(r'; .*(GetVersion|Reg(Open|Create|Set)|LoadLibrary|OpenSCManager|DirectDraw|WNASPI|CoCreateInstance|DllRegisterServer|CreateFile)')
    str_re = re.compile(r';\s+(L?"[^"]+")')
    for i, l in enumerate(lines):
        if api_re.search(l):
            # Look back 6 lines for pushed strings/constants
            ctx_strs = []
            for j in range(max(0, i-8), min(len(lines), i+3)):
                m = str_re.search(lines[j])
                if m:
                    ctx_strs.append(m.group(1))
            api_name = l.split(';')[-1].strip()
            if 'Reg' in api_name or 'GetVersion' in api_name or 'LoadLibrary' in api_name or 'DirectDraw' in api_name or 'SCManager' in api_name or ctx_strs:
                s = " | ".join(dict.fromkeys(ctx_strs))
                report.append(f"  L{i+1}: {api_name}" + (f"  <-- [{s}]" if s else ""))

with open(r"D:\imx_re\api_context.txt", "w", encoding="utf-8") as f:
    f.write("\n".join(report))
print(f"Wrote {len(report)} lines to D:\\imx_re\\api_context.txt")
