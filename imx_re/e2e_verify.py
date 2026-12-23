import subprocess, time, ctypes, os
from ctypes import wintypes

k32 = ctypes.windll.kernel32
u32 = ctypes.windll.user32
u32.GetDlgItem.argtypes = [wintypes.HWND, ctypes.c_int]
u32.GetDlgItem.restype = wintypes.HWND
u32.PostMessageW.argtypes = [wintypes.HWND, wintypes.UINT, wintypes.WPARAM, wintypes.LPARAM]
TH32CS_SNAPPROCESS = 0x00000002
TH32CS_SNAPMODULE  = 0x00000008
TH32CS_SNAPMODULE32 = 0x00000010

class PROCESSENTRY32W(ctypes.Structure):
    _fields_ = [
        ("dwSize", wintypes.DWORD), ("cntUsage", wintypes.DWORD), ("th32ProcessID", wintypes.DWORD),
        ("th32DefaultHeapID", ctypes.POINTER(wintypes.ULONG)), ("th32ModuleID", wintypes.DWORD),
        ("cntThreads", wintypes.DWORD), ("th32ParentProcessID", wintypes.DWORD),
        ("pcPriClassBase", ctypes.c_long), ("dwFlags", wintypes.DWORD), ("szExeFile", wintypes.WCHAR * 260)
    ]

class MODULEENTRY32W(ctypes.Structure):
    _fields_ = [
        ("dwSize", wintypes.DWORD), ("th32ModuleID", wintypes.DWORD), ("th32ProcessID", wintypes.DWORD),
        ("GlblcntUsage", wintypes.DWORD), ("ProccntUsage", wintypes.DWORD), ("modBaseAddr", ctypes.POINTER(ctypes.c_byte)),
        ("modBaseSize", wintypes.DWORD), ("hModule", wintypes.HMODULE), ("szModule", wintypes.WCHAR * 256),
        ("szExePath", wintypes.WCHAR * 260)
    ]

class FILETIME(ctypes.Structure):
    _fields_ = [("dwLowDateTime", ctypes.c_uint32), ("dwHighDateTime", ctypes.c_uint32)]

def get_cpu_ms(pid):
    hp = k32.OpenProcess(0x0400, False, pid)
    if not hp: return -1.0
    c, e, k, u = FILETIME(), FILETIME(), FILETIME(), FILETIME()
    res = -1.0
    if k32.GetProcessTimes(hp, ctypes.byref(c), ctypes.byref(e), ctypes.byref(k), ctypes.byref(u)):
        res = (((k.dwHighDateTime << 32) | k.dwLowDateTime) + ((u.dwHighDateTime << 32) | u.dwLowDateTime)) / 10000.0
    k32.CloseHandle(hp)
    return res

def find_procs(exe_name):
    snap = k32.CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0)
    pe = PROCESSENTRY32W()
    pe.dwSize = ctypes.sizeof(pe)
    res = []
    if k32.Process32FirstW(snap, ctypes.byref(pe)):
        while True:
            if pe.szExeFile.lower() == exe_name.lower():
                res.append(pe.th32ProcessID)
            if not k32.Process32NextW(snap, ctypes.byref(pe)): break
    k32.CloseHandle(snap)
    return res

def list_modules(pid):
    snap = k32.CreateToolhelp32Snapshot(TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32, pid)
    me = MODULEENTRY32W()
    me.dwSize = ctypes.sizeof(me)
    mods = []
    if snap != -1 and snap != 0xFFFFFFFFFFFFFFFF:
        if k32.Module32FirstW(snap, ctypes.byref(me)):
            while True:
                mods.append((me.szModule, me.szExePath))
                if not k32.Module32NextW(snap, ctypes.byref(me)): break
        k32.CloseHandle(snap)
    return mods

def enum_pid_windows(pid):
    res = []
    @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
    def cb(hwnd, _):
        p = ctypes.c_ulong()
        u32.GetWindowThreadProcessId(hwnd, ctypes.byref(p))
        if p.value == pid and u32.IsWindowVisible(hwnd):
            cls = ctypes.create_unicode_buffer(128)
            ttl = ctypes.create_unicode_buffer(256)
            u32.GetClassNameW(hwnd, cls, 128)
            u32.GetWindowTextW(hwnd, ttl, 256)
            res.append((hwnd, cls.value, ttl.value))
        return True
    u32.EnumWindows(cb, 0)
    return res

def kill_pid(pid):
    hp = k32.OpenProcess(1, False, pid)
    if hp:
        k32.TerminateProcess(hp, 0)
        k32.CloseHandle(hp)

def kill_all_imx():
    for nm in ["ImageMix.exe", "Imxinput.exe", "PartialMovieEdit.exe", "ImxLay.exe", "IMxVCDDVD.exe"]:
        for pid in find_procs(nm):
            kill_pid(pid)

ROOT = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "ImageMixerWin11")
LNCH = os.path.join(ROOT, "ImageMixerWin11.exe")
kill_all_imx()

# Run setup + C test_compat first
r = subprocess.run([LNCH, "--setup-only"])
assert r.returncode == 0
tc = subprocess.run([os.path.join(ROOT, r"build\test_compat.exe")], capture_output=True, text=True)
print(tc.stdout)
assert tc.returncode == 0 and "ALL_TESTS_PASSED" in tc.stdout

