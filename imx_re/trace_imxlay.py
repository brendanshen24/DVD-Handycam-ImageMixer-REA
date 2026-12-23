# Trace ImxLay.exe FileNotFound (err=2) and check lines in ImxLay_exe_ann.asm for SYS / RegQueryValueExA(80000004)
import os, re, subprocess, ctypes, struct, time
from ctypes import wintypes

with open(r"D:\imx_re\disasm\ImxLay_exe_ann.asm", "r", encoding="utf-8", errors="replace") as f:
    lines = f.readlines()
print("=== ImxLay_exe_ann.asm Perflib / 5000h / Error # ===")
for i, l in enumerate(lines):
    if "5000h" in l or "80000004h" in l or "SYS" in l:
        if any(x in l for x in ["5000h", "80000004h", "SYS0", "Error #"]):
            print(f"L{i+1}: {l.rstrip()}")

# Quick hook check on ImxLay CreateFileA / FindFirstFileA / GetFileAttributesA / RegQueryValueExA errors via debugger BP
k32 = ctypes.windll.kernel32
def parse_exps(path):
    raw = open(path, "rb").read()
    e_lfanew = struct.unpack_from("<I", raw, 0x3C)[0]
    nsec = struct.unpack_from("<H", raw, e_lfanew + 6)[0]
    opt_sz = struct.unpack_from("<H", raw, e_lfanew + 20)[0]
    exp_rva, _ = struct.unpack_from("<II", raw, e_lfanew + 24 + 96)
    secs = []
    for i in range(nsec):
        _, vsz, va, rsz, rptr = struct.unpack_from("<8sIIII", raw, e_lfanew + 24 + opt_sz + i*40)
        secs.append((va, max(vsz, rsz), rptr))
    def r2o(rva):
        for va, sz, rptr in secs:
            if va <= rva < va + sz: return rva - va + rptr
        return 0
    num = struct.unpack_from("<I", raw, r2o(exp_rva) + 24)[0]
    af = r2o(struct.unpack_from("<I", raw, r2o(exp_rva) + 28)[0])
    an = r2o(struct.unpack_from("<I", raw, r2o(exp_rva) + 32)[0])
    ao = r2o(struct.unpack_from("<I", raw, r2o(exp_rva) + 36)[0])
    return {raw[r2o(struct.unpack_from("<I", raw, an+i*4)[0]):raw.find(b"\x00", r2o(struct.unpack_from("<I", raw, an+i*4)[0]))].decode():
            struct.unpack_from("<I", raw, af + struct.unpack_from("<H", raw, ao+i*2)[0]*4)[0] for i in range(num)}

k32_exps = parse_exps(r"C:\Windows\SysWOW64\kernel32.dll")
adv_exps = parse_exps(r"C:\Windows\SysWOW64\advapi32.dll")

class EXCEPTION_RECORD(ctypes.Structure): pass
EXCEPTION_RECORD._fields_ = [("ExceptionCode", wintypes.DWORD), ("ExceptionFlags", wintypes.DWORD), ("ExceptionRecord", ctypes.POINTER(EXCEPTION_RECORD)), ("ExceptionAddress", wintypes.LPVOID), ("NumberParameters", wintypes.DWORD), ("ExceptionInformation", ctypes.c_size_t * 15)]
class EXCEPTION_DEBUG_INFO(ctypes.Structure): _fields_ = [("ExceptionRecord", EXCEPTION_RECORD), ("dwFirstChance", wintypes.DWORD)]
class LOAD_DLL_DEBUG_INFO(ctypes.Structure): _fields_ = [("hFile", wintypes.HANDLE), ("lpBaseOfDll", wintypes.LPVOID), ("dwDebugInfoFileOffset", wintypes.DWORD), ("nDebugInfoSize", wintypes.DWORD), ("lpImageName", wintypes.LPVOID), ("fUnicode", wintypes.WORD)]
class DEBUG_EVENT_U(ctypes.Union): _fields_ = [("Exception", EXCEPTION_DEBUG_INFO), ("LoadDll", LOAD_DLL_DEBUG_INFO), ("pad", ctypes.c_byte * 160)]
class DEBUG_EVENT(ctypes.Structure): _fields_ = [("dwDebugEventCode", wintypes.DWORD), ("dwProcessId", wintypes.DWORD), ("dwThreadId", wintypes.DWORD), ("u", DEBUG_EVENT_U)]

ROOT = r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11"
p = subprocess.Popen([os.path.join(ROOT, r"app\ImxLay.exe")], cwd=os.path.join(ROOT, "app"), creationflags=0x4)
hp = k32.OpenProcess(0x1F0FFF, False, p.pid)
k32.DebugActiveProcess(p.pid)
k32.DebugSetProcessKillOnExit(True)
ctypes.windll.ntdll.NtResumeProcess(hp)
k32.GetFinalPathNameByHandleW.argtypes = [wintypes.HANDLE, wintypes.LPWSTR, wintypes.DWORD, wintypes.DWORD]

