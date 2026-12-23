import ctypes, ctypes.wintypes as wt, os, struct, subprocess, time, winreg

def walk_reg(root, path, flag=0):
    out = {}
    try:
        k = winreg.OpenKey(root, path, 0, winreg.KEY_READ | flag)
    except OSError:
        return out
    vals = {}
    i = 0
    while True:
        try:
            n, v, t = winreg.EnumValue(k, i); vals[n] = (t, v); i += 1
        except OSError: break
    out[""] = vals
    i = 0
    while True:
        try:
            sn = winreg.EnumKey(k, i); i += 1
            for k2, v2 in walk_reg(root, path + "\\" + sn, flag).items():
                out[sn + ("\\" + k2 if k2 else "")] = v2
        except OSError: break
    winreg.CloseKey(k)
    return out

hklm_px = walk_reg(winreg.HKEY_LOCAL_MACHINE, r"SOFTWARE\PIXELA", winreg.KEY_WOW64_32KEY)
hkcu_px = walk_reg(winreg.HKEY_CURRENT_USER, r"Software\PIXELA")
hkcu_w11 = walk_reg(winreg.HKEY_CURRENT_USER, r"Software\PIXELA_Win11")
print("HKLM\\PIXELA subkeys:", list(hklm_px.keys()))
print("HKCU\\PIXELA subkeys:", list(hkcu_px.keys()))
for sk, vs in hklm_px.items():
    wvs = hkcu_w11.get(sk, {})
    miss = [k for k in vs if k not in wvs]
    if miss: print(f"  MISSING from PIXELA_Win11[{sk}]: {miss}")
for sk, vs in hkcu_px.items():
    print(f"  HKCU\\PIXELA[{sk}]: {vs}")

ROOT = r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11"
def pe_exps(p):
    d = open(p,'rb').read()
    e = struct.unpack_from('<I', d, 0x3C)[0]
    exp_rva = struct.unpack_from('<I', d, e + 0x78)[0]
    n_sec = struct.unpack_from('<H', d, e + 6)[0]
    sec0 = e + 24 + struct.unpack_from('<H', d, e + 20)[0]
    def rva2off(r):
        for i in range(n_sec):
            vs, va, rs, ro = struct.unpack_from('<4I', d, sec0 + i*40 + 8)
            if va <= r < va + max(vs, rs): return r - va + ro
        return r
    eo = rva2off(exp_rva)
    nn, nf, na, no = struct.unpack_from('<IIII', d, eo + 0x18)
    fo, ao, oo = rva2off(nf), rva2off(na), rva2off(no)
    out = {}
    for i in range(nn):
        nm_off = rva2off(struct.unpack_from('<I', d, ao + i*4)[0])
        nm = d[nm_off:d.find(b'\x00', nm_off)].decode(errors='ignore')
        ord_ = struct.unpack_from('<H', d, oo + i*2)[0]
        out[nm] = struct.unpack_from('<I', d, fo + ord_*4)[0]
    return out

k32e = pe_exps(r'C:\Windows\SysWOW64\kernel32.dll')
adve = pe_exps(r'C:\Windows\SysWOW64\advapi32.dll')
u32e = pe_exps(r'C:\Windows\SysWOW64\user32.dll')

k32 = ctypes.windll.kernel32
k32.Wow64GetThreadContext.argtypes = [wt.HANDLE, wt.LPVOID]
k32.Wow64SetThreadContext.argtypes = [wt.HANDLE, wt.LPVOID]
k32.ReadProcessMemory.argtypes = [wt.HANDLE, wt.LPCVOID, wt.LPVOID, ctypes.c_size_t, ctypes.POINTER(ctypes.c_size_t)]
k32.WriteProcessMemory.argtypes = [wt.HANDLE, wt.LPVOID, wt.LPCVOID, ctypes.c_size_t, ctypes.POINTER(ctypes.c_size_t)]
k32.VirtualProtectEx.argtypes = [wt.HANDLE, wt.LPVOID, ctypes.c_size_t, wt.DWORD, ctypes.POINTER(wt.DWORD)]
k32.GetFinalPathNameByHandleW.argtypes = [wt.HANDLE, wt.LPWSTR, wt.DWORD, wt.DWORD]