# 1. Test all 5 apps launched via ImageMixerWin11.exe --app <app>
for app_flag, exe_name, extra in [
    ("ImageMix", "ImageMix.exe", []),
    ("ImxLay", "ImxLay.exe", []),
    ("PartialMovieEdit", "PartialMovieEdit.exe", [os.path.join(ROOT, r"app\VideoSample\Sample1.mpg")]),
    ("IMxVCDDVD", "IMxVCDDVD.exe", []),
    ("Imxinput", "Imxinput.exe", []),
]:
    t0 = time.time()
    subprocess.Popen([LNCH, "--app", app_flag] + extra, cwd=ROOT)
    pid = None
    wins = []
    for _ in range(40):
        time.sleep(0.2)
        pids = find_procs(exe_name)
        if pids:
            pid = pids[0]
            wins = enum_pid_windows(pid)
            if any(w[2] == "ImageMixer" for w in wins):
                break
    elapsed = time.time() - t0
    mods = list_modules(pid) if pid else []
    has_compat = any(m[0].lower() == "imxcompat.dll" for m in mods)
    c0 = get_cpu_ms(pid) if pid else 0
    time.sleep(1.0)
    c1 = get_cpu_ms(pid) if pid else 0
    cpu_1s = c1 - c0
    print(f"[{exe_name}] t={elapsed:.2f}s pid={pid} compat={has_compat} cpu_1s={cpu_1s:.1f}ms wins={[(w[1], w[2]) for w in wins]}")
    assert pid is not None and has_compat and any(w[2] == "ImageMixer" for w in wins), f"Failed {exe_name}: wins={wins}"
    assert elapsed < 4.0, f"Slow startup {exe_name}: {elapsed}s"
    assert cpu_1s < 100.0, f"High idle CPU {exe_name}: {cpu_1s}ms"

    if exe_name == "Imxinput.exe":
        main_hwnd = [w[0] for w in wins if w[2] == "ImageMixer"][0]
        for tab_id in [2010, 2030, 2040, 2080, 2030]:
            ch = u32.GetDlgItem(main_hwnd, tab_id)
            assert ch != 0, f"Missing tab button {tab_id}"
            u32.PostMessageW(ch, 0x0201, 1, 0x00050005)
            u32.PostMessageW(ch, 0x0202, 0, 0x00050005)
            time.sleep(1.2)
            alive = pid in find_procs("Imxinput.exe")
            cur_mods = [m[0].lower() for m in list_modules(pid)]
            print(f"  -> tab {tab_id}: alive={alive} wins={len(enum_pid_windows(pid))} pii={[m for m in cur_mods if m.endswith('.pii') or m == 'wnaspi32.dll']}")
            assert alive, f"Imxinput.exe crashed switching to tab {tab_id}!"
        c2 = get_cpu_ms(pid)
        time.sleep(1.0)
        c3 = get_cpu_ms(pid)
        print(f"  -> post-tab-switch idle cpu_1s={c3-c2:.1f}ms")
        assert (c3 - c2) < 100.0

    kill_all_imx()
    time.sleep(0.3)

# 2. Test clicking button 1001 in ImageMix.exe -> child process opens with ImxCompat.dll natively
subprocess.Popen([LNCH], cwd=ROOT)
imx_pid = None
for _ in range(30):
    time.sleep(0.2)
    pids = find_procs("ImageMix.exe")
    if pids and any(w[2] == "ImageMixer" for w in enum_pid_windows(pids[0])):
        imx_pid = pids[0]
        break
assert imx_pid is not None
imx_hwnd = [w[0] for w in enum_pid_windows(imx_pid) if w[1] == "#32770" and w[2] == "ImageMixer"][0]
imx_panel = u32.GetDlgItem(imx_hwnd, 10000) or imx_hwnd
btn = u32.GetDlgItem(imx_panel, 1001)
assert btn != 0, "Missing button 1001 in ImageMix"
u32.PostMessageW(btn, 0x0201, 1, 0x00050005)
u32.PostMessageW(btn, 0x0202, 0, 0x00050005)
child_pid = None
child_name = None
for _ in range(30):
    time.sleep(0.2)
    for cname in ["Imxinput.exe", "PartialMovieEdit.exe", "ImxLay.exe", "IMxVCDDVD.exe"]:
        ps = find_procs(cname)
        if ps:
            child_pid = ps[0]; child_name = cname; break
    if child_pid: break
if not child_pid:
    u32.PostMessageW(imx_panel, 0x0111, 1001, btn)
    for _ in range(20):
        time.sleep(0.2)
        for cname in ["Imxinput.exe", "PartialMovieEdit.exe", "ImxLay.exe", "IMxVCDDVD.exe"]:
            ps = find_procs(cname)
            if ps:
                child_pid = ps[0]; child_name = cname; break
        if child_pid: break
assert child_pid is not None, "ImageMix btn 1001 did not spawn child"
time.sleep(1.0)
cmods = [m[0].lower() for m in list_modules(child_pid)]
cwins = [(w[1], w[2]) for w in enum_pid_windows(child_pid)]
print(f"[ImageMix -> btn 1001] spawned {child_name} pid={child_pid} compat={'imxcompat.dll' in cmods} wins={cwins}")
assert 'imxcompat.dll' in cmods
kill_all_imx()
print("ALL_E2E_PASSED")
