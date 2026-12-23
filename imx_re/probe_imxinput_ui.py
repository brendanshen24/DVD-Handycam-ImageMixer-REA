import subprocess, time, ctypes, os, struct

# Launch Imxinput.exe with Perflib + ScrollBar RAM fix, wait for dialog, click File tab / inspect child controls, test stability
u32 = ctypes.windll.user32
k32 = ctypes.windll.kernel32
EXE = r"C:\Program Files (x86)\PIXELA\ImageMixer\Imxinput.exe"
p = subprocess.Popen([EXE], cwd=os.path.dirname(EXE), creationflags=0x4)  # CREATE_SUSPENDED
hp = k32.OpenProcess(0x1F0FFF, False, p.pid)
ht = k32.OpenThread(0x1F0FFF, False, p._handle if False else 0)

def write_u32(addr, val):
    old = ctypes.c_ulong()
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, 0x40, ctypes.byref(old))
    buf = struct.pack("<I", val)
    w = ctypes.c_size_t()
    k32.WriteProcessMemory(hp, ctypes.c_void_p(addr), buf, 4, ctypes.byref(w))
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, old.value, ctypes.byref(old))

write_u32(0x0041DB2E, 0x00200000)
write_u32(0x0041DBCA, 0x00100000)
write_u32(0x0040E6BD, 0x0000000F)
write_u32(0x0040E72C, 0x0000000F)
k32.CloseHandle(hp)

# Resume thread via ctypes NtResumeProcess (simpler than finding thread handle in subprocess)
nt = ctypes.windll.ntdll
hp2 = k32.OpenProcess(0x0800, False, p.pid)  # PROCESS_SUSPEND_RESUME
nt.NtResumeProcess(hp2)
k32.CloseHandle(hp2)

time.sleep(3.0)
wins = []
children = []
@ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
def enum_cb(hwnd, _):
    pid = ctypes.c_ulong()
    u32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
    if pid.value == p.pid and u32.IsWindowVisible(hwnd):
        cls = ctypes.create_unicode_buffer(128)
        ttl = ctypes.create_unicode_buffer(256)
        u32.GetClassNameW(hwnd, cls, 128)
        u32.GetWindowTextW(hwnd, ttl, 256)
        wins.append((hwnd, cls.value, ttl.value))
        @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
        def ch_cb(ch, _):
            cc = ctypes.create_unicode_buffer(128)
            ct = ctypes.create_unicode_buffer(256)
            u32.GetClassNameW(ch, cc, 128)
            u32.GetWindowTextW(ch, ct, 256)
            cid = u32.GetDlgCtrlID(ch)
            if u32.IsWindowVisible(ch):
                children.append((cid, cc.value, ct.value))
            return True
        u32.EnumChildWindows(hwnd, ch_cb, 0)
    return True
u32.EnumWindows(enum_cb, 0)
print("Windows:", wins)
print("Visible children (first 30):", children[:30])
p.terminate()
try: p.wait(3)
except: p.kill()