class EX_REC(ctypes.Structure):
    _fields_ = [('ExceptionCode', wt.DWORD), ('ExceptionFlags', wt.DWORD), ('ExceptionRecord', wt.LPVOID), ('ExceptionAddress', wt.LPVOID), ('NumberParameters', wt.DWORD), ('ExceptionInformation', wt.LPVOID*15)]
class EX_DBG(ctypes.Structure):
    _fields_ = [('ExceptionRecord', EX_REC), ('dwFirstChance', wt.DWORD)]
class LOAD_DLL(ctypes.Structure):
    _fields_ = [('hFile', wt.HANDLE), ('lpBaseOfDll', wt.LPVOID), ('dwDebugInfoFileOffset', wt.DWORD), ('nDebugInfoSize', wt.DWORD), ('lpImageName', wt.LPVOID), ('fUnicode', wt.WORD)]
class DBG_U(ctypes.Union):
    _fields_ = [('Exception', EX_DBG), ('LoadDll', LOAD_DLL), ('pad', ctypes.c_byte*160)]
class DBG_EV(ctypes.Structure):
    _fields_ = [('dwDebugEventCode', wt.DWORD), ('dwProcessId', wt.DWORD), ('dwThreadId', wt.DWORD), ('u', DBG_U)]

p = subprocess.Popen([os.path.join(ROOT, r'app\ImxLay.exe')], cwd=os.path.join(ROOT, 'app'), creationflags=0x4)
hp = k32.OpenProcess(0x1F0FFF, False, p.pid)
k32.DebugActiveProcess(p.pid)
k32.DebugSetProcessKillOnExit(True)
ctypes.windll.ntdll.NtResumeProcess(hp)

bps, ss, ret_bps = {}, {}, {}
def set_bp(addr, tag):
    b = ctypes.create_string_buffer(1)
    k32.ReadProcessMemory(hp, wt.LPCVOID(addr), b, 1, None)
    old = wt.DWORD()
    k32.VirtualProtectEx(hp, wt.LPCVOID(addr), 1, 0x40, ctypes.byref(old))
    k32.WriteProcessMemory(hp, wt.LPCVOID(addr), b'\xCC', 1, None)
    k32.VirtualProtectEx(hp, wt.LPCVOID(addr), 1, old.value, ctypes.byref(old))
    bps[addr] = (tag, b.raw)

