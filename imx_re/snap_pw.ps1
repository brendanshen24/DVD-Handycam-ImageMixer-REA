Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class WinCap {
    [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr hdc, uint flags);
    [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
    [StructLayout(LayoutKind.Sequential)] public struct RECT { public int L, T, R, B; }
}
"@
Add-Type -AssemblyName System.Drawing
$root = Join-Path (Split-Path -Parent $PSScriptRoot) 'ImageMixerWin11'
$p = Start-Process -FilePath "$root\ImageMixerWin11.exe" -ArgumentList '--app', 'Imxinput' -WorkingDirectory $root -PassThru
$mhStr = C:\Python310\python.exe -c "
import time, ctypes
from ctypes import wintypes
u32 = ctypes.windll.user32; k32 = ctypes.windll.kernel32
mh = None; pid = 0
for _ in range(50):
    snap=k32.CreateToolhelp32Snapshot(2,0)
    class PE(ctypes.Structure):
        _fields_=[('dwSize',wintypes.DWORD),('c',wintypes.DWORD),('pid',wintypes.DWORD),('h',ctypes.c_void_p),('m',wintypes.DWORD),('t',wintypes.DWORD),('pp',wintypes.DWORD),('p',wintypes.DWORD),('f',wintypes.DWORD),('s',wintypes.WCHAR*260)]
    pe=PE(); pe.dwSize=ctypes.sizeof(pe)
    if k32.Process32FirstW(snap,ctypes.byref(pe)):
        while True:
            if pe.s.lower()=='imxinput.exe': pid=pe.pid; break
            if not k32.Process32NextW(snap,ctypes.byref(pe)): break
    k32.CloseHandle(snap)
    res=[]; u32.EnumWindows(ctypes.WINFUNCTYPE(ctypes.c_bool, wintypes.HWND, wintypes.LPARAM)(lambda h,_:(res.append(h),True)[1]),0)
    for h in res:
        pw=wintypes.DWORD(); u32.GetWindowThreadProcessId(h,ctypes.byref(pw))
        t=ctypes.create_unicode_buffer(256); c=ctypes.create_unicode_buffer(128)
        u32.GetWindowTextW(h, t, 256); u32.GetClassNameW(h, c, 128)
        if pw.value==pid and u32.IsWindowVisible(h) and c.value=='#32770' and t.value=='ImageMixer': mh=h; break
    if mh: break
    time.sleep(0.2)
tab = u32.GetDlgItem(mh, 2080)
u32.PostMessageW(tab, 0x0201, 1, 0x50005); u32.PostMessageW(tab, 0x0202, 0, 0x50005)
saw_prog = False
for _ in range(120):
    time.sleep(0.25)
    pops=[]
    u32.EnumWindows(ctypes.WINFUNCTYPE(ctypes.c_bool,wintypes.HWND,wintypes.LPARAM)(lambda h,_:(pops.append(h),True)[1]),0)
    has_pop = False
    for h in pops:
        pw=wintypes.DWORD(); u32.GetWindowThreadProcessId(h,ctypes.byref(pw))
        c=ctypes.create_unicode_buffer(128); t=ctypes.create_unicode_buffer(256)
        u32.GetClassNameW(h,c,128); u32.GetWindowTextW(h,t,256)
        if pw.value==pid and u32.IsWindowVisible(h) and c.value=='#32770' and t.value=='':
            has_pop = True; break
    if has_pop: saw_prog = True
    elif saw_prog: break
time.sleep(6.0)
print(f'{pid}|{mh}')
"
$parts = ($mhStr -split '\|')
$h = [IntPtr][int64]$parts[1]
$rc = New-Object WinCap+RECT
[WinCap]::GetWindowRect($h, [ref]$rc) | Out-Null
$w = [Math]::Max(1, $rc.R - $rc.L); $ht = [Math]::Max(1, $rc.B - $rc.T)
$bmp = New-Object System.Drawing.Bitmap($w, $ht)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$hdc = $g.GetHdc()
[WinCap]::PrintWindow($h, $hdc, 0) | Out-Null
$g.ReleaseHdc($hdc)
$bmp.Save((Join-Path $PSScriptRoot 'handycam_main_loaded.png'))
$g.Dispose(); $bmp.Dispose()
Stop-Process -Name Imxinput -Force -ErrorAction SilentlyContinue
Write-Output 'LOADED_SNAP_OK'
