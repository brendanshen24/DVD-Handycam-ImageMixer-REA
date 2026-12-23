import subprocess, time, ctypes, os, struct

u32 = ctypes.windll.user32
k32 = ctypes.windll.kernel32
ver = ctypes.windll.version
nt = ctypes.windll.ntdll
BASE = r"C:\Program Files (x86)\PIXELA\ImageMixer"

for f in ["mpegEncFilter.ax", "PSMulPlx.ax", "ImxPsSpl.ax"]:
    p = os.path.join(BASE, f)
    sz = ver.GetFileVersionInfoSizeW(p, None)
    print(f, "exists=", os.path.exists(p), "size=", os.path.getsize(p), "ver_sz=", sz)

pr = subprocess.Popen([os.path.join(BASE, "ImageMix.exe")], cwd=BASE, creationflags=0x4)
hp = k32.OpenProcess(0x1F0FFF, False, pr.pid)
for addr, val in [(0x00401A4E, 0x00200000), (0x00401AEA, 0x00100000)]:
    old = ctypes.c_ulong()
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, 0x40, ctypes.byref(old))
    k32.WriteProcessMemory(hp, ctypes.c_void_p(addr), struct.pack("<I", val), 4, None)
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, old.value, ctypes.byref(old))
k32.CloseHandle(hp)
hp2 = k32.OpenProcess(0x0800, False, pr.pid)
nt.NtResumeProcess(hp2)
k32.CloseHandle(hp2)

time.sleep(2.5)
main_hwnd = None
@ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
def fm(hwnd, _):
    global main_hwnd
    pid = ctypes.c_ulong()
    u32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
    if pid.value == pr.pid and u32.IsWindowVisible(hwnd):
        ttl = ctypes.create_unicode_buffer(256)
        u32.GetWindowTextW(hwnd, ttl, 256)
        print("ImageMix top win:", hex(hwnd), repr(ttl.value))
        if ttl.value == "ImageMixer": main_hwnd = hwnd
    return True
u32.EnumWindows(fm, 0)
if main_hwnd:
    @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
    def ch_cb(ch, _):
        cid = u32.GetDlgCtrlID(ch)
        cls = ctypes.create_unicode_buffer(128)
        u32.GetClassNameW(ch, cls, 128)
        print(f"  ch=0x{ch:X} id={cid} vis={u32.IsWindowVisible(ch)} cls={cls.value!r}")
        return True
    u32.EnumChildWindows(main_hwnd, ch_cb, 0)
pr.terminate()