ev = DBG_EV()
t0 = time.time()
dumped = False
while time.time() - t0 < 15.0:
    if k32.WaitForDebugEvent(ctypes.byref(ev), 100):
        cont = 0x00010002
        if ev.dwDebugEventCode == 6:
            base = ev.u.LoadDll.lpBaseOfDll or 0
            hf = ev.u.LoadDll.hFile
            buf = ctypes.create_unicode_buffer(300)
            if hf: k32.GetFinalPathNameByHandleW(hf, buf, 300, 0); k32.CloseHandle(hf)
            lp = buf.value.lower()
            bn = os.path.basename(lp)
            if any(x in lp for x in ['pixela', 'imagemixer', 'winspool', 'immesres', 'imxcompat']):
                print(f'[{time.time()-t0:.2f}s] LOAD {bn} @ 0x{base:08X}')
            if 'syswow64\\kernel32.dll' in lp:
                for fn in ['CreateFileA', 'FindFirstFileA', 'GetFileAttributesA', 'GetProfileStringA', 'LoadLibraryA']:
                    set_bp(base + k32e[fn], fn)
            elif 'syswow64\\advapi32.dll' in lp:
                for fn in ['RegOpenKeyExA', 'RegQueryValueExA', 'RegCreateKeyExA']:
                    set_bp(base + adve[fn], fn)
            elif 'syswow64\\user32.dll' in lp:
                for fn in ['CreateWindowExA', 'MessageBoxA', 'DialogBoxIndirectParamA']:
                    set_bp(base + u32e[fn], fn)
        elif ev.dwDebugEventCode == 1:
            er = ev.u.Exception.ExceptionRecord
            code = er.ExceptionCode
            eip = er.ExceptionAddress or 0
            if code in (0x80000003, 0x4000001F) and (eip in bps or eip in ret_bps):
                ht = k32.OpenThread(0x1F03FF, False, ev.dwThreadId)
                ctx = ctypes.create_string_buffer(716); struct.pack_into('<I', ctx, 0, 0x00010007)
                k32.Wow64GetThreadContext(ht, ctx)
                eax = struct.unpack_from('<I', ctx, 0xB0)[0]
                esp_v = struct.unpack_from('<I', ctx, 0xC4)[0]
                if eip in bps:
                    tag, orig = bps[eip]
                    if not dumped and tag == 'RegOpenKeyExA':
                        dumped = True
                        m1 = ctypes.create_string_buffer(12); k32.ReadProcessMemory(hp, wt.LPCVOID(0x0040A0B4), m1, 12, None)
                        m2 = ctypes.create_string_buffer(12); k32.ReadProcessMemory(hp, wt.LPCVOID(0x0040A128), m2, 12, None)
                        print('ImxLay RAM 40A0B4:', m1.raw.hex(), '40A128:', m2.raw.hex())
                    st = ctypes.create_string_buffer(20); k32.ReadProcessMemory(hp, wt.LPCVOID(esp_v), st, 20, None)
                    ret, a1, a2, a3, a4 = struct.unpack('<5I', st.raw)
                    def rstr(ptr):
                        if not ptr or ptr < 0x10000: return f'<0x{ptr:X}>'
                        b = ctypes.create_string_buffer(200)
                        k32.ReadProcessMemory(hp, wt.LPCVOID(ptr), b, 200, None)
                        return b.value.decode(errors='ignore')
                    def track_ret(val_str):
                        if ret not in bps and ret not in ret_bps:
                            rb = ctypes.create_string_buffer(1); k32.ReadProcessMemory(hp, wt.LPCVOID(ret), rb, 1, None)
                            old = wt.DWORD(); k32.VirtualProtectEx(hp, wt.LPCVOID(ret), 1, 0x40, ctypes.byref(old))
                            k32.WriteProcessMemory(hp, wt.LPCVOID(ret), b'\xCC', 1, None)
                            k32.VirtualProtectEx(hp, wt.LPCVOID(ret), 1, old.value, ctypes.byref(old))
                            ret_bps[ret] = (rb.raw, {})
                        if ret in ret_bps:
                            ret_bps[ret][1][ev.dwThreadId] = (tag, val_str, ret, time.time()-t0)
                    if tag in ('CreateFileA', 'FindFirstFileA', 'GetFileAttributesA'):
                        arg = rstr(a1)
                        if '\\.\\' not in arg and '\\\\.\\' not in arg:
                            track_ret(arg)
                    elif tag == 'LoadLibraryA':
                        print(f'[{time.time()-t0:.2f}s] LoadLibraryA({rstr(a1)!r}) from 0x{ret:08X}')
                    elif tag == 'GetProfileStringA':
                        print(f'[{time.time()-t0:.2f}s] GetProfileStringA({rstr(a1)!r}, {rstr(a2)!r}) from 0x{ret:08X}')
                    elif tag in ('RegOpenKeyExA', 'RegCreateKeyExA'):
                        arg = rstr(a2)
                        if a1 == 0x80000004 or 'PIXELA' in arg.upper() or 'IMX' in arg.upper() or 'PRINTER' in arg.upper():
                            print(f'[{time.time()-t0:.2f}s] {tag}(0x{a1:X}, {arg!r}) from 0x{ret:08X}')
                            track_ret(f'0x{a1:X}:{arg}')
                    elif tag == 'RegQueryValueExA':
                        arg = rstr(a2)
                        if a1 == 0x80000004:
                            print(f'[{time.time()-t0:.2f}s] PERF RegQueryValueExA({arg!r}) from 0x{ret:08X}')
                        if 0x00400000 <= ret <= 0x00500000 or 0x10000000 <= ret <= 0x70000000:
                            track_ret(f'hk=0x{a1:X}:{arg}')
                    elif tag in ('DialogBoxIndirectParamA', 'MessageBoxA', 'CreateWindowExA'):
                        cls = rstr(a2) if tag == 'CreateWindowExA' else tag
                        if tag != 'CreateWindowExA' or cls == '#32770' or a2 == 0x8002:
                            ttl = rstr(a3) if tag == 'CreateWindowExA' else ''
                            print(f'[{time.time()-t0:.2f}s] UI {tag} cls={cls!r} ttl={ttl!r} from 0x{ret:08X}')
                    old = wt.DWORD(); k32.VirtualProtectEx(hp, wt.LPCVOID(eip), 1, 0x40, ctypes.byref(old))
                    k32.WriteProcessMemory(hp, wt.LPCVOID(eip), orig, 1, None)
                    k32.VirtualProtectEx(hp, wt.LPCVOID(eip), 1, old.value, ctypes.byref(old))
                    struct.pack_into('<I', ctx, 0xB8, eip)
                    efl = struct.unpack_from('<I', ctx, 0xC0)[0]; struct.pack_into('<I', ctx, 0xC0, efl | 0x100)
                    k32.Wow64SetThreadContext(ht, ctx); k32.CloseHandle(ht)
                    ss[ev.dwThreadId] = eip
                elif eip in ret_bps:
                    rb, tmap = ret_bps[eip]
                    info = tmap.pop(ev.dwThreadId, None)
                    if info:
                        tag, arg, caller, ts0 = info
                        fail = (tag in ('CreateFileA', 'FindFirstFileA', 'GetFileAttributesA') and eax == 0xFFFFFFFF) or (tag.startswith('Reg') and eax not in (0, 234))
                        dt = (time.time()-t0) - ts0
                        if fail or dt > 0.3 or ('PERF' in arg):
                            print(f'[{time.time()-t0:.2f}s] RET(dt={dt:.2f}s) {tag}({arg}) -> 0x{eax:X} caller=0x{caller:08X}')
                    old = wt.DWORD(); k32.VirtualProtectEx(hp, wt.LPCVOID(eip), 1, 0x40, ctypes.byref(old))
                    k32.WriteProcessMemory(hp, wt.LPCVOID(eip), rb, 1, None)
                    k32.VirtualProtectEx(hp, wt.LPCVOID(eip), 1, old.value, ctypes.byref(old))
                    struct.pack_into('<I', ctx, 0xB8, eip)
                    efl = struct.unpack_from('<I', ctx, 0xC0)[0]; struct.pack_into('<I', ctx, 0xC0, efl | 0x100)
                    k32.Wow64SetThreadContext(ht, ctx); k32.CloseHandle(ht)
                    ss[ev.dwThreadId] = eip
            elif code in (0x80000004, 0x4000001E) and ev.dwThreadId in ss:
                bpa = ss.pop(ev.dwThreadId)
                old = wt.DWORD(); k32.VirtualProtectEx(hp, wt.LPCVOID(bpa), 1, 0x40, ctypes.byref(old))
                k32.WriteProcessMemory(hp, wt.LPCVOID(bpa), b'\xCC', 1, None)
                k32.VirtualProtectEx(hp, wt.LPCVOID(bpa), 1, old.value, ctypes.byref(old))
        k32.ContinueDebugEvent(ev.dwProcessId, ev.dwThreadId, cont)
p.kill()
