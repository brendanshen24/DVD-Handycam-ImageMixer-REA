import ctypes, time, subprocess, os
from ctypes import wintypes

kernel32 = ctypes.windll.kernel32
TH32CS_SNAPMODULE = 0x8
TH32CS_SNAPMODULE32 = 0x10
TH32CS_SNAPTHREAD = 0x4
THREAD_SUSPEND_RESUME = 0x2
THREAD_GET_CONTEXT = 0x8
THREAD_QUERY_INFORMATION = 0x40
WOW64_CONTEXT_i386 = 0x00010000
WOW64_CONTEXT_FULL = WOW64_CONTEXT_i386 | 0x7

class MODULEENTRY32(ctypes.Structure):
    _fields_ = [
        ("dwSize", wintypes.DWORD), ("th32ModuleID", wintypes.DWORD),
        ("th32ProcessID", wintypes.DWORD), ("GlblcntUsage", wintypes.DWORD),
        ("ProccntUsage", wintypes.DWORD), ("modBaseAddr", ctypes.c_void_p),
        ("modBaseSize", wintypes.DWORD), ("hModule", wintypes.HMODULE),
        ("szModule", ctypes.c_wchar * 256), ("szExePath", ctypes.c_wchar * 260),
    ]

class THREADENTRY32(ctypes.Structure):
    _fields_ = [
        ("dwSize", wintypes.DWORD), ("cntUsage", wintypes.DWORD),
        ("th32ThreadID", wintypes.DWORD), ("th32OwnerProcessID", wintypes.DWORD),
        ("tpBasePri", wintypes.LONG), ("tpDeltaPri", wintypes.LONG),
        ("dwFlags", wintypes.DWORD),
    ]

class FLOATING_SAVE_AREA(ctypes.Structure):
    _fields_ = [
        ("ControlWord", wintypes.DWORD), ("StatusWord", wintypes.DWORD),
        ("TagWord", wintypes.DWORD), ("ErrorOffset", wintypes.DWORD),
        ("ErrorSelector", wintypes.DWORD), ("DataOffset", wintypes.DWORD),
        ("DataSelector", wintypes.DWORD), ("RegisterArea", ctypes.c_ubyte * 80),
        ("Cr0NpxState", wintypes.DWORD),
    ]

class WOW64_CONTEXT(ctypes.Structure):
    _fields_ = [
        ("ContextFlags", wintypes.DWORD),
        ("Dr0", wintypes.DWORD), ("Dr1", wintypes.DWORD), ("Dr2", wintypes.DWORD),
        ("Dr3", wintypes.DWORD), ("Dr6", wintypes.DWORD), ("Dr7", wintypes.DWORD),
        ("FloatSave", FLOATING_SAVE_AREA),
        ("SegGs", wintypes.DWORD), ("SegFs", wintypes.DWORD),
        ("SegEs", wintypes.DWORD), ("SegDs", wintypes.DWORD),
        ("Edi", wintypes.DWORD), ("Esi", wintypes.DWORD), ("Ebx", wintypes.DWORD),
        ("Edx", wintypes.DWORD), ("Ecx", wintypes.DWORD), ("Eax", wintypes.DWORD),
        ("Ebp", wintypes.DWORD), ("Eip", wintypes.DWORD), ("SegCs", wintypes.DWORD),
        ("EFlags", wintypes.DWORD), ("Esp", wintypes.DWORD), ("SegSs", wintypes.DWORD),
        ("ExtendedRegisters", ctypes.c_ubyte * 512),
    ]

def inspect_proc(exe, wait_s=6):
    base = r"C:\Program Files (x86)\PIXELA\ImageMixer"
    path = os.path.join(base, exe)
    print(f"\n=== {exe} ===")
    proc = subprocess.Popen([path], cwd=base)
    time.sleep(wait_s)
    rc = proc.poll()
    if rc is not None:
        print(f"EXITED rc={rc}")
        return
    # Modules
    mods = []
    snap = kernel32.CreateToolhelp32Snapshot(TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32, proc.pid)
    me = MODULEENTRY32()
    me.dwSize = ctypes.sizeof(MODULEENTRY32)
    if snap != -1 and kernel32.Module32FirstW(snap, ctypes.byref(me)):
        while True:
            b = me.modBaseAddr or 0
            mods.append((b, b + me.modBaseSize, me.szModule, me.szExePath))
            if not kernel32.Module32NextW(snap, ctypes.byref(me)):
                break
        kernel32.CloseHandle(snap)
    print("Modules:", ", ".join(m[2] for m in mods))
    # Threads & EIP
    hProc = kernel32.OpenProcess(0x0010 | 0x0400, False, proc.pid) # PROCESS_VM_READ | PROCESS_QUERY_INFORMATION
    tsnap = kernel32.CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0)
    te = THREADENTRY32()
    te.dwSize = ctypes.sizeof(THREADENTRY32)
    if tsnap != -1 and kernel32.Thread32First(tsnap, ctypes.byref(te)):
        while True:
            if te.th32OwnerProcessID == proc.pid:
                ht = kernel32.OpenThread(THREAD_SUSPEND_RESUME | THREAD_GET_CONTEXT | THREAD_QUERY_INFORMATION, False, te.th32ThreadID)
                if ht:
                    kernel32.SuspendThread(ht)
                    ctx = WOW64_CONTEXT()
                    ctx.ContextFlags = WOW64_CONTEXT_FULL
                    ok = kernel32.Wow64GetThreadContext(ht, ctypes.byref(ctx))
                    if ok:
                        def find_mod(addr):
                            for b, e, n, _ in mods:
                                if b <= addr < e:
                                    return f"{n}+0x{addr-b:x}"
                            return f"0x{addr:08x}"
                        frames = [find_mod(ctx.Eip)]
                        ebp = ctx.Ebp
                        for _ in range(10):
                            if not ebp or ebp > 0x7fffffff: break
                            buf = (wintypes.DWORD * 2)()
                            read = ctypes.c_size_t()
                            if not kernel32.ReadProcessMemory(hProc, ctypes.c_void_p(ebp), buf, 8, ctypes.byref(read)):
                                break
                            frames.append(find_mod(buf[1]))
                            if buf[0] <= ebp: break
                            ebp = buf[0]
                        # also scan stack for return addresses in exe/pixela dlls
                        stk = []
                        sbuf = (wintypes.DWORD * 64)()
                        read = ctypes.c_size_t()
                        if kernel32.ReadProcessMemory(hProc, ctypes.c_void_p(ctx.Esp), sbuf, 256, ctypes.byref(read)):
                            for v in sbuf:
                                for b, e, n, _ in mods:
                                    if b <= v < e and ('system32' not in _.lower() and 'syswow64' not in _.lower()):
                                        stk.append(f"{n}+0x{v-b:x}")
                        print(f"  TID {te.th32ThreadID}: EBP_chain={frames} | app_stk={stk[:8]}")
                    kernel32.ResumeThread(ht)
                    kernel32.CloseHandle(ht)
            if not kernel32.Thread32Next(tsnap, ctypes.byref(te)):
                break
        kernel32.CloseHandle(tsnap)
    if hProc: kernel32.CloseHandle(hProc)
    proc.kill()
    proc.wait()

for e in ["ImageMix.exe", "ImxLay.exe", "Imxinput.exe"]:
    inspect_proc(e, 5)
