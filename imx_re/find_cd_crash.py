import os
with open(r"D:\imx_re\disasm\CdControl00_pii_ann.asm", "r", encoding="utf-8", errors="replace") as f:
    for i, l in enumerate(f, 1):
        for addr in ["10047B", "1001F0", "1001D3"]:
            if addr in l and (":" in l[:16]):
                if any(x in l for x in ["10047B6", "10047B5", "10047B7", "1001F0B", "1001F0C", "1001D3F"]):
                    print(f"L{i}: {l.rstrip()}")
