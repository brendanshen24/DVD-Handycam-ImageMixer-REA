import subprocess, time, os, ctypes
from ctypes import wintypes

user32 = ctypes.windll.user32
kernel32 = ctypes.windll.kernel32
base = r"C:\Program Files (x86)\PIXELA\ImageMixer"

# Wait for Imxinput to check if TID 2596 EIP stays spinning in 0x9cc9c or moves (check 20 samples 0.2s apart)
p = subprocess.Popen([os.path.join(base, "Imxinput.exe")], cwd=base)
time.sleep(5)
tsnap = kernel32.CreateToolhelp32Snapshot(0x4, 0)
class TE(ctypes.Structure):
    _fields_ = [("dwSize",wintypes.DWORD),("c",wintypes.DWORD),("tid",wintypes.DWORD),("pid",wintypes.DWORD),("p",wintypes.LONG),("d",wintypes.LONG),("f",wintypes.DWORD)]
te = TE(); te.dwSize = ctypes.sizeof(te)
tids = []
if kernel32.Thread32First(tsnap, ctypes.byref(te)):
    while True:
        if te.pid == p.pid: tids.append(te.tid)
        if not kernel32.Thread32Next(tsnap, ctypes.byref(te)): break
kernel32.CloseHandle(tsnap)
main_tid = tids[0]
# Also enumerate ALL windows (visible and hidden) + styles + rect of Imxinput
wins = []
EnumWindowsProc = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)
def cb(hwnd, lp):
    pid = wintypes.DWORD()
    user32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
    if pid.value == p.pid:
        l = user32.GetWindowTextLengthW(hwnd)
        b = ctypes.create_unicode_buffer(l+1); user32.GetWindowTextW(hwnd, b, l+1)
        c = ctypes.create_unicode_buffer(64); user32.GetClassNameW(hwnd, c, 64)
        st = user32.GetWindowLongW(hwnd, -16)
        ex = user32.GetWindowLongW(hwnd, -20)
        rc = wintypes.RECT(); user32.GetWindowRect(hwnd, ctypes.byref(rc))
        wins.append((hwnd, c.value, b.value, user32.IsWindowVisible(hwnd), hex(st), hex(ex), (rc.left, rc.top, rc.right, rc.bottom)))
    return True
user32.EnumWindows(EnumWindowsProc(cb), 0)
print("Imxinput windows at 5s:")
for w in wins: print(" ", w)

# Check thread CPU time (GetThreadTimes) for main_tid over 3s to see if spinning at 100% CPU vs idle!
ht = kernel32.OpenThread(0x40, False, main_tid)
ct, et, kt1, ut1 = wintypes.FILETIME(), wintypes.FILETIME(), wintypes.FILETIME(), wintypes.FILETIME()
kernel32.GetThreadTimes(ht, ctypes.byref(ct), ctypes.byref(et), ctypes.byref(kt1), ctypes.byref(ut1))
time.sleep(3)
kt2, ut2 = wintypes.FILETIME(), wintypes.FILETIME()
kernel32.GetThreadTimes(ht, ctypes.byref(ct), ctypes.byref(et), ctypes.byref(kt2), ctypes.byref(ut2))
k_ms = ((kt2.dwHighDateTime<<32|kt2.dwLowDateTime)-(kt1.dwHighDateTime<<32|kt1.dwLowDateTime))/10000
u_ms = ((ut2.dwHighDateTime<<32|ut2.dwLowDateTime)-(ut1.dwHighDateTime<<32|ut1.dwLowDateTime))/10000
print(f"Imxinput main_tid CPU over 3000ms: kernel={k_ms:.1f}ms user={u_ms:.1f}ms")
kernel32.CloseHandle(ht)
p.kill(); p.wait()
