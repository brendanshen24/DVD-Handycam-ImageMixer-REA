import ctypes, time, subprocess, os
from ctypes import wintypes

user32 = ctypes.windll.user32
kernel32 = ctypes.windll.kernel32
TH32CS_SNAPMODULE = 0x8
TH32CS_SNAPMODULE32 = 0x10

class MODULEENTRY32(ctypes.Structure):
    _fields_ = [
        ("dwSize", wintypes.DWORD),
        ("th32ModuleID", wintypes.DWORD),
        ("th32ProcessID", wintypes.DWORD),
        ("GlblcntUsage", wintypes.DWORD),
        ("ProccntUsage", wintypes.DWORD),
        ("modBaseAddr", ctypes.POINTER(wintypes.BYTE)),
        ("modBaseSize", wintypes.DWORD),
        ("hModule", wintypes.HMODULE),
        ("szModule", ctypes.c_wchar * 256),
        ("szExePath", ctypes.c_wchar * 260),
    ]

def enum_proc_windows(pid):
    wins = []
    EnumWindowsProc = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)
    def cb(hwnd, lparam):
        p = wintypes.DWORD()
        user32.GetWindowThreadProcessId(hwnd, ctypes.byref(p))
        if p.value == pid:
            length = user32.GetWindowTextLengthW(hwnd)
            buf = ctypes.create_unicode_buffer(length + 1)
            user32.GetWindowTextW(hwnd, buf, length + 1)
            cls = ctypes.create_unicode_buffer(128)
            user32.GetClassNameW(hwnd, cls, 128)
            vis = user32.IsWindowVisible(hwnd)
            # also enumerate child controls (dialogs / static text / buttons)
            children = []
            def ccb(chwnd, lp):
                cl = user32.GetWindowTextLengthW(chwnd)
                cbuf = ctypes.create_unicode_buffer(cl + 1)
                user32.GetWindowTextW(chwnd, cbuf, cl + 1)
                ccls = ctypes.create_unicode_buffer(64)
                user32.GetClassNameW(chwnd, ccls, 64)
                if cbuf.value:
                    children.append(f"{ccls.value}:{cbuf.value!r}")
                return True
            user32.EnumChildWindows(hwnd, EnumWindowsProc(ccb), 0)
            if vis or buf.value or children:
                wins.append((cls.value, vis, buf.value, children))
        return True
    user32.EnumWindows(EnumWindowsProc(cb), 0)
    return wins

def list_mods32(pid):
    snap = kernel32.CreateToolhelp32Snapshot(TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32, pid)
    if snap == -1:
        return []
    me = MODULEENTRY32()
    me.dwSize = ctypes.sizeof(MODULEENTRY32)
    mods = []
    if kernel32.Module32FirstW(snap, ctypes.byref(me)):
        while True:
            mods.append(me.szModule)
            if not kernel32.Module32NextW(snap, ctypes.byref(me)):
                break
    kernel32.CloseHandle(snap)
    return mods

base = r"C:\Program Files (x86)\PIXELA\ImageMixer"
for exe in ["ImageMix.exe", "Imxinput.exe", "IMxVCDDVD.exe", "ImxLay.exe", "PartialMovieEdit.exe"]:
    path = os.path.join(base, exe)
    print(f"\n=== Launching {exe} ===")
    proc = subprocess.Popen([path], cwd=base)
    time.sleep(4)
    rc = proc.poll()
    if rc is not None:
        print(f"Exited early rc={rc} (0x{rc & 0xffffffff:08x})")
    else:
        wins = enum_proc_windows(proc.pid)
        mods = list_mods32(proc.pid)
        print(f"Running pid={proc.pid}, windows={len(wins)}, mods32={len(mods)}")
        for cls, vis, title, ch in wins:
            print(f"  WIN cls={cls} vis={vis} title={title!r} children={ch[:8]}")
        interesting_mods = [m for m in mods if any(k in m.lower() for k in ['px', 'sony', 'dvd', 'cd', 'imx', 'aspi', 'ddraw', 'mpg', 'vro', 'file', 'mic', 'quartz', 'ax', 'dec', 'res'])]
        print(f"  Key 32-bit mods: {interesting_mods}")
        proc.terminate()
        try:
            proc.wait(timeout=2)
        except subprocess.TimeoutExpired:
            proc.kill()
