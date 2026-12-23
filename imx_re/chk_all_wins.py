import subprocess, time, ctypes, os, struct
# Check what window 0xF18EA / MsgDlg was during startup by printing FindWindow/title/styles of hidden #32770 or calling GetWindowText/GetParent on tooltips in Imxinput after startup!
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
print("=== ALL WINDOWS (INCLUDING INVISIBLE) OWNED BY Imxinput.exe ===")
u32.GetClassLongW.argtypes = [ctypes.c_void_p, ctypes.c_int]
u32.GetWindowLongW.argtypes = [ctypes.c_void_p, ctypes.c_int]
u32.GetWindowLongW.restype = ctypes.c_uint32
u32.GetPropA.argtypes = [ctypes.c_void_p, ctypes.c_char_p]
u32.GetPropA.restype = ctypes.c_uint32
@ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
def cb(hwnd, _):
    pid = ctypes.c_ulong()
    u32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
    if pid.value == pr.pid:
        cls = ctypes.create_unicode_buffer(128)
        ttl = ctypes.create_unicode_buffer(256)
        u32.GetClassNameW(hwnd, cls, 128)
        u32.GetWindowTextW(hwnd, ttl, 256)
        wp = u32.GetWindowLongW(hwnd, -4)
        prop = u32.GetPropA(hwnd, b"AfxOldWndProc423")
        vis = u32.IsWindowVisible(hwnd)
        if "tooltips" in cls.value.lower() or "#32770" in cls.value:
            print(f"  hwnd=0x{hwnd:X} vis={vis} cls={cls.value!r} ttl={ttl.value!r} wndproc=0x{wp:08X} AfxOld=0x{prop:08X}")
    return True
u32.EnumWindows(cb, 0)
pr.terminate()
