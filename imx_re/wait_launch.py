import ctypes, time, subprocess, os
from ctypes import wintypes

user32 = ctypes.windll.user32
def get_visible_wins(pid):
    res = []
    EnumWindowsProc = ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)
    def cb(hwnd, lp):
        p = wintypes.DWORD()
        user32.GetWindowThreadProcessId(hwnd, ctypes.byref(p))
        if p.value == pid and user32.IsWindowVisible(hwnd):
            l = user32.GetWindowTextLengthW(hwnd)
            b = ctypes.create_unicode_buffer(l+1)
            user32.GetWindowTextW(hwnd, b, l+1)
            c = ctypes.create_unicode_buffer(64)
            user32.GetClassNameW(hwnd, c, 64)
            res.append((c.value, b.value))
        return True
    user32.EnumWindows(EnumWindowsProc(cb), 0)
    return res

base = r"C:\Program Files (x86)\PIXELA\ImageMixer"
for exe in ["ImageMix.exe", "ImxLay.exe", "Imxinput.exe"]:
    t0 = time.time()
    proc = subprocess.Popen([os.path.join(base, exe)], cwd=base)
    shown = None
    while time.time() - t0 < 35:
        if proc.poll() is not None:
            print(f"{exe}: EXITED rc={proc.returncode} at {time.time()-t0:.1f}s")
            break
        wins = get_visible_wins(proc.pid)
        non_ime = [w for w in wins if w[0] not in ('MSCTFIME UI', 'IME')]
        if non_ime and any(w[1] or w[0] != 'tooltips_class32' for w in non_ime):
            shown = (time.time() - t0, non_ime)
            break
        time.sleep(0.5)
    if shown:
        print(f"{exe}: VISIBLE at {shown[0]:.1f}s -> {shown[1]}")
    elif proc.poll() is None:
        print(f"{exe}: STILL NO MAIN WINDOW at 35s! all_wins={get_visible_wins(proc.pid)}")
    if proc.poll() is None:
        proc.kill()
        proc.wait()
