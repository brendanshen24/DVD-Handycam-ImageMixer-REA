import ctypes, time, os
from ctypes import wintypes

kernel32 = ctypes.windll.kernel32
user32 = ctypes.windll.user32

# Probe 1: Run Imxinput.exe with in-memory test: fix HKEY_PERFORMANCE_DATA buffer size (0041DB2E -> 2MB) AND check what HWND 0040E690 loops on or if NOPping 0040E6EC (ShowScrollBar) / adding SIF_DISABLENOSCROLL (0x8 to flags 7 -> 0xF) fixes the loop!
# First let's test changing SIF_ALL (7) -> SIF_ALL | SIF_DISABLENOSCROLL (0xF -> 0x0F? Wait: SIF_DISABLENOSCROLL=8, 7|8 = 0xF!) OR checking why it loops!
class STARTUPINFO(ctypes.Structure):
    _fields_ = [("cb",wintypes.DWORD),("r1",wintypes.LPWSTR),("d",wintypes.LPWSTR),("t",wintypes.LPWSTR),("x",wintypes.DWORD),("y",wintypes.DWORD),("xs",wintypes.DWORD),("ys",wintypes.DWORD),("xc",wintypes.DWORD),("yc",wintypes.DWORD),("fa",wintypes.DWORD),("f",wintypes.DWORD),("sw",wintypes.WORD),("cb2",wintypes.WORD),("r2",wintypes.LPBYTE),("si",wintypes.HANDLE),("so",wintypes.HANDLE),("se",wintypes.HANDLE)]
class PROCESS_INFO(ctypes.Structure):
    _fields_ = [("hProcess",wintypes.HANDLE),("hThread",wintypes.HANDLE),("dwProcessId",wintypes.DWORD),("dwThreadId",wintypes.DWORD)]

def probe_imxinput(patch_desc, patches):
    si = STARTUPINFO(); si.cb = ctypes.sizeof(si)
    pi = PROCESS_INFO()
    base = r"C:\Program Files (x86)\PIXELA\ImageMixer"
    exe = os.path.join(base, "Imxinput.exe")
    kernel32.CreateProcessW(exe, None, None, None, False, 0x4, None, base, ctypes.byref(si), ctypes.byref(pi))
    try:
        for addr, expected, val in patches:
            cur = (ctypes.c_ubyte * len(expected))()
            r = ctypes.c_size_t()
            kernel32.ReadProcessMemory(pi.hProcess, ctypes.c_void_p(addr), cur, len(expected), ctypes.byref(r))
            assert bytes(cur) == expected, f"Mismatch at {hex(addr)}: {bytes(cur).hex()} != {expected.hex()}"
            op = wintypes.DWORD()
            kernel32.VirtualProtectEx(pi.hProcess, ctypes.c_void_p(addr), len(val), 0x40, ctypes.byref(op))
            buf = (ctypes.c_ubyte * len(val))(*val)
            kernel32.WriteProcessMemory(pi.hProcess, ctypes.c_void_p(addr), buf, len(val), ctypes.byref(r))
    except Exception:
        kernel32.TerminateProcess(pi.hProcess, 0)
        raise
    kernel32.ResumeThread(pi.hThread)
    time.sleep(5)
    wins = []
    EnumWindowsProc = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)
    def cb(hwnd, lp):
        p = wintypes.DWORD()
        user32.GetWindowThreadProcessId(hwnd, ctypes.byref(p))
        if p.value == pi.dwProcessId:
            l = user32.GetWindowTextLengthW(hwnd); b = ctypes.create_unicode_buffer(l+1); user32.GetWindowTextW(hwnd, b, l+1)
            c = ctypes.create_unicode_buffer(64); user32.GetClassNameW(hwnd, c, 64)
            vis = user32.IsWindowVisible(hwnd)
            if vis or b.value: wins.append((c.value, b.value, vis))
        return True
    user32.EnumWindows(EnumWindowsProc(cb), 0)
    # Check CPU
    ht = kernel32.OpenThread(0x40, False, pi.dwThreadId)
    ct, et, kt1, ut1 = wintypes.FILETIME(), wintypes.FILETIME(), wintypes.FILETIME(), wintypes.FILETIME()
    kernel32.GetThreadTimes(ht, ctypes.byref(ct), ctypes.byref(et), ctypes.byref(kt1), ctypes.byref(ut1))
    time.sleep(1.5)
    kt2, ut2 = wintypes.FILETIME(), wintypes.FILETIME()
    kernel32.GetThreadTimes(ht, ctypes.byref(ct), ctypes.byref(et), ctypes.byref(kt2), ctypes.byref(ut2))
    cpu = (((kt2.dwHighDateTime<<32|kt2.dwLowDateTime)-(kt1.dwHighDateTime<<32|kt1.dwLowDateTime)) + ((ut2.dwHighDateTime<<32|ut2.dwLowDateTime)-(ut1.dwHighDateTime<<32|ut1.dwLowDateTime)))/10000
    print(f"[{patch_desc}] wins={wins} | cpu_in_1.5s={cpu:.1f}ms")
    kernel32.CloseHandle(ht)
    kernel32.TerminateProcess(pi.hProcess, 0)
    kernel32.CloseHandle(pi.hThread); kernel32.CloseHandle(pi.hProcess)

probe_imxinput("PerfLib only", [
    (0x0041DB2E, b"\x00\x50\x00\x00", b"\x00\x00\x20\x00"),
    (0x0041DBCA, b"\x00\x04\x00\x00", b"\x00\x00\x10\x00"),
])
probe_imxinput("PerfLib + SIF_DISABLENOSCROLL", [
    (0x0041DB2E, b"\x00\x50\x00\x00", b"\x00\x00\x20\x00"),
    (0x0041DBCA, b"\x00\x04\x00\x00", b"\x00\x00\x10\x00"),
    (0x0040E6BD, b"\x07\x00\x00\x00", b"\x0f\x00\x00\x00"),
    (0x0040E72C, b"\x07\x00\x00\x00", b"\x0f\x00\x00\x00"),
])
# Test C: PerfLib + skip ShowScrollBar & InvalidateRect inside OnSize -> CalcLayout (0040E6A6..0040E6FE) or check!
probe_imxinput("PerfLib + skip ShowScrollBar/InvalidateRect in 0040E690", [
    (0x0041DB2E, b"\x00\x50\x00\x00", b"\x00\x00\x20\x00"),
    (0x0041DBCA, b"\x00\x04\x00\x00", b"\x00\x00\x10\x00"),
    (0x0040E6E4, b"\x8b\x46\x1c\x6a\x01\x6a\x01\x50\xff\x15\x68\x26\x4b\x00\x8b\x4e\x1c\x53\x53\x51\xff\x15\x98\x26\x4b\x00", b"\x90"*26),
])
