import ctypes, subprocess, struct, os, time
from ctypes import wintypes

k32 = ctypes.windll.kernel32
u32 = ctypes.windll.user32
psapi = ctypes.windll.psapi
k32.GetMappedFileNameW = psapi.GetMappedFileNameW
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
dll_hist = {}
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
        if ev.dwDebugEventCode == 6:  # LOAD_DLL_DEBUG_EVENT
            base = ev.u.LoadDll.lpBaseOfDll or 0
            hf = ev.u.LoadDll.hFile
            buf = ctypes.create_unicode_buffer(300)
            if hf:
                k32.GetFinalPathNameByHandleW(hf, buf, 300, 0)
                k32.CloseHandle(hf)
            dll_hist[base] = (buf.value, "LOADED")
            if "PIXELA" in buf.value.upper() or "SONY" in buf.value.upper() or "COMCTL" in buf.value.upper():
                print(f"LOAD 0x{base:08X} {os.path.basename(buf.value)}")
        elif ev.dwDebugEventCode == 7:  # UNLOAD_DLL_DEBUG_EVENT
            base = ev.u.UnloadDll.lpBaseOfDll or 0
            info = dll_hist.get(base, ("?",))
            print(f"UNLOAD 0x{base:08X} {os.path.basename(info[0])}")
        elif ev.dwDebugEventCode == 1:
            er = ev.u.Exception.ExceptionRecord
            if er.ExceptionCode == 0xC0000005:
                eip = er.ExceptionAddress or 0
                print(f"CRASH EIP=0x{eip:08X}")
                for b, (nm, st) in sorted(dll_hist.items()):
                    if abs(b - eip) < 0x200000:
                        print(f"  Nearby DLL: base=0x{b:08X} diff=+0x{eip-b:X} name={os.path.basename(nm)}")
                cont = 0x80010001
                if ev.u.Exception.dwFirstChance == 0: break
            elif er.ExceptionCode not in (0x80000003, 0x40010006, 0x406D1388, 0x4000001F):
                print(f"EXC 0x{er.ExceptionCode:08X}")
                cont = 0x80010001
                if ev.u.Exception.dwFirstChance == 0: break
        elif ev.dwDebugEventCode == 5: break
        k32.ContinueDebugEvent(ev.dwProcessId, ev.dwThreadId, cont)
p.kill()
