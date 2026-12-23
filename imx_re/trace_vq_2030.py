import ctypes, subprocess, struct, os, time
from ctypes import wintypes

k32 = ctypes.windll.kernel32
u32 = ctypes.windll.user32

class MEMORY_BASIC_INFORMATION32(ctypes.Structure):
    _fields_ = [
        ("BaseAddress", wintypes.DWORD), ("AllocationBase", wintypes.DWORD),
        ("AllocationProtect", wintypes.DWORD), ("RegionSize", wintypes.DWORD),
        ("State", wintypes.DWORD), ("Protect", wintypes.DWORD), ("Type", wintypes.DWORD),
    ]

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

log = []
dlls = {}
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
        if ev.dwDebugEventCode == 6:
            base = ev.u.LoadDll.lpBaseOfDll or 0
            hf = ev.u.LoadDll.hFile
            buf = ctypes.create_unicode_buffer(300)
            if hf:
                k32.GetFinalPathNameByHandleW(hf, buf, 300, 0)
                k32.CloseHandle(hf)
            dlls[base] = os.path.basename(buf.value)
            log.append(f"+ 0x{base:08X} {dlls[base]}")
        elif ev.dwDebugEventCode == 7:
            base = ev.u.UnloadDll.lpBaseOfDll or 0
            log.append(f"- 0x{base:08X} {dlls.get(base,'?')}")
        elif ev.dwDebugEventCode == 1:
            er = ev.u.Exception.ExceptionRecord
            if er.ExceptionCode == 0xC0000005:
                eip = er.ExceptionAddress or 0
                mbi = MEMORY_BASIC_INFORMATION32()
                r = k32.VirtualQueryEx(hp, ctypes.c_void_p(eip), ctypes.byref(mbi), ctypes.sizeof(mbi))
                print(f"AV EIP=0x{eip:08X} VQ_res={r} Base=0x{mbi.BaseAddress:08X} Alloc=0x{mbi.AllocationBase:08X} State=0x{mbi.State:X} Prot=0x{mbi.Protect:X} Type=0x{mbi.Type:X}")
                print("Matching loads/unloads in log at AllocBase:")
                for item in log:
                    if f"0x{eip & 0xFFFF0000:08X}" in item or f"0x{(eip & 0xFFFF0000)-0x40000:08X}" in item or f"0x{mbi.AllocationBase:08X}" in item or "0x02" in item or "0x03" in item or "comctl" in item.lower():
                        if item.endswith(".dll") or item.endswith(".pii"):
                            if (eip - int(item.split()[1], 16)) in range(-0x10000, 0x100000):
                                print(" ", item)
                ht = k32.OpenThread(0x1F03FF, False, ev.dwThreadId)
                buf = ctypes.create_string_buffer(716)
                struct.pack_into("<I", buf, 0, 0x00010007)
                if k32.Wow64GetThreadContext(ht, buf):
                    esp_v = struct.unpack_from("<I", buf, 0xC4)[0]
                    st = ctypes.create_string_buffer(32)
                    k32.ReadProcessMemory(hp, ctypes.c_void_p(esp_v), st, 32, None)
                    hwnd = struct.unpack("<8I", st.raw)[1]
                    cls = ctypes.create_unicode_buffer(128)
                    u32.GetClassNameW(hwnd, cls, 128)
                    print(f"  Target hwnd=0x{hwnd:X} class={cls.value!r}")
                k32.CloseHandle(ht)
                cont = 0x80010001
                if ev.u.Exception.dwFirstChance == 0: break
            elif er.ExceptionCode not in (0x80000003, 0x40010006, 0x406D1388, 0x4000001F):
                cont = 0x80010001
                if ev.u.Exception.dwFirstChance == 0: break
        elif ev.dwDebugEventCode == 5: break
        k32.ContinueDebugEvent(ev.dwProcessId, ev.dwThreadId, cont)
p.kill()
