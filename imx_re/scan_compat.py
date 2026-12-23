import os, re, glob

dis_dir = r"D:\imx_re\disasm"
patterns = re.compile(
    r'GetVersion|Reg(Open|Create|Set|Query|Delete)|HKEY_|DirectDraw|Direct3D|CoCreateInstance|'
    r'DllRegisterServer|LoadLibrary|WNASPI32|MASPINT|SendASPI32|GetASPI32|CreateFile|DeviceIoControl|'
    r'4D004h|4D014h|Ddx|sonypv|PIXELA|ImageMixer|Program Files|IsUserAnAdmin|OpenSCManager|CreateService|'
    r'RtlUnwind|VirtualProtect|VirtualAlloc|VDM|WOW|16|DirectShow|Filter|VMR|Overlay',
    re.I
)

out_lines = []
for path in sorted(glob.glob(os.path.join(dis_dir, "*_ann.asm"))):
    name = os.path.basename(path)
    hits = []
    with open(path, 'r', encoding='utf-8', errors='replace') as f:
        for idx, line in enumerate(f, 1):
            if ';' in line and patterns.search(line):
                hits.append(f"  L{idx}: {line.strip()}")
            elif re.search(r'\b(4D004|4D014|D056[0-9A-F]{4}|335140|74004|2D480[048]|9001[8C])h\b', line, re.I):
                hits.append(f"  L{idx}: {line.strip()}")
    if hits:
        out_lines.append(f"=== {name} ({len(hits)} hits) ===")
        # Deduplicate noisy repeated strings while preserving unique API/string context
        seen = set()
        kept = []
        for h in hits:
            key = h.split(';', 1)[-1].strip() if ';' in h else h
            if key not in seen or len(kept) < 60:
                seen.add(key)
                kept.append(h)
        out_lines.extend(kept[:120])
        if len(kept) > 120:
            out_lines.append(f"  ... ({len(kept)-120} more unique lines)")

with open(r"D:\imx_re\compat_scan.txt", "w", encoding="utf-8") as f:
    f.write("\n".join(out_lines))
print(f"Wrote {len(out_lines)} lines to D:\\imx_re\\compat_scan.txt")
