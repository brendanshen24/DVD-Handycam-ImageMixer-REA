import subprocess, time, ctypes, os
from ctypes import wintypes

u32 = ctypes.windll.user32
k32 = ctypes.windll.kernel32
u32.GetDlgItem.argtypes = [wintypes.HWND, ctypes.c_int]
u32.GetDlgItem.restype = wintypes.HWND
u32.SendMessageA.argtypes = [wintypes.HWND, wintypes.UINT, wintypes.WPARAM, wintypes.LPARAM]
u32.SendMessageA.restype = ctypes.c_long
u32.PostMessageW.argtypes = [wintypes.HWND, wintypes.UINT, wintypes.WPARAM, wintypes.LPARAM]
u32.GetWindowRect.argtypes = [wintypes.HWND, ctypes.POINTER(wintypes.RECT)]

ROOT = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "ImageMixerWin11")
LNCH = os.path.join(ROOT, "ImageMixerWin11.exe")

def find_pid(name):
    snap = k32.CreateToolhelp32Snapshot(2, 0)
    class PE(ctypes.Structure):
        _fields_ = [("dwSize", wintypes.DWORD), ("cntUsage", wintypes.DWORD), ("th32ProcessID", wintypes.DWORD),
                    ("th32DefaultHeapID", ctypes.POINTER(wintypes.ULONG)), ("th32ModuleID", wintypes.DWORD),
                    ("cntThreads", wintypes.DWORD), ("th32ParentProcessID", wintypes.DWORD),
                    ("pcPriClassBase", ctypes.c_long), ("dwFlags", wintypes.DWORD), ("szExeFile", wintypes.WCHAR * 260)]
    pe = PE(); pe.dwSize = ctypes.sizeof(pe)
    out = []
    if k32.Process32FirstW(snap, ctypes.byref(pe)):
        while True:
            if pe.szExeFile.lower() == name.lower(): out.append(pe.th32ProcessID)
            if not k32.Process32NextW(snap, ctypes.byref(pe)): break
    k32.CloseHandle(snap)
    return out

def kill_pid(pid):
    hp = k32.OpenProcess(1, False, pid)
    if hp: k32.TerminateProcess(hp, 0); k32.CloseHandle(hp)

def enum_wins(pid):
    res = []
    @ctypes.WINFUNCTYPE(ctypes.c_bool, wintypes.HWND, wintypes.LPARAM)
    def cb(h, _):
        p = wintypes.DWORD()
        u32.GetWindowThreadProcessId(h, ctypes.byref(p))
        if p.value == pid and u32.IsWindowVisible(h):
            c = ctypes.create_unicode_buffer(128)
            t = ctypes.create_unicode_buffer(256)
            u32.GetClassNameW(h, c, 128)
            u32.GetWindowTextW(h, t, 256)
            rc = wintypes.RECT()
            u32.GetWindowRect(h, ctypes.byref(rc))
            res.append((h, c.value, t.value, (rc.left, rc.top, rc.right, rc.bottom)))
        return True
    u32.EnumWindows(cb, 0)
    return res

def dump_all_children(h):
    res = []
    @ctypes.WINFUNCTYPE(ctypes.c_bool, wintypes.HWND, wintypes.LPARAM)
    def cb(w, _):
        c = ctypes.create_unicode_buffer(128)
        t = ctypes.create_unicode_buffer(256)
        u32.GetClassNameW(w, c, 128)
        u32.GetWindowTextW(w, t, 256)
        cid = u32.GetDlgCtrlID(w)
        rc = wintypes.RECT()
        u32.GetWindowRect(w, ctypes.byref(rc))
        res.append((w, cid, c.value, t.value, u32.IsWindowVisible(w), (rc.right-rc.left, rc.bottom-rc.top)))
        return True
    u32.EnumChildWindows(h, cb, 0)
    return res

def wait_app(exe, flag):
    for p in find_pid(exe): kill_pid(p)
    subprocess.Popen([LNCH, "--app", flag], cwd=ROOT)
    for _ in range(50):
        time.sleep(0.2)
        ps = find_pid(exe)
        if ps:
            ws = enum_wins(ps[0])
            for h, c, t, r in ws:
                if t == "ImageMixer": return ps[0], h
    raise RuntimeError(f"Timeout {exe}")

# Check Imxinput.exe
pid, mh = wait_app("Imxinput.exe", "Imxinput")
tab = u32.GetDlgItem(mh, 2080)
u32.PostMessageW(tab, 0x0201, 1, 0x00050005)
u32.PostMessageW(tab, 0x0202, 0, 0x00050005)
time.sleep(5.0)
for h, c, t, r in enum_wins(pid):
    if c.startswith("tooltips"): continue
    print(f"Imxinput top {h} {c} {t!r} rect={r}")
    for w, cid, cc, tt, vis, sz in dump_all_children(h):
        if vis:
            print(f"  child id={cid} cls={cc} sz={sz} txt={tt!r}")
            if "ComboBox" in cc:
                cnt = u32.SendMessageA(w, 0x0146, 0, 0)
                sel = u32.SendMessageA(w, 0x0147, 0, 0)
                items = []
                for i in range(max(0, cnt)):
                    buf = ctypes.create_string_buffer(256)
                    u32.SendMessageA(w, 0x0148, i, ctypes.addressof(buf))
                    items.append(buf.value.decode("mbcs", "replace"))
                print(f"    -> cursel={sel} items={items}")

try:
    from PIL import ImageGrab
    out_png = os.path.join(os.path.dirname(os.path.abspath(__file__)), "handycam_ui_check.png")
    ImageGrab.grab().save(out_png)
    print("Saved screenshot " + out_png)
except Exception as e:
    print("No PIL screenshot:", e)

for p in find_pid("Imxinput.exe"): kill_pid(p)

# Also check IMxVCDDVD.exe combos
pid2, mh2 = wait_app("IMxVCDDVD.exe", "IMxVCDDVD")
time.sleep(1.5)
print("IMxVCDDVD top:", [(c, t) for _, c, t, _ in enum_wins(pid2) if not c.startswith("tooltips")])
for w, cid, cc, tt, vis, sz in dump_all_children(mh2):
    if vis and "ComboBox" in cc:
        cnt = u32.SendMessageA(w, 0x0146, 0, 0)
        sel = u32.SendMessageA(w, 0x0147, 0, 0)
        items = []
        for i in range(max(0, cnt)):
            buf = ctypes.create_string_buffer(256)
            u32.SendMessageA(w, 0x0148, i, ctypes.addressof(buf))
            items.append(buf.value.decode("mbcs", "replace"))
        print(f"  IMxVCDDVD Combo id={cid} cursel={sel} items={items}")
for p in find_pid("IMxVCDDVD.exe"): kill_pid(p)
print("FULL_UI_CHECK_DONE")
