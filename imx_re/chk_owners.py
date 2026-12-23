import subprocess, time, ctypes, os, struct

u32 = ctypes.windll.user32
k32 = ctypes.windll.kernel32
nt = ctypes.windll.ntdll
BASE = r"C:\Program Files (x86)\PIXELA\ImageMixer"
pr = subprocess.Popen([os.path.join(BASE, "Imxinput.exe")], cwd=BASE, creationflags=0x4)
hp = k32.OpenProcess(0x1F0FFF, False, pr.pid)
for addr, val in [(0x0041DB2E, 0x00200000), (0x0041DBCA, 0x00100000), (0x0040E6BD, 0x0000000F), (0x0040E72C, 0x0000000F)]:
    old = ctypes.c_ulong()
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, 0x40, ctypes.byref(old))
    k32.WriteProcessMemory(hp, ctypes.c_void_p(addr), struct.pack("<I", val), 4, None)
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, old.value, ctypes.byref(old))
k32.CloseHandle(hp)
hp2 = k32.OpenProcess(0x0800, False, pr.pid)
nt.NtResumeProcess(hp2)
k32.CloseHandle(hp2)

time.sleep(3.0)
u32.GetParent.argtypes = [ctypes.c_void_p]
u32.GetParent.restype = ctypes.c_void_p
u32.GetWindow.argtypes = [ctypes.c_void_p, ctypes.c_uint]
u32.GetWindow.restype = ctypes.c_void_p
u32.GetWindowLongW.argtypes = [ctypes.c_void_p, ctypes.c_int]
u32.GetWindowLongW.restype = ctypes.c_uint32
u32.GetPropA.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
u32.GetPropA.restype = ctypes.c_uint32

main_hwnd = None
@ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
def cb(hwnd, _):
    global main_hwnd
    pid = ctypes.c_ulong()
    u32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
    if pid.value == pr.pid:
        cls = ctypes.create_unicode_buffer(128)
        ttl = ctypes.create_unicode_buffer(256)
        u32.GetClassNameW(hwnd, cls, 128)
        u32.GetWindowTextW(hwnd, ttl, 256)
        if ttl.value == "ImageMixer": main_hwnd = hwnd
        par = u32.GetParent(hwnd) or 0
        own = u32.GetWindow(hwnd, 4) or 0 # GW_OWNER
        prop = u32.GetPropA(hwnd, b"AfxOldWndProc423")
        if "tooltips" in cls.value.lower() or "#32770" in cls.value:
            print(f"hwnd=0x{hwnd:X} cls={cls.value!r} ttl={ttl.value!r} par=0x{par:X} own=0x{own:X} AfxOld=0x{prop:08X}")
    return True
u32.EnumWindows(cb, 0)

# List all direct child IDs of main_hwnd:
print("\nDirect children of main_hwnd:")
@ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
def ch_cb(ch, _):
    if u32.GetParent(ch) == main_hwnd:
        cid = u32.GetDlgCtrlID(ch)
        cls = ctypes.create_unicode_buffer(128)
        u32.GetClassNameW(ch, cls, 128)
        print(f"  ch=0x{ch:X} id={cid} vis={u32.IsWindowVisible(ch)} cls={cls.value!r}")
    return True
u32.EnumChildWindows(main_hwnd, ch_cb, 0)
pr.terminate()
