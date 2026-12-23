import pefile
pe = pefile.PE(r"C:\Program Files (x86)\PIXELA\ImageMixer\CdControl00.pii")
print("ImageBase=0x%08X" % pe.OPTIONAL_HEADER.ImageBase)
for s in pe.sections:
    print(s.Name.decode(errors='ignore').rstrip('\x00'), f"VA=0x{s.VirtualAddress:08X} VSize=0x{s.Misc_VirtualSize:08X} Chars=0x{s.Characteristics:08X}")
