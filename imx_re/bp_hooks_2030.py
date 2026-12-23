import ctypes, subprocess, struct, os, time
from ctypes import wintypes

k32 = ctypes.windll.kernel32
u32 = ctypes.windll.user32

class EXCEPTION_RECORD(ctypes.Structure): pass
EXCEPTION_RECORD._fields_ = [
    ("ExceptionCode", wintypes.DWORD), ("ExceptionFlags", wintypes.DWORD),
    ("ExceptionRecord", ctypes.POINTER(EXCEPTION_RECORD)), ("ExceptionAddress", wintypes.LPVOID),
    ("NumberParameters", wintypes.DWORD), ("ExceptionInformation", ctypes.c_size_t * 15),
]
class EXCEPTION_DEBUG_INFO(ctypes.Structure):
    _fields_ = [("ExceptionRecord", EXCEPTION_RECORD), ("dwFirstChance", wintypes.DWORD)]
class LOAD_DLL_DEBUG_INFO(ctypes.Structure):
    _fields_ = [("hFile", wintypes.HANDLE), ("lpBaseOfDll", wintypes.LPVOID), ("dwDebugInfoFileOffset", wintypes.DWORD), ("nDebugInfoSize", wintypes.DWORD), ("lpImageName", wintypes.LPVOID), ("fUnicode", wintypes.WORD)]
class UNLOAD_DLL_DEBUG_INFO(ctypes.Structure):
    _fields_ = [("lpBaseOfDll", wintypes.LPVOID)]
class DEBUG_EVENT_U(ctypes.Union):
    _fields_ = [("Exception", EXCEPTION_DEBUG_INFO), ("LoadDll", LOAD_DLL_DEBUG_INFO), ("UnloadDll", UNLOAD_DLL_DEBUG_INFO), ("pad", ctypes.c_byte * 160)]
class DEBUG_EVENT(ctypes.Structure):
    _fields_ = [("dwDebugEventCode", wintypes.DWORD), ("dwProcessId", wintypes.DWORD), ("dwThreadId", wintypes.DWORD), ("u", DEBUG_EVENT_U)]

def parse_exports(path):
    raw = open(path, "rb").read()
    e_lfanew = struct.unpack_from("<I", raw, 0x3C)[0]
    nsec = struct.unpack_from("<H", raw, e_lfanew + 6)[0]
    opt_sz = struct.unpack_from("<H", raw, e_lfanew + 20)[0]
    exp_rva, _ = struct.unpack_from("<II", raw, e_lfanew + 24 + 96)
    sec_off = e_lfanew + 24 + opt_sz
    secs = []
    for i in range(nsec):
        _, vsz, va, rsz, rptr = struct.unpack_from("<8sIIII", raw, sec_off + i*40)
        secs.append((va, max(vsz, rsz), rptr))
    def r2o(rva):
        for va, sz, rptr in secs:
            if va <= rva < va + sz: return rva - va + rptr
        return 0
    num_names = struct.unpack_from("<I", raw, r2o(exp_rva) + 24)[0]
    addr_funcs = r2o(struct.unpack_from("<I", raw, r2o(exp_rva) + 28)[0])
    addr_names = r2o(struct.unpack_from("<I", raw, r2o(exp_rva) + 32)[0])
    addr_ords  = r2o(struct.unpack_from("<I", raw, r2o(exp_rva) + 36)[0])
    res = {}
    for i in range(num_names):
        nrva = struct.unpack_from("<I", raw, addr_names + i*4)[0]
        no = r2o(nrva)
        end = raw.find(b"\x00", no)
        nm = raw[no:end].decode()
        ord_i = struct.unpack_from("<H", raw, addr_ords + i*2)[0]
        frva = struct.unpack_from("<I", raw, addr_funcs + ord_i*4)[0]
        res[nm] = frva
    return res

u32_exps = parse_exports(r"C:\Windows\SysWOW64\user32.dll")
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
k32.GetFinalPathNameByHandleW.argtypes = [wintypes.HANDLE, wintypes.LPWSTR, wintypes.DWORD, wintypes.DWORD]

bps = {}
pending_ss = {}
dlls = {}
ev = DEBUG_EVENT()
t0 = time.time()
clicked = False

def set_bp(addr, name):
    b = ctypes.create_string_buffer(1)
    k32.ReadProcessMemory(hp, ctypes.c_void_p(addr), b, 1, None)
    old = ctypes.c_ulong()
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 1, 0x40, ctypes.byref(old))
    k32.WriteProcessMemory(hp, ctypes.c_void_p(addr), b"\xCC", 1, None)
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 1, old.value, ctypes.byref(old))
    bps[addr] = (name, b.raw)

def mod_name(addr):
    best = None
    for b, nm in dlls.items():
        if b <= addr < b + 0x200000 and (best is None or b > best[0]):
            best = (b, nm)
    return f"{best[1]}+0x{addr-best[0]:X}" if best else f"0x{addr:08X}"

