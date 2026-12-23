import ctypes, subprocess, struct, os, time
from ctypes import wintypes

k32 = ctypes.windll.kernel32
u32 = ctypes.windll.user32
psapi = ctypes.windll.psapi
psapi.EnumProcessModulesEx.argtypes = [wintypes.HANDLE, ctypes.POINTER(wintypes.HMODULE), wintypes.DWORD, ctypes.POINTER(wintypes.DWORD), wintypes.DWORD]
psapi.GetModuleFileNameExW.argtypes = [wintypes.HANDLE, wintypes.HMODULE, wintypes.LPWSTR, wintypes.DWORD]

class EXCEPTION_RECORD(ctypes.Structure): pass
EXCEPTION_RECORD._fields_ = [
    ("ExceptionCode", wintypes.DWORD), ("ExceptionFlags", wintypes.DWORD),
    ("ExceptionRecord", ctypes.POINTER(EXCEPTION_RECORD)), ("ExceptionAddress", wintypes.LPVOID),
    ("NumberParameters", wintypes.DWORD), ("ExceptionInformation", ctypes.c_size_t * 15),
]
class EXCEPTION_DEBUG_INFO(ctypes.Structure):
    _fields_ = [("ExceptionRecord", EXCEPTION_RECORD), ("dwFirstChance", wintypes.DWORD)]
class DEBUG_EVENT_U(ctypes.Union):
    _fields_ = [("Exception", EXCEPTION_DEBUG_INFO), ("pad", ctypes.c_byte * 160)]
class DEBUG_EVENT(ctypes.Structure):
    _fields_ = [("dwDebugEventCode", wintypes.DWORD), ("dwProcessId", wintypes.DWORD), ("dwThreadId", wintypes.DWORD), ("u", DEBUG_EVENT_U)]

BASE = r"C:\Program Files (x86)\PIXELA\ImageMixer"
p = subprocess.Popen([os.path.join(BASE, "Imxinput.exe")], cwd=BASE, creationflags=0x4)
hp = k32.OpenProcess(0x1F0FFF, False, p.pid)
for addr, val in [(0x0041DB2E, 0x00200000), (0x0041DBCA, 0x00100000), (0x0040E6BD, 0x0000000F), (0x0040E72C, 0x0000000F)]:
    old = ctypes.c_ulong()
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, 0x40, ctypes.byref(old))
    k32.WriteProcessMemory(hp, ctypes.c_void_p(addr), struct.pack("<I", val), 4, None)
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 4, old.value, ctypes.byref(old))
k32.DebugActiveProcess(p.pid)
k32.DebugSetProcessKillOnExit(True)
ctypes.windll.ntdll.NtResumeProcess(hp)

def find_mod(eip):
    mods = (wintypes.HMODULE * 256)()
    cb = wintypes.DWORD()
    psapi.EnumProcessModulesEx(hp, mods, ctypes.sizeof(mods), ctypes.byref(cb), 0x03)
    best = None
    for i in range(cb.value // ctypes.sizeof(wintypes.HMODULE)):
        base = mods[i]
        if base <= eip and (best is None or base > best[0]):
            name = ctypes.create_unicode_buffer(260)
            psapi.GetModuleFileNameExW(hp, base, name, 260)
            best = (base, name.value)
    return best

ev = DEBUG_EVENT()
t0 = time.time()
clicked = False
while time.time() - t0 < 6.0:
    if not clicked and time.time() - t0 > 2.5:
        clicked = True
        main_hwnd = None
        @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
        def fm(hwnd, _):
            global main_hwnd
            pid = ctypes.c_ulong()
            u32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))
            if pid.value == p.pid and u32.IsWindowVisible(hwnd):
                ttl = ctypes.create_unicode_buffer(256)
                u32.GetWindowTextW(hwnd, ttl, 256)
                if ttl.value == "ImageMixer": main_hwnd = hwnd
            return True
        u32.EnumWindows(fm, 0)
        ch = u32.GetDlgItem(main_hwnd, 2030)
        u32.PostMessageW(ch, 0x0201, 1, 0x00050005)
        u32.PostMessageW(ch, 0x0202, 0, 0x00050005)
    if k32.WaitForDebugEvent(ctypes.byref(ev), 100):
        cont = 0x00010002
        if ev.dwDebugEventCode == 1:
            er = ev.u.Exception.ExceptionRecord
            if er.ExceptionCode == 0xC0000005:
                eip = er.ExceptionAddress or 0
                info = [er.ExceptionInformation[i] for i in range(er.NumberParameters)]
                mod = find_mod(eip)
                print(f"AV fc={ev.u.Exception.dwFirstChance} eip=0x{eip:08X} ({os.path.basename(mod[1]) if mod else '?'}+0x{eip-mod[0] if mod else 0:X}) info={[hex(x) for x in info]}")
                ht = k32.OpenThread(0x1F03FF, False, ev.dwThreadId)
                buf = ctypes.create_string_buffer(716)
                struct.pack_into("<I", buf, 0, 0x00010007)
                if k32.Wow64GetThreadContext(ht, buf):
                    code_b = ctypes.create_string_buffer(16)
                    k32.ReadProcessMemory(hp, ctypes.c_void_p(eip), code_b, 16, None)
                    print("  bytes@EIP:", code_b.raw.hex())
                    esp_v = struct.unpack_from("<I", buf, 0xC4)[0]
                    st = ctypes.create_string_buffer(32)
                    k32.ReadProcessMemory(hp, ctypes.c_void_p(esp_v), st, 32, None)
                    print("  stack:", [hex(x) for x in struct.unpack("<8I", st.raw)])
                k32.CloseHandle(ht)
                cont = 0x80010001
            elif er.ExceptionCode not in (0x80000003, 0x40010006, 0x406D1388, 0x4000001F):
                print(f"EXC 0x{er.ExceptionCode:08X}")
                cont = 0x80010001
                if ev.u.Exception.dwFirstChance == 0: break
        elif ev.dwDebugEventCode == 5: break
        k32.ContinueDebugEvent(ev.dwProcessId, ev.dwThreadId, cont)
p.kill()
