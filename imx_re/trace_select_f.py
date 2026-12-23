import ctypes, ctypes.wintypes as wt, os, struct, subprocess, time, winreg

k32 = ctypes.windll.kernel32; u32 = ctypes.windll.user32
ROOT = r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11"

# Force tab 2080
k = winreg.CreateKey(winreg.HKEY_CURRENT_USER, r"Software\PIXELA_Win11\ImageMixer for Sony DVD Handycam")
winreg.SetValueEx(k, "DVALUBME CAPTURE MODE", 0, winreg.REG_DWORD, 2080)
winreg.CloseKey(k)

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
pvi = pe_exps(os.path.join(ROOT, r'app\sonypvi2.dll'))
pxd = pe_exps(os.path.join(ROOT, r'app\PxDVDMRd.dll'))
dvc = pe_exps(os.path.join(ROOT, r'app\DVDRCTRL.dll'))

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

p = subprocess.Popen([os.path.join(ROOT, r'app\Imxinput.exe')], cwd=os.path.join(ROOT, 'app'), creationflags=0x4)
hp = k32.OpenProcess(0x1F0FFF, False, p.pid)
k32.DebugActiveProcess(p.pid)
k32.DebugSetProcessKillOnExit(True)
ctypes.windll.ntdll.NtResumeProcess(hp)

bps, ss, ret_bps = {}, {}, {}
def set_bp(addr, tag):
    b = ctypes.create_string_buffer(1); k32.ReadProcessMemory(hp, wt.LPCVOID(addr), b, 1, None)
    old = wt.DWORD(); k32.VirtualProtectEx(hp, wt.LPCVOID(addr), 1, 0x40, ctypes.byref(old))
    k32.WriteProcessMemory(hp, wt.LPCVOID(addr), b'\xCC', 1, None)
    k32.VirtualProtectEx(hp, wt.LPCVOID(addr), 1, old.value, ctypes.byref(old))
    bps[addr] = (tag, b.raw)
def track_ret(ret, tid, tag, arg):
    if ret not in bps and ret not in ret_bps:
        rb = ctypes.create_string_buffer(1); k32.ReadProcessMemory(hp, wt.LPCVOID(ret), rb, 1, None)
        old = wt.DWORD(); k32.VirtualProtectEx(hp, wt.LPCVOID(ret), 1, 0x40, ctypes.byref(old))
        k32.WriteProcessMemory(hp, wt.LPCVOID(ret), b'\xCC', 1, None)
        k32.VirtualProtectEx(hp, wt.LPCVOID(ret), 1, old.value, ctypes.byref(old))
        ret_bps[ret] = (rb.raw, {})
    if ret in ret_bps:
        ret_bps[ret][1][tid] = (tag, arg, ret)

ev = DBG_EV()
t0 = time.time()
selected = False
while time.time() - t0 < 8.0:
    if not selected and time.time() - t0 > 2.5:
        selected = True
        # Find ComboBox 12000 and select F:
        @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
        def cb(hw, _):
            pw = wt.DWORD(); u32.GetWindowThreadProcessId(hw, ctypes.byref(pw))
            if pw.value == p.pid and u32.IsWindowVisible(hw):
                @ctypes.WINFUNCTYPE(ctypes.c_bool, ctypes.c_void_p, ctypes.c_void_p)
                def cbc(ch, _):
                    if u32.GetDlgCtrlID(ch) == 12000:
                        cnt = u32.SendMessageW(ch, 0x0146, 0, 0)
                        cur = u32.SendMessageW(ch, 0x0147, 0, 0)
                        print(f'[{time.time()-t0:.2f}s] ComboBox 12000 cur={cur} cnt={cnt}')
                        for idx in range(cnt):
                            b = ctypes.create_unicode_buffer(32)
                            u32.SendMessageW(ch, 0x0148, idx, b)
                            print(f'  [{idx}] = {b.value!r}')
                            if b.value.upper().startswith('F:'):
                                par = u32.GetParent(ch)
                                u32.SendMessageW(ch, 0x014E, idx, 0) # CB_SETCURSEL
                                u32.PostMessageW(par, 0x0111, (1 << 16) | 12000, ch) # CBN_SELCHANGE
                                print(f'[{time.time()-t0:.2f}s] Selected F: at idx={idx}, posted CBN_SELCHANGE to par={hex(par)}')
                    return True
                u32.EnumChildWindows(hw, cbc, 0)
            return True
        u32.EnumWindows(cb, 0)

    if k32.WaitForDebugEvent(ctypes.byref(ev), 50):
        if ev.dwDebugEventCode == 6:
            base = ev.u.LoadDll.lpBaseOfDll or 0
            hf = ev.u.LoadDll.hFile
            buf = ctypes.create_unicode_buffer(300)
            if hf: k32.GetFinalPathNameByHandleW(hf, buf, 300, 0); k32.CloseHandle(hf)
            lp = buf.value.lower()
            if 'syswow64\\kernel32.dll' in lp:
                set_bp(base + k32e['GetVolumeInformationA'], 'GetVolInfoA')
            elif lp.endswith('pxdvdmrd.dll'):
                for fn in pxd:
                    if fn not in ('SearchDevice','GetPxDMRLibVersion'):
                        set_bp(base + pxd[fn], 'PX:' + fn)
            elif lp.endswith('sonypvi2.dll'):
                for fn in ['dvrOpen', 'dvrOpenEx', 'dvrGetDeviceInfo', 'dvrMediaStatus', 'dvrTestUnit']:
                    if fn in pvi: set_bp(base + pvi[fn], 'PVI:' + fn)
            elif lp.endswith('dvdrctrl.dll'):
                print(f'[{time.time()-t0:.2f}s] LOAD DVDRCTRL')
                for fn in dvc: set_bp(base + dvc[fn], 'DVC:' + fn)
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
                    st = ctypes.create_string_buffer(20); k32.ReadProcessMemory(hp, wt.LPCVOID(esp_v), st, 20, None)
                    ret, a1, a2, a3, a4 = struct.unpack('<5I', st.raw)
                    def rstr(ptr):
                        if not ptr or ptr < 0x10000: return f'<0x{ptr:X}>'
                        b = ctypes.create_string_buffer(120); k32.ReadProcessMemory(hp, wt.LPCVOID(ptr), b, 120, None)
                        return b.value.decode(errors='ignore')
                    arg = rstr(a1) if tag in ('GetVolInfoA', 'PVI:dvrOpen', 'PVI:dvrOpenEx', 'PX:OpenDrive') else (rstr(a2) if tag == 'PX:OpenDrive' else f'0x{a1:X}')
                    if tag == 'PX:OpenDrive': arg = f'{rstr(a1)}/{rstr(a2)}'
                    if not (tag in ('PVI:dvrOpenEx','PVI:dvrOpen') and 'Ddx' in arg):
                        print(f'[{time.time()-t0:.2f}s] {tag}({arg}) from 0x{ret:08X}')
                        track_ret(ret, ev.dwThreadId, tag, arg)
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
                        tag, arg, caller = info
                        print(f'[{time.time()-t0:.2f}s]   RET {tag}({arg}) -> 0x{eax:08X}')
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
        k32.ContinueDebugEvent(ev.dwProcessId, ev.dwThreadId, 0x00010002)
p.kill()
