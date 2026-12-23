import subprocess, time, ctypes, os

u32 = ctypes.windll.user32
k32 = ctypes.windll.kernel32
APPS = [
    r"C:\Program Files (x86)\PIXELA\ImageMixer\PartialMovieEdit.exe",
    r"C:\Program Files (x86)\PIXELA\ImageMixer\ImxLay.exe",
    r"C:\Program Files (x86)\PIXELA\ImageMixer\IMxVCDDVD.exe",
]

class FILETIME(ctypes.Structure):
    _fields_ = [("dwLowDateTime", ctypes.c_uint32), ("dwHighDateTime", ctypes.c_uint32)]

def get_cpu_ms(hproc):
    c, e, k, u = FILETIME(), FILETIME(), FILETIME(), FILETIME()
    if k32.GetProcessTimes(hproc, ctypes.byref(c), ctypes.byref(e), ctypes.byref(k), ctypes.byref(u)):
        kv = (k.dwHighDateTime << 32) | k.dwLowDateTime
        uv = (u.dwHighDateTime << 32) | u.dwLowDateTime
        return (kv + uv) / 10000.0
    return -1.0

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
            res.append((cls.value, ttl.value))
        return True
    u32.EnumWindows(cb, 0)
    return res

for app in APPS:
    t0 = time.time()
    proc = subprocess.Popen([app], cwd=os.path.dirname(app))
    wins = []
    exit_code = None
    for _ in range(30):
        time.sleep(0.5)
        exit_code = proc.poll()
        wins = enum_pid_windows(proc.pid)
        if exit_code is not None or wins:
            break
    elapsed = time.time() - t0
    cpu_delta = 0.0
    if exit_code is None:
        hp = k32.OpenProcess(0x0400, False, proc.pid)
        c0 = get_cpu_ms(hp) if hp else 0.0
        time.sleep(1.0)
        c1 = get_cpu_ms(hp) if hp else 0.0
        cpu_delta = c1 - c0
        if hp: k32.CloseHandle(hp)
        wins = enum_pid_windows(proc.pid)
        proc.terminate()
        try: proc.wait(3)
        except: proc.kill()
    print(f"{os.path.basename(app)}: elapsed={elapsed:.2f}s exit={exit_code} cpu_1s={cpu_delta:.1f}ms wins={wins}")