bps = {}
ss = {}
ev = DEBUG_EVENT()
def set_bp(addr, nm):
    b = ctypes.create_string_buffer(1)
    k32.ReadProcessMemory(hp, ctypes.c_void_p(addr), b, 1, None)
    old = ctypes.c_ulong()
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 1, 0x40, ctypes.byref(old))
    k32.WriteProcessMemory(hp, ctypes.c_void_p(addr), b"\xCC", 1, None)
    k32.VirtualProtectEx(hp, ctypes.c_void_p(addr), 1, old.value, ctypes.byref(old))
    bps[addr] = (nm, b.raw)

t0 = time.time()
seen_files = set()
while time.time() - t0 < 12.0:
    if k32.WaitForDebugEvent(ctypes.byref(ev), 100):
        cont = 0x00010002
        if ev.dwDebugEventCode == 6:
            base = ev.u.LoadDll.lpBaseOfDll or 0
            hf = ev.u.LoadDll.hFile
            buf = ctypes.create_unicode_buffer(300)
            if hf: k32.GetFinalPathNameByHandleW(hf, buf, 300, 0); k32.CloseHandle(hf)
            lp = buf.value.lower()
            if "syswow64\\kernel32.dll" in lp:
                for fn in ["CreateFileA", "FindFirstFileA", "GetFileAttributesA"]:
                    set_bp(base + k32_exps[fn], fn)
            elif "syswow64\\advapi32.dll" in lp:
                set_bp(base + adv_exps["RegOpenKeyExA"], "RegOpenKeyExA")
        elif ev.dwDebugEventCode == 1:
            er = ev.u.Exception.ExceptionRecord
            code = er.ExceptionCode
            eip = er.ExceptionAddress or 0
            if code in (0x80000003, 0x4000001F) and eip in bps:
                nm, orig = bps[eip]
                ht = k32.OpenThread(0x1F03FF, False, ev.dwThreadId)
                ctx = ctypes.create_string_buffer(716); struct.pack_into("<I", ctx, 0, 0x00010007)
                k32.Wow64GetThreadContext(ht, ctx)
                esp_v = struct.unpack_from("<I", ctx, 0xC4)[0]
                st = ctypes.create_string_buffer(16); k32.ReadProcessMemory(hp, ctypes.c_void_p(esp_v), st, 16, None)
                ret, a1, a2, a3 = struct.unpack("<4I", st.raw)
                if nm == "RegOpenKeyExA":
                    sb = ctypes.create_string_buffer(160); k32.ReadProcessMemory(hp, ctypes.c_void_p(a2), sb, 160, None)
                    val = sb.value.decode(errors="ignore")
                    if "PIXELA" in val.upper() or "IMXLAY" in val.upper() or a1 == 0x80000004:
                        print(f"[{time.time()-t0:.2f}s] RegOpen(0x{a1:08X}, {val!r}) from 0x{ret:08X}")
                else:
                    sb = ctypes.create_string_buffer(200); k32.ReadProcessMemory(hp, ctypes.c_void_p(a1), sb, 200, None)
                    val = sb.value.decode(errors="ignore")
                    if val and ("c:\\" in val.lower() or "imx" in val.lower() or "pixela" in val.lower() or "data" in val.lower() or "ppg" in val.lower() or "." in val):
                        if not os.path.exists(val) and (nm, val) not in seen_files:
                            seen_files.add((nm, val))
                            print(f"[{time.time()-t0:.2f}s] MISSING {nm}({val!r}) from 0x{ret:08X}")
                old = ctypes.c_ulong()
                k32.VirtualProtectEx(hp, ctypes.c_void_p(eip), 1, 0x40, ctypes.byref(old))
                k32.WriteProcessMemory(hp, ctypes.c_void_p(eip), orig, 1, None)
                k32.VirtualProtectEx(hp, ctypes.c_void_p(eip), 1, old.value, ctypes.byref(old))
                struct.pack_into("<I", ctx, 0xB8, eip)
                efl = struct.unpack_from("<I", ctx, 0xC0)[0]; struct.pack_into("<I", ctx, 0xC0, efl | 0x100)
                k32.Wow64SetThreadContext(ht, ctx); k32.CloseHandle(ht)
                ss[ev.dwThreadId] = eip
            elif code in (0x80000004, 0x4000001E) and ev.dwThreadId in ss:
                bpa = ss.pop(ev.dwThreadId)
                old = ctypes.c_ulong()
                k32.VirtualProtectEx(hp, ctypes.c_void_p(bpa), 1, 0x40, ctypes.byref(old))
                k32.WriteProcessMemory(hp, ctypes.c_void_p(bpa), b"\xCC", 1, None)
                k32.VirtualProtectEx(hp, ctypes.c_void_p(bpa), 1, old.value, ctypes.byref(old))
        k32.ContinueDebugEvent(ev.dwProcessId, ev.dwThreadId, cont)
p.kill()
