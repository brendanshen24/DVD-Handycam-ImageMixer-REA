import ctypes, subprocess, time, os
from ctypes import wintypes

kernel32 = ctypes.windll.kernel32
user32 = ctypes.windll.user32
CREATE_SUSPENDED = 0x4
class STARTUPINFO(ctypes.Structure):
    _fields_ = [("cb",wintypes.DWORD),("r1",wintypes.LPWSTR),("d",wintypes.LPWSTR),("t",wintypes.LPWSTR),("x",wintypes.DWORD),("y",wintypes.DWORD),("xs",wintypes.DWORD),("ys",wintypes.DWORD),("xc",wintypes.DWORD),("yc",wintypes.DWORD),("fa",wintypes.DWORD),("f",wintypes.DWORD),("sw",wintypes.WORD),("cb2",wintypes.WORD),("r2",wintypes.LPBYTE),("si",wintypes.HANDLE),("so",wintypes.HANDLE),("se",wintypes.HANDLE)]
class PROCESS_INFO(ctypes.Structure):
    _fields_ = [("hProcess",wintypes.HANDLE),("hThread",wintypes.HANDLE),("dwProcessId",wintypes.DWORD),("dwThreadId",wintypes.DWORD)]

si = STARTUPINFO(); si.cb = ctypes.sizeof(si)
pi = PROCESS_INFO()
base = r"C:\Program Files (x86)\PIXELA\ImageMixer"
exe = os.path.join(base, "ImageMix.exe")
ok = kernel32.CreateProcessW(exe, None, None, None, False, CREATE_SUSPENDED, None, base, ctypes.byref(si), ctypes.byref(pi))
print("CreateProcess suspended:", ok, "pid=", pi.dwProcessId)
# Note ImageMix.exe has noReloc (ImageBase=0x00400000)! Patch 0x00401A4E (00 50 00 00 -> 00 00 20 00 = 2MB) and 0x00401AEA (00 04 00 00 -> 00 00 10 00 = 1MB) in RAM only!
old_val = (wintypes.DWORD)()
r = ctypes.c_size_t()
kernel32.ReadProcessMemory(pi.hProcess, ctypes.c_void_p(0x00401A4E), ctypes.byref(old_val), 4, ctypes.byref(r))
print("Before at 00401A4E:", hex(old_val.value))
if old_val.value == 0x5000:
    old_prot = wintypes.DWORD()
    kernel32.VirtualProtectEx(pi.hProcess, ctypes.c_void_p(0x00401A4E), 4, 0x40, ctypes.byref(old_prot))
    new_val = wintypes.DWORD(0x200000)
    kernel32.WriteProcessMemory(pi.hProcess, ctypes.c_void_p(0x00401A4E), ctypes.byref(new_val), 4, ctypes.byref(r))
    kernel32.VirtualProtectEx(pi.hProcess, ctypes.c_void_p(0x00401AEA), 4, 0x40, ctypes.byref(old_prot))
    inc_val = wintypes.DWORD(0x100000)
    kernel32.WriteProcessMemory(pi.hProcess, ctypes.c_void_p(0x00401AEA), ctypes.byref(inc_val), 4, ctypes.byref(r))
kernel32.ResumeThread(pi.hThread)
time.sleep(4)
# Check windows!
wins = []
EnumWindowsProc = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)
def cb(hwnd, lp):
    p = wintypes.DWORD()
    user32.GetWindowThreadProcessId(hwnd, ctypes.byref(p))
    if p.value == pi.dwProcessId:
        l = user32.GetWindowTextLengthW(hwnd); b = ctypes.create_unicode_buffer(l+1); user32.GetWindowTextW(hwnd, b, l+1)
        c = ctypes.create_unicode_buffer(64); user32.GetClassNameW(hwnd, c, 64)
        wins.append((c.value, b.value, user32.IsWindowVisible(hwnd)))
    return True
user32.EnumWindows(EnumWindowsProc(cb), 0)
print("ImageMix windows after 4s with PerfLib buffer fix:", wins)
kernel32.TerminateProcess(pi.hProcess, 0)
kernel32.CloseHandle(pi.hThread); kernel32.CloseHandle(pi.hProcess)