while time.time() - t0 < 8.0:
    if not clicked and time.time() - t0 > 3.0:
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
        print(">>> CLICK 2030")
        u32.PostMessageW(ch, 0x0201, 1, 0x00050005)
        u32.PostMessageW(ch, 0x0202, 0, 0x00050005)
    if k32.WaitForDebugEvent(ctypes.byref(ev), 100):
        cont = 0x00010002
        if ev.dwDebugEventCode == 6:
            base = ev.u.LoadDll.lpBaseOfDll or 0
            hf = ev.u.LoadDll.hFile
            buf = ctypes.create_unicode_buffer(300)
            if hf:
                k32.GetFinalPathNameByHandleW(hf, buf, 300, 0)
                k32.CloseHandle(hf)
            nm = os.path.basename(buf.value)
            dlls[base] = nm
            if "syswow64\\user32.dll" in buf.value.lower() and not bps:
                for fn in ["SetWindowsHookExA", "UnhookWindowsHookEx", "SetClassLongA", "SetWindowLongA"]:
                    if fn in u32_exps:
                        set_bp(base + u32_exps[fn], fn)
        elif ev.dwDebugEventCode == 7:
            base = ev.u.UnloadDll.lpBaseOfDll or 0
            if base in dlls:
                if ".pii" in dlls[base].lower(): print(f"UNLOAD 0x{base:08X} {dlls[base]}")
                del dlls[base]
        elif ev.dwDebugEventCode == 1:
            er = ev.u.Exception.ExceptionRecord
            code = er.ExceptionCode
            eip = er.ExceptionAddress or 0
            if code in (0x80000003, 0x4000001F) and eip in bps:
                name, orig = bps[eip]
                ht = k32.OpenThread(0x1F03FF, False, ev.dwThreadId)
                ctx = ctypes.create_string_buffer(716)
                struct.pack_into("<I", ctx, 0, 0x00010007)
                k32.Wow64GetThreadContext(ht, ctx)
                esp_v = struct.unpack_from("<I", ctx, 0xC4)[0]
                st = ctypes.create_string_buffer(24)
                k32.ReadProcessMemory(hp, ctypes.c_void_p(esp_v), st, 24, None)
                ret, a1, a2, a3, a4, a5 = struct.unpack("<6I", st.raw)
                if name == "SetWindowsHookExA":
                    if a1 == 5:
                        pass # print noisy CBT
                    print(f"SetWindowsHookExA(id={a1}, fn={mod_name(a2)}) from {mod_name(ret)}")
                elif name == "UnhookWindowsHookEx":
                    print(f"UnhookWindowsHookEx(0x{a1:X}) from {mod_name(ret)}")
                elif name == "SetClassLongA":
                    print(f"SetClassLongA(0x{a1:X}, idx={a2}, val={mod_name(a3)}) from {mod_name(ret)}")
                elif name == "SetWindowLongA" and a2 == 0xFFFFFFFC:
                    cls = ctypes.create_unicode_buffer(64)
                    u32.GetClassNameW(a1, cls, 64)
                    if "tooltips" in cls.value.lower() or "DVDControl" in mod_name(a3) or "DVDControl" in mod_name(ret):
                        print(f"SetWindowLongA(0x{a1:X} '{cls.value}', GWL_WNDPROC, {mod_name(a3)}) from {mod_name(ret)}")
                old = ctypes.c_ulong()
                k32.VirtualProtectEx(hp, ctypes.c_void_p(eip), 1, 0x40, ctypes.byref(old))
                k32.WriteProcessMemory(hp, ctypes.c_void_p(eip), orig, 1, None)
                k32.VirtualProtectEx(hp, ctypes.c_void_p(eip), 1, old.value, ctypes.byref(old))
                struct.pack_into("<I", ctx, 0xB8, eip)
                efl = struct.unpack_from("<I", ctx, 0xC0)[0]
                struct.pack_into("<I", ctx, 0xC0, efl | 0x100)
                k32.Wow64SetThreadContext(ht, ctx)
                k32.CloseHandle(ht)
                pending_ss[ev.dwThreadId] = eip
            elif code in (0x80000004, 0x4000001E) and ev.dwThreadId in pending_ss:
                bpa = pending_ss.pop(ev.dwThreadId)
                old = ctypes.c_ulong()
                k32.VirtualProtectEx(hp, ctypes.c_void_p(bpa), 1, 0x40, ctypes.byref(old))
                k32.WriteProcessMemory(hp, ctypes.c_void_p(bpa), b"\xCC", 1, None)
                k32.VirtualProtectEx(hp, ctypes.c_void_p(bpa), 1, old.value, ctypes.byref(old))
            elif code == 0xC0000005:
                print(f"AV at 0x{eip:08X}")
                cont = 0x80010001
                if ev.u.Exception.dwFirstChance == 0: break
            elif code not in (0x80000003, 0x80000004, 0x40010006, 0x406D1388, 0x4000001F, 0x4000001E):
                print(f"EXC 0x{code:08X} eip=0x{eip:08X}")
                cont = 0x80010001
                if ev.u.Exception.dwFirstChance == 0: break
        elif ev.dwDebugEventCode == 5: break
        k32.ContinueDebugEvent(ev.dwProcessId, ev.dwThreadId, cont)
p.kill()
