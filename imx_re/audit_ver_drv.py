import re, os, winreg

dis = r"D:\imx_re\disasm"
# 1. Check all GetVersion / GetVersionEx callers to see if any fail on Major >= 6 or Minor != 1
print("--- GetVersion* callers across key binaries ---")
for b in ["ImageMix_ann.asm", "Imxinput_exe_ann.asm", "IMxVCDDVD_exe_ann.asm", "ImxLay_exe_ann.asm", "PartialMovieEdit_exe_ann.asm", "DVDControl00_ann.asm", "CdControl00_pii_ann.asm", "FileControl00_pii_ann.asm", "PxDVDMRd_ann.asm", "DVDRCTRL_ann.asm", "dvdcdlib_dll_ann.asm"]:
    p = os.path.join(dis, b)
    lines = open(p, 'r', encoding='utf-8', errors='replace').read().splitlines()
    for i, l in enumerate(lines):
        if 'GetVersion' in l:
            blk = " / ".join(x.strip().split(';')[0].strip() for x in lines[i:i+15] if 'cmp ' in x or 'sub ' in x or 'shr ' in x or 'and ' in x)
            print(f"{b}:L{i+1}: {l.split(';')[-1].strip()} -> [{blk[:160]}]")

# 2. Check all UTF-16LE & ASCII strings inside sonypv*.sys for device/symbolic names and IOCTL meanings
print("\n--- Sony Driver strings ---")
drv_dir = r"D:\imx_re\xp_extract\WINDOWS\system32\drivers"
for f in sorted(os.listdir(drv_dir)):
    if f.lower().startswith("sonypv"):
        raw = open(os.path.join(drv_dir, f), 'rb').read()
        asc = re.findall(rb'[ -~]{5,}', raw)
        u16 = re.findall(rb'(?:[ -~]\x00){5,}', raw)
        interesting = []
        for s in asc:
            st = s.decode('ascii', errors='ignore')
            if any(k in st.lower() for k in ['sony', 'ddx', 'device', 'dos', 'usb', 'udf', 'cdrom', 'scsi', 'dvr', 'vd', 'vf', 'vt', 'vl', 'inf', 'err']):
                interesting.append(st)
        for s in u16:
            st = s.decode('utf-16le', errors='ignore')
            if any(k in st.lower() for k in ['sony', 'ddx', 'device', 'dos', 'usb', 'udf', 'cdrom', 'scsi', 'dvr', 'vd', 'vf', 'vt', 'vl', 'inf', 'error', 'px']):
                interesting.append("L:" + st)
        print(f"*** {f} ***")
        for s in list(dict.fromkeys(interesting))[:50]:
            print("  ", s)
