import subprocess, time, ctypes, os, struct

u32 = ctypes.windll.user32
k32 = ctypes.windll.kernel32
nt = ctypes.windll.ntdll

BASE = r"C:\Program Files (x86)\PIXELA\ImageMixer"
SAMPLE = os.path.join(BASE, r"VideoSample\Sample1.mpg")

print("=== TEST PartialMovieEdit.exe with Sample1.mpg ===")
p = subprocess.Popen([os.path.join(BASE, "PartialMovieEdit.exe"), SAMPLE], cwd=BASE)
time.sleep(3.5)
print("PartialMovieEdit poll:", p.poll())
wins = []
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
    return True
u32.EnumWindows(enum_cb, 0)
print("PartialMovieEdit windows:", wins)
p.terminate()
try: p.wait(3)
except: p.kill()

print("\n=== TEST Imxinput.exe clicking DVD / CD / File tabs ===")
def launch_imxinput():
    pr = subprocess.Popen([os.path.join(BASE, "Imxinput.exe")], cwd=BASE, creationflags=0x4)
    hp = k32.OpenProcess(0x1F0FFF, False, pr.pid)
    for addr, val in [(0x0041DB2E, 0x00200000), (0x0041DBCA, 0x00100000), (0x0040E6BD, 0x0000000F), (0x0040E72C, 0x0000000F)]:
        old = ctypes.c_ulong()
        k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, 0x40, ctypes.byref(old))
        w = ctypes.c_size_t()
        k32.WriteProcessMemory(hp, ctypes.c_void_p(addr), struct.pack("<I", val), 4, ctypes.byref(w))
        k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, old.value, ctypes.byref(old))
    k32.CloseHandle(hp)
    hp2 = k32.OpenProcess(0x0800, False, pr.pid)
    nt.NtResumeProcess(hp2)
    k32.CloseHandle(hp2)
    return pr

pr = launch_imxinput()
time.sleep(2.5)
main_hwnd = None
@ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
def find_main(hwnd, _):
    global main_hwnd
    pid = ctypes.c_ulong()
    u32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
    if pid.value == pr.pid and u32.IsWindowVisible(hwnd):
        ttl = ctypes.create_unicode_buffer(256)
        u32.GetWindowTextW(hwnd, ttl, 256)
        if ttl.value == "ImageMixer":
            main_hwnd = hwnd
    return True
u32.EnumWindows(find_main, 0)
print("Main hwnd:", main_hwnd)
if main_hwnd:
    for ctrl_id, name in [(2010, "tab_2010"), (2030, "tab_2030"), (2040, "tab_2040"), (2080, "tab_2080")]:
        ch = u32.GetDlgItem(main_hwnd, ctrl_id)
        print(f"Clicking {name} hwnd={ch}")
        if ch:
            u32.PostMessageW(ch, 0x0201, 1, 0x00050005) # WM_LBUTTONDOWN
            u32.PostMessageW(ch, 0x0202, 0, 0x00050005) # WM_LBUTTONUP
        time.sleep(2.0)
        # Check for popups or freezes
        popups = []
        @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
        def enum_all(hwnd, _):
            pid = ctypes.c_ulong()
            u32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
            if pid.value == pr.pid and u32.IsWindowVisible(hwnd):
                ttl = ctypes.create_unicode_buffer(256)
                cls = ctypes.create_unicode_buffer(128)
                u32.GetWindowTextW(hwnd, ttl, 256)
                u32.GetClassNameW(hwnd, cls, 128)
                popups.append((hwnd, cls.value, ttl.value))
            return True
        u32.EnumWindows(enum_all, 0)
        print(f"  after {name}: poll={pr.poll()} popups={popups}")
pr.terminate()
try: pr.wait(3)
except: pr.kill()
