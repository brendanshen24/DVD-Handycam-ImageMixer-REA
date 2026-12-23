import ctypes, time, subprocess, os
from ctypes import wintypes

# Check live ImageMix.exe buffer size inside HKEY_PERFORMANCE_DATA loop or if it exited loop, plus Imxinput all thread stacks
import sys
sys.path.insert(0, r"D:\imx_re")
import trace_hangs

print("=== Live trace Imxinput.exe at 6s ===")
trace_hangs.inspect_proc("Imxinput.exe", 6)
print("=== Live trace ImageMix.exe at 8s & check Perf counter query count ===")
# Launch ImageMix.exe and sample EIP at t=2s, 10s, 20s, 30s (without killing between samples)
base = r"C:\Program Files (x86)\PIXELA\ImageMixer"
p = subprocess.Popen([os.path.join(base, "ImageMix.exe")], cwd=base)
kernel32 = ctypes.windll.kernel32
for t in [2, 10, 20, 30]:
    time.sleep(t - (0 if t==2 else [2,10,20][[2,10,20,30].index(t)-1]))
    if p.poll() is not None:
        print(f"t={t}s EXITED {p.returncode}")
        break
    # snapshot modules & main thread EIP + buffer size at [esp+10h] if in ADVAPI
    mods = []
    snap = kernel32.CreateToolhelp32Snapshot(0x18, p.pid)
    me = trace_hangs.MODULEENTRY32(); me.dwSize = ctypes.sizeof(me)
    if snap != -1 and kernel32.Module32FirstW(snap, ctypes.byref(me)):
        while True:
            b = me.modBaseAddr or 0
            mods.append((b, b+me.modBaseSize, me.szModule))
            if not kernel32.Module32NextW(snap, ctypes.byref(me)): break
        kernel32.CloseHandle(snap)
    hProc = kernel32.OpenProcess(0x410, False, p.pid)
    tsnap = kernel32.CreateToolhelp32Snapshot(0x4, 0)
    te = trace_hangs.THREADENTRY32(); te.dwSize = ctypes.sizeof(te)
    out_t = []
    if tsnap != -1 and kernel32.Thread32First(tsnap, ctypes.byref(te)):
        while True:
            if te.th32OwnerProcessID == p.pid:
                ht = kernel32.OpenThread(0x4A, False, te.th32ThreadID)
                if ht:
                    kernel32.SuspendThread(ht)
                    ctx = trace_hangs.WOW64_CONTEXT(); ctx.ContextFlags = trace_hangs.WOW64_CONTEXT_FULL
                    if kernel32.Wow64GetThreadContext(ht, ctypes.byref(ctx)):
                        def fm(a):
                            for b,e,n in mods:
                                if b<=a<e: return f"{n}+0x{a-b:x}"
                            return f"0x{a:08x}"
                        frames = [fm(ctx.Eip)]
                        ebp = ctx.Ebp
                        for _ in range(8):
                            if not ebp or ebp > 0x7fffffff: break
                            buf = (wintypes.DWORD*2)(); r = ctypes.c_size_t()
                            if not kernel32.ReadProcessMemory(hProc, ctypes.c_void_p(ebp), buf, 8, ctypes.byref(r)): break
                            frames.append(fm(buf[1]))
                            if buf[0] <= ebp: break
                            ebp = buf[0]
                        out_t.append((te.th32ThreadID, frames))
                    kernel32.ResumeThread(ht); kernel32.CloseHandle(ht)
            if not kernel32.Thread32Next(tsnap, ctypes.byref(te)): break
        kernel32.CloseHandle(tsnap)
    kernel32.CloseHandle(hProc)
    print(f"t={t}s mods={len(mods)} thread0={out_t[0] if out_t else None}")
if p.poll() is None:
    p.kill(); p.wait()
