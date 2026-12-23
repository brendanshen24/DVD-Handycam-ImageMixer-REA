$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
$root = Join-Path (Split-Path -Parent $PSScriptRoot) 'ImageMixerWin11'
$p = Start-Process -FilePath "$root\ImageMixerWin11.exe" -ArgumentList '--app', 'Imxinput' -WorkingDirectory $root -PassThru
Start-Sleep -Seconds 3
C:\Python310\python.exe -c "
import time, ctypes
from ctypes import wintypes
u32 = ctypes.windll.user32; k32 = ctypes.windll.kernel32
mh = None
for _ in range(30):
    res=[]; u32.EnumWindows(ctypes.WINFUNCTYPE(ctypes.c_bool, wintypes.HWND, wintypes.LPARAM)(lambda h,_:(res.append(h),True)[1]),0)
    for h in res:
        t=ctypes.create_unicode_buffer(256); c=ctypes.create_unicode_buffer(128)
        u32.GetWindowTextW(h, t, 256); u32.GetClassNameW(h, c, 128)
        if u32.IsWindowVisible(h) and c.value=='#32770' and t.value=='ImageMixer': mh=h; break
    if mh: break
    time.sleep(0.2)
if mh:
    u32.SetForegroundWindow(mh)
    tab = u32.GetDlgItem(mh, 2080)
    u32.PostMessageW(tab, 0x0201, 1, 0x50005); u32.PostMessageW(tab, 0x0202, 0, 0x50005)
"
Start-Sleep -Seconds 5
$b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$bmp = New-Object System.Drawing.Bitmap($b.Width, $b.Height)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen(0, 0, 0, 0, $bmp.Size)
$bmp.Save((Join-Path $PSScriptRoot 'handycam_ui.png'))
$g.Dispose(); $bmp.Dispose()
Stop-Process -Name Imxinput -Force -ErrorAction SilentlyContinue
Write-Output 'SNAP_OK'
