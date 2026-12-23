import ctypes, subprocess, struct, os, time
from ctypes import wintypes

k32 = ctypes.windll.kernel32
u32 = ctypes.windll.user32
psapi = ctypes.windll.psapi

psapi.EnumProcessModulesEx.argtypes = [wintypes.HANDLE, ctypes.POINTER(wintypes.HMODULE), wintypes.DWORD, ctypes.POINTER(wintypes.DWORD), wintypes.DWORD]
psapi.GetModuleFileNameExW.argtypes = [wintypes.HANDLE, wintypes.HMODULE, wintypes.LPWSTR, wintypes.DWORD]
k32.GetThreadContext.argtypes = [wintypes.HANDLE, ctypes.c_void_p]

class EXCEPTION_RECORD(ctypes.Structure):
    pass
EXCEPTION_RECORD._fields_ = [
    ("ExceptionCode", wintypes.DWORD),
    ("ExceptionFlags", wintypes.DWORD),
    ("ExceptionRecord", ctypes.POINTER(EXCEPTION_RECORD)),
    ("ExceptionAddress", wintypes.LPVOID),
    ("NumberParameters", wintypes.DWORD),
    ("ExceptionInformation", ctypes.c_size_t * 15),
]
class EXCEPTION_DEBUG_INFO(ctypes.Structure):
    _fields_ = [("ExceptionRecord", EXCEPTION_RECORD), ("dwFirstChance", wintypes.DWORD)]
class DEBUG_EVENT_U(ctypes.Union):
    _fields_ = [("Exception", EXCEPTION_DEBUG_INFO), ("pad", ctypes.c_byte * 160)]
class DEBUG_EVENT(ctypes.Structure):
    _fields_ = [
        ("dwDebugEventCode", wintypes.DWORD),
        ("dwProcessId", wintypes.DWORD),
        ("dwThreadId", wintypes.DWORD),
        ("u", DEBUG_EVENT_U),
    ]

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

def dump_wow64_stack(tid):
    ht = k32.OpenThread(0x1F03FF, False, tid)
    if not ht: return
    buf = ctypes.create_string_buffer(716)
    struct.pack_into("<I", buf, 0, 0x00010007) # WOW64_CONTEXT_FULL
    if k32.Wow64GetThreadContext(ht, buf):
        esp, ebp, eip = struct.unpack_from("<III", buf, 0xC4), struct.unpack_from("<III", buf, 0xB4), struct.unpack_from("<I", buf, 0xB8)
        ebp_v = struct.unpack_from("<I", buf, 0xB4)[0]
        eip_v = struct.unpack_from("<I", buf, 0xB8)[0]
        esp_v = struct.unpack_from("<I", buf, 0xC4)[0]
        print(f"    WOW64 EIP=0x{eip_v:08X} ESP=0x{esp_v:08X} EBP=0x{ebp_v:08X}")
        cur = ebp_v
        for depth in range(18):
            frame = ctypes.create_string_buffer(8)
            r = ctypes.c_size_t()
            if not k32.ReadProcessMemory(hp, ctypes.c_void_p(cur), frame, 8, ctypes.byref(r)) or r.value != 8:
                break
            nxt, ret = struct.unpack("<II", frame.raw)
            m = find_mod(ret)
            ms = f"{os.path.basename(m[1])}+0x{ret-m[0]:X}" if m else f"0x{ret:08X}"
            print(f"      #{depth}: {ms} (0x{ret:08X})")
            if nxt <= cur or nxt > cur + 0x20000: break
            cur = nxt
    k32.CloseHandle(ht)

ev = DEBUG_EVENT()
t0 = time.time()
clicked = False
ex_count = 0
while time.time() - t0 < 8.0:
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
                if ttl.value == "ImageMixer":
                    main_hwnd = hwnd
            return True
        u32.EnumWindows(fm, 0)
        ch = u32.GetDlgItem(main_hwnd, 2030) if main_hwnd else 0
        print(f"Clicking 2030 main={main_hwnd} ch={ch}")
        if ch:
            u32.PostMessageW(ch, 0x0201, 1, 0x00050005)
            u32.PostMessageW(ch, 0x0202, 0, 0x00050005)
    if k32.WaitForDebugEvent(ctypes.byref(ev), 100):
        cont = 0x00010002
        if ev.dwDebugEventCode == 1:
            er = ev.u.Exception.ExceptionRecord
            code = er.ExceptionCode
            eip = er.ExceptionAddress or 0
            fc = ev.u.Exception.dwFirstChance
            if code != 0x80000003 and code != 0x40010006 and code != 0x406D1388:
                ex_count += 1
                mod = find_mod(eip)
                mname = os.path.basename(mod[1]) if mod else "?"
                off = (eip - mod[0]) if mod else 0
                print(f"EXC #{ex_count} fc={fc} code=0x{code:08X} eip=0x{eip:08X} ({mname}+0x{off:X})")
                if ex_count <= 4 or fc == 0 or code in (0xC0000005, 0xC00000FD, 0xC000041D):
                    dump_wow64_stack(ev.dwThreadId)
                cont = 0x80010001
                if ex_count >= 25 or fc == 0:
                    if fc == 0: break
        elif ev.dwDebugEventCode == 5:
            print("EXIT_PROCESS")
            break
        k32.ContinueDebugEvent(ev.dwProcessId, ev.dwThreadId, cont)
p.kill()
