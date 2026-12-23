# Check what 2010, 2030, 2040, 2080 tabs are and test clicking them individually in fresh Imxinput.exe instances
import subprocess, time, ctypes, os, struct

u32 = ctypes.windll.user32
k32 = ctypes.windll.kernel32
nt = ctypes.windll.ntdll
BASE = r"C:\Program Files (x86)\PIXELA\ImageMixer"

def run_click(tab_id):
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
            if ttl.value == "ImageMixer": main_hwnd = hwnd
        return True
    u32.EnumWindows(fm, 0)
    ch = u32.GetDlgItem(main_hwnd, tab_id)
    if ch:
        u32.PostMessageW(ch, 0x0201, 1, 0x00050005)
        u32.PostMessageW(ch, 0x0202, 0, 0x00050005)
    time.sleep(2.0)
    rc = pr.poll()
    wins = []
    @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
    def ew(hwnd, _):
        pid = ctypes.c_ulong()
        u32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
        if pid.value == pr.pid and u32.IsWindowVisible(hwnd):
            ttl = ctypes.create_unicode_buffer(256)
            cls = ctypes.create_unicode_buffer(128)
            u32.GetWindowTextW(hwnd, ttl, 256)
            u32.GetClassNameW(hwnd, cls, 128)
            wins.append((cls.value, ttl.value))
        return True
    u32.EnumWindows(ew, 0)
    print(f"Tab {tab_id}: rc={rc} wins={wins}")
    pr.terminate()
    try: pr.wait(2)
    except: pr.kill()

for tid in [2010, 2030, 2040, 2080]:
    run_click(tid)
