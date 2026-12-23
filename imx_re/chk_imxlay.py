import subprocess, time, ctypes, os
from ctypes import wintypes

k32 = ctypes.windll.kernel32
u32 = ctypes.windll.user32
ROOT = r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11"

# 1. Verify exact bytes at 0x0040A0B0..0x0040A140 in ImxLay.exe PE on disk!
raw = open(os.path.join(ROOT, r"app\ImxLay.exe"), "rb").read()
# VA 0x0040A0B0 -> check file offset (Code section starts 0x401000, usually RPtr 0x1000)
import struct
e_lfanew = struct.unpack_from("<I", raw, 0x3C)[0]
nsec = struct.unpack_from("<H", raw, e_lfanew + 6)[0]
opt_sz = struct.unpack_from("<H", raw, e_lfanew + 20)[0]
for i in range(nsec):
    nm, vsz, va, rsz, rptr = struct.unpack_from("<8sIIII", raw, e_lfanew + 24 + opt_sz + i*40)
    if va <= 0xA0B0 < va + vsz:
        foff = 0xA0B0 - va + rptr
        print("ImxLay bytes @0x0040A0B0:", raw[foff:foff+16].hex())
    if va <= 0xA128 < va + vsz:
        foff = 0xA128 - va + rptr
        print("ImxLay bytes @0x0040A128:", raw[foff:foff+16].hex())

# 2. Launch ImxLay.exe and check its windows & children!
subprocess.run(["taskkill", "/F", "/IM", "ImxLay.exe"], capture_output=True)
p = subprocess.Popen([os.path.join(ROOT, r"app\ImxLay.exe")], cwd=os.path.join(ROOT, "app"))
for _ in range(30):
    time.sleep(0.5)
    found = []
    @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
    def cb(hwnd, _):
        pid = ctypes.c_ulong()
        u32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
        if pid.value == p.pid and u32.IsWindowVisible(hwnd):
            cls = ctypes.create_unicode_buffer(128)
            ttl = ctypes.create_unicode_buffer(256)
            u32.GetClassNameW(hwnd, cls, 128)
            u32.GetWindowTextW(hwnd, ttl, 256)
            found.append((hwnd, cls.value, ttl.value))
            @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
            def ch_cb(ch, _):
                ct = ctypes.create_unicode_buffer(256)
                cc = ctypes.create_unicode_buffer(128)
                u32.GetWindowTextW(ch, ct, 256)
                u32.GetClassNameW(ch, cc, 128)
                if ct.value:
                    found.append((ch, "CHILD:" + cc.value, ct.value))
                return True
            u32.EnumChildWindows(hwnd, ch_cb, 0)
        return True
    u32.EnumWindows(cb, 0)
    if found:
        print(f"After wait, wins={found}")
        if any("Microsoft" in x[2] or "ImageMixer" in x[2] or "Warning" in x[2] or "OK" in x[2] or len(found) > 1 for x in found):
            break
time.sleep(1.0)
p.terminate()
