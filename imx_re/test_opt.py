import ctypes, winreg

k32 = ctypes.windll.kernel32
print("=== OPTICAL DRIVE E: LIVE ACCESS TEST (NON-ADMIN) ===")
for drv in ["C:\\", "D:\\", "E:\\"]:
    dt = k32.GetDriveTypeA(drv.encode())
    vol = ctypes.create_string_buffer(128)
    fs = ctypes.create_string_buffer(128)
    ok = k32.GetVolumeInformationA(drv.encode(), vol, 128, None, None, None, fs, 128)
    print(f"  {drv}: type={dt} ok={ok} vol={vol.value} fs={fs.value}")

for path, access in [
    (r"\\.\E:", 0x80000000),              # GENERIC_READ
    (r"\\.\E:", 0xC0000000),              # GENERIC_READ | GENERIC_WRITE
]:
    h = k32.CreateFileA(path.encode(), access, 3, None, 3, 0, None)
    err = k32.GetLastError()
    print(f"  CreateFile({path}, 0x{access:08X}) -> h={h} err={err}")
    if h != -1 and h != 0xFFFFFFFFFFFFFFFF:
        k32.CloseHandle(h)

print("\n=== TEST sonypvi2.dll & PxDVDMRd.dll LIVE VIA 32-BIT C HARNESS ===")
