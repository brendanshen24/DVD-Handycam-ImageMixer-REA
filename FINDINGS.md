# Technical & Reverse-Engineering Findings

This document captures all findings from porting **ImageMixer Ver.1.5 for Sony DVD Handycam (`1.5.7.0E for Sony`)** from a Windows XP VMware image to Windows 10/11, and reverse-engineering the XP Sony USB DVD Handycam driver stack (`sonypvd2.sys`, `sonypvt2.sys`, `sonypvf2.sys`, `sonypvl2.sys`) so the app detects and reads real camcorder discs in user mode.

---

## 1. Binary Audit & Minimal Invasive Design

Comparing `ImageMixerWin11\app\` against `imx_re\xp_extract\Program Files\PIXELA\ImageMixer` and `WINDOWS\system32`:

- **Added**: `ImxCompat.dll`, `wnaspi32.dll`
- **PE-Patched** (import `ImxCompat.dll!ImxCompatInit`, `FileChars=0x010F`, `DllChars=0x0000`):
  - `ImageMix.exe`, `Imxinput.exe`, `ImxLay.exe`, `PartialMovieEdit.exe`, `IMxVCDDVD.exe`
- **Unmodified XP Binaries Preserved**: `PxDVDMRd.dll`, `DVDControl00.pii`, `DVDRCTRL.dll`, `DVDDataC.dll`, `VroToMpeg.dll`, `CdControl00.pii`, `FileControl00.pii`, `MicControl00.pii`, `APENGINE.dll`, `sonypvi2.dll`, `SonyPVC2.dll`, and all DirectShow `.ax` filters.

Why this matters: `ImxCompat.dll` loads statically at process startup for every app EXE and patches IATs dynamically on `LoadLibraryA/W/ExA/ExW` + `GetProcAddress` (`RefreshAllModulesIAT` + `PatchModuleIAT`), skipping `ImxCompat.dll` itself and Windows system DLLs (`IsSystemModule`).

---

## 2. Core Windows 10/11 Compatibility Shims (`ImxCompat.c` & `wnaspi32.c`)

1. **Startup Performance Counter (`Perflib`) Hang Fix (`ApplyPerflibSpeedup`)**
   - On Windows 10/11, legacy MSVC binaries reading `HKEY_PERFORMANCE_DATA` in small `0x5000`-byte buffers with `0x400`-byte growth increments spin for many seconds.
   - `ImxCompat.c` checks expected DWORD instructions at startup and expands initial buffer (`0x5000` -> `0x00200000`) and increment (`0x400` -> `0x00100000`):
     - `ImageMix.exe`: `0x00401A4E`, `0x00401AEA`
     - `ImxLay.exe`: `0x0040A0B7`, `0x0040A12D`
     - `Imxinput.exe`: `0x0041DB2E`, `0x0041DBCA`
2. **Scrollbar Infinite Paint/Message Loop (`Hook_SetScrollInfo`)**
   - Legacy UI calls `SetScrollInfo` with `SIF_RANGE` where `nMax <= nMin` or `nPage > (nMax - nMin)`, causing modern `comctl32`/DWM scroll loops. Adding `SIF_DISABLENOSCROLL` when out of range stops hangs without visual glitches.
3. **MFC `.pii` Plugin Unload Crash (`Hook_FreeLibrary`, `SanitizeOneWindow`)**
   - Switching tabs in `Imxinput.exe` unloads `.pii` plugins (e.g., `DVDControl00.pii`, `CdControl00.pii`) while top/child windows or `tooltips_class32` windows still have `GWL_WNDPROC` or property `AfxOldWndProc423` pointing into freed plugin address space.
   - Before unloading via `real_FreeLibrary`, `GetModuleSpan` records `[base, end)`; if `VirtualQuery` confirms the DLL unmapped (`MEM_FREE`), `EnumThreadWindows` + `EnumChildWindows` restores `g_tooltipRealProc` (or `DefWindowProcA`).
4. **Non-Admin Per-User Registry & DirectShow (`Hook_Reg*`, `ImxLauncher.c`)**
   - Intercepts `HKLM\SOFTWARE\[WOW6432Node\]PIXELA...` and `HKCU\Software\PIXELA...` (including two-step opens `HKLM\SOFTWARE` -> `PIXELA` tracked via `g_trackedSoftwareKeys`) and redirects to `HKCU\Software\PIXELA_Win11...`.
   - Falls back `ERROR_ACCESS_DENIED` writes on `HKLM` -> read-only open and `HKCR` -> `HKCU\Software\Classes`.
   - [ImxLauncher.c](ImageMixerWin11/src/ImxLauncher.c) checks `HKCU\Software\Classes\CLSID\{5388DC4A-A182-4DDC-A8CF-A32B634CE5DA}\InprocServer32` against `<appDir>\ImxPsSpl.ax` and registers all 9 `.ax` filters per user via `RegOverridePredefKey(HKEY_CLASSES_ROOT, HKCU\Software\Classes)`:
     `ImxPsSpl.ax`, `MPGVIDEO.AX`, `px_ac3dec.ax`, `NInFilter.ax`, `PixeDump.ax`, `BMPCapture.ax`, `mpg2sppx.ax`, `mpegEncFilter.ax`, `PSMulPlx.ax`.
5. **UDF Name Difference (`Hook_GetVolumeInformationA`)**
   - Delphi libraries `DVDDataC.dll` and `VroToMpeg.dll` expect Windows XP/Sonic `"UDFFS2"` instead of native `"UDF"`; caller-module-scoped check rewrites `"UDF"` -> `"UDFFS2"` cleanly.
6. **ASPI Layer Replacement (`wnaspi32.c`)**
   - Replaces legacy `wnaspi32.dll` (`GetASPI32SupportInfo`, `SendASPI32Command`, `GetASPI32Buffer`, `FreeASPI32Buffer`, `TranslateASPI32Address`, `GetASPI32DLLVersion`) by mapping `DRIVE_CDROM` drives (`GetLogicalDriveStringsA`) to `\\.\X:` using `IOCTL_SCSI_PASS_THROUGH_DIRECT`.
   - Keeps `SS_COMP` (`0x01`) in high byte of `GetASPI32SupportInfo` even when 0 optical drives exist so initialization never errors out.
   - Important WOW64/32-bit C struct lesson: never apply `#pragma pack(1)` to `SCSI_PASS_THROUGH_DIRECT`; always use native SDK alignment (`SPTD_WITH_SENSE` / `SPTD_BUF`) with `offsetof(..., sense)`.

---

## 3. Reverse Engineering the Sony DVD Handycam Stack

### Hardware & Native Windows 10 Behavior
- Connected device: `SONY DDX-A1000 USB Device` (`USB\VID_054C&PID_00C1`, `USBSTOR\CDROM&VEN_SONY&PROD_DDX-A1000&REV_R1.0\6&2EC61691&0`), drive `F:`.
- `\\.\CdRom1` fails `CreateFileA` with `ERROR_FILE_NOT_FOUND` (2); `\\.\F:` succeeds non-admin (`err=0`) with `GENERIC_READ | GENERIC_WRITE`.
- Connected test disc: unfinalized Sony DVD-Video Mode DVD-RW (`GetVolumeInformationW("F:\\")` fails with `1005` `ERROR_UNRECOGNIZED_VOLUME`).

### XP Driver Architecture vs User-Mode Calls
In XP, Sony installed 4 kernel drivers (`xp_extract\WINDOWS\system32\drivers\sonypv*.sys`):
- **`sonypvd2.sys`** (device/USB class driver): created `\DosDevices\Ddx0..N`, handled Sony vendor IOCTLs (`0xD056*`), returned Sony USB `VID=0x054C` / `PID=0x00C1` and SCSI inquiry strings.
- **`sonypvt2.sys`** (`J:\udf-lib\FSWRAP\030819...\sonypvt2.pdb`, `tmpfswrap.c`: `TmpfsMount`, `TmpfsLookUp`, `TmpfsRead`, `TmpfsReadDirectory`): mounted unfinalized Handycam discs (`TMPVMGI-ANCP` / `DVDV-TMPVMGI`) and exposed virtual Win32 files under `\\.\Ddx0\VIDEO_TS\...`.
- **`sonypvf2.sys`** (`udfwrap.c`): handled finalized UDF / DVD-VR (`DVD_RTAV\VR_MANGR.IFO`, `VIDEO_TS\VIDEO_TS.IFO`) under `\\.\Ddx0\`. On Windows 10/11, `udfs.sys`/`cdfs.sys` already mount finalized discs directly at `<Drive>:\`.
- **`sonypvl2.sys`**: low-level filter.

In user mode:
- **`DVDControl00.pii`** (`10015130`, `10015170`, `10015230`) attempts `LoadLibraryA("sonypvi1.dll")` for `DdxCreateFile`/`DdxCopyFile`/`DdxFindFirstFile`; since only `sonypvi2.dll` ships (21 `dvr*` exports, all **`__stdcall`**), `DVDControl00.pii` and `PxDVDMRd.dll` fall back directly to `KERNEL32.dll` (`CreateFileA`, `ReadFile`, `SetFilePointer`, `GetFileSize`, `CloseHandle`, `FindFirstFileA`, `FindNextFileA`, `FindClose`, `GetFileAttributesA`, `CopyFileA`).
- **`PxDVDMRd.dll`** (`__cdecl` exports): `SearchDevice` returns `"Ddx0"` only if `\\.\Ddx0` opens and reports Sony vendor/`VID=0x054C, PID=0x00C1`; `DVDControl00.pii` (`10006997`) searches lowercase `"ddx"` in device strings (`CString::Find("ddx")`) to classify `"DVD Handycam"`.
- **`DVDRCTRL.dll`** (`__cdecl` `initializeModule`, `enumDevice` with `__stdcall` callback): opens `Ddx%d` via `sonypvi2.dll`.

### Specific Blockers Found in Disassembly (`PxDVDMRd`, `sonypvi2`, `sonypvd2`, `sonypvt2`, `DVDRCTRL`)
1. **`[esi+6] = 0x0301` vs `0x0101` (`PxDVDMRd` `10002CD0` & `sonypvi2` `10002C50`)**:
   - `sonypvi2!dvrGetDeviceInfo` first sends IOCTL `0xD0566258` (`0x3A` bytes out). When that fails on `cdrom.sys`, its fallback `100019E0` / `100017E0` left `di[0..3]` (`VID`/`PID`) zeroed.
   - `PxDVDMRd` `10002CD0` saw `VID==0 && PID==0` and set `word ptr [esi+6] = 0x0301`. Every path check in `PxDVDMRd` (`10003A61`, `100040DF`, `10004685`, `10004A5F`) requires `cmp word ptr [esi+6], 101h` to form `\\.\%s\VIDEO_TS\...`.
2. **Cumulative stack push offset in `sonypvi2!10002C50` (`0xD0566258`)**:
   - Reading `sonypvi2_ann.asm` lines `2973-2996` and `DVDRCTRL_ann.asm` `100022F1` / `10006270` revealed that `sonypvi2!10002C50` pushes args onto the stack without cleaning between `memcpy` (`100037D0`) calls (`add esp, 3Ch` once at the end), shifting the output buffer offsets:
     - `out + 0x08`: Vendor (8 bytes, `"SONY    "`) -> triggers `VID=0x054C, PID=0x00C1`
     - `out + 0x10`: Product (16 bytes, e.g. `"DDX-A1000       "`) -> required non-empty at `di+0x0C` for `DVDRCTRL!enumDevice`
     - `out + 0x20`: Rev/model suffix (4 bytes, e.g. `"R1.0"`)
3. **Unfinalized Format Detection (`PxDVDMRd` `100039D0` + `sonypvi2!dvrTmpFormatInfo` `100029A0` + `sonypvt2` `0001EF90`)**:
   - `PxDVDMRd` vtable `+0x80` calls `dvrTmpFormatInfo`, which runs `IOCTL_STORAGE_CHECK_VERIFY` (`0x002D4800`) and then sends **`0xD056E24C`** (4 bytes out). `sonypvt2.sys` returns `*(WORD*)out = 1` when TmpFS is mounted (`sonypvf2.sys` returns `0`). Without `0xD056E24C` returning `w[0] = 1`, `GetMediaFormat` never enters format `3` (`ReadInfomationFile` fails with `0x4E23`).
   - `dvrGetVolInfo` (`10002A40`) sends **`0xD056E248`** (32 bytes out), returning volume text (`"DVD_VIDEO_TMP"`).
4. **Other Sony IOCTLs Emulated via Read-Only SPTI Pass-Through**:
   - `0xD0566250`: same `0x24`-byte device info handler as `0xD0566258` in `sonypvd2.sys` (`00016430`)
   - `0xD0562244`: SCSI `REQUEST SENSE` (`0x03`, `0x12` bytes) — unblocked `DVDRCTRL!initializeModule`
   - `0xD056620C`: SCSI `READ DVD STRUCTURE` (`0xAD`, 12-byte CDB, `0x16` bytes) — note: returns Win32 error 50 on unfinalized DVD-RW hardware probe, tolerated cleanly by `PxDVDMRd`
   - `0xD0566210`: SCSI `READ DISC INFORMATION` (`0x51`, `0x22` bytes)
   - `0xD0566214`: SCSI `READ TRACK INFORMATION` (`0x52`, `in=track`, `0x24` bytes)
5. **Windows 10 `cdrom.sys` Close/Reopen Latency & Exclusive Lock Retry**:
   - Closing the last open handle to `\\.\F:` triggers a **3.8s - 4.1s** OS filesystem/CDROM re-probe on the next open. Keeping one persistent shared `hRawKeepalive` handle open in `ImxCompat.dll` drops every subsequent open to **`0ms`**.
   - `sonypvi2!dvrOpenEx` (`mode=0`) / `dvrClose` issue `FSCTL_LOCK_VOLUME` (`0x90018`) and `FSCTL_UNLOCK_VOLUME` (`0x9001C`), and retry `ERROR_SHARING_VIOLATION` `20 x 500ms` (`10s`). Forcing `FILE_SHARE_READ | FILE_SHARE_WRITE` on raw Sony opens and reporting success for `0x90018`/`0x9001C` on tracked `DdxN` handles keeps `SearchDevice` at `0-15ms` and `ReadInfomationFile` at `<900ms`.

### On-Disc `TmpFS` Layout Verified on Live Disc (`F:`)
Raw `READ(10)` sectors from the connected `SONY DDX-A1000`:
- **Anchor (`LBA 0x2C0` & `0x2E0`)**: starts with `"TMPVMGI-ANCP"`
  - `+0x10` (BE32): primary `DVDV-TMPVMGI` LBA (`0x00000300`)
  - `+0x14` (BE32): backup `DVDV-TMPVMGI` LBA (`0x00000500`)
  - (Also supports `DVDV-TMPVMGI` directly at `0x2C0` as in `sonypvt2.sys` `DVD+RW` path.)
- **Directory Table Sector (`LBA 0x300` & `0x500`)**: starts with `"DVDV-TMPVMGI"`
  - `+0x24` (U8): VTS entry count (`2` on live disc)
  - `+0x60` (BE32): entry table byte offset (`0x00000200`; each entry is `0x80` bytes)
  - Per-entry `0x80` fields:
    - `+0x00` (BE32): `VIDEO_TS\VTS_%02d_0.IFO` start LBA (`0x3000`, `0x83300`)
    - `+0x04` (BE32): `VIDEO_TS\VTS_%02d_0.BUP` start LBA (`0x832F0`, `0x86D10`)
    - `+0x08` (BE32): `VIDEO_TS\VTS_%02d_1.VOB` start LBA (`0x30A0`, `0x833A0`)
    - `+0x0C` (BE32): VOB sector count (`* 2048` bytes: `1,074,954,240` B and `30,113,792` B)
    - `+0x16` (BE16): IFO/BUP sector count (`* 2048` bytes: `32,768` B and `14,336` B)

---

## 4. Why the Initial Port Missed DVD Handycam

1. `ImxCompat.c` initially handled only drive-letter paths (`X:\...`) and mounted `VIDEO_TS` / `DVD_RTAV` directories, with no `\\.\DdxN`, `TmpFS`, or Sony IOCTL emulation because XP drivers weren't disassembled in the first pass.
2. `tests\test_compat.c` only called `SearchDriveList` (which passed using a virtual `E:` DVD-ROM) without testing `SearchDevice` (`Ddx0`), and `e2e_verify.py` checked only window survival / CPU on tab `2080` without inspecting `ComboBox 12000` (`DVD Handycam`).
3. Live USB Handycam + unfinalized disc testing surfaced the `0xD056*` IOCTLs, `0x0301` vs `0x0101` device flag check, `TmpFS` sector format, and 4s `cdrom.sys` reopen penalty.

---

## 5. Verification Evidence

### Hardware Probe (`imx_re\probe_ddx.c` on `SONY DDX-A1000` `F:`)
- `SearchDevice` -> `0x00000000` (`'Ddx0'`, 16ms)
- `SearchDriveList` -> `0x00000000` (`'Ddx0' 'E:' 'F:'`, 0ms)
- `ReadInfomationFile("Ddx0")` -> `0x00000000` (891ms)
- `GetMediaFormat` -> `0x00000000` (`03 00 01 13 01 01 02 00`)
- `GetThumbnailCount` / `GetIMxThumbnailCount` -> `25`
- `GetIMxThumbnail(1/25 .. 25/25)` -> all 25 returned `0x00000000` across `VTS_01_1.VOB` and `VTS_02_1.VOB`
- `DVDRCTRL!initializeModule` -> `1`, `DVDRCTRL!enumDevice` -> `1` (`idx=0 desc='SONY    '`)

### Post-Move App & UI Verification (`D:\DVD Handycam ImageMixer REA\`)
- [build.bat](ImageMixerWin11/build.bat): `BUILD_OK` cleanly on x86 MSVC.
- [e2e_verify.py](imx_re/e2e_verify.py) (from moved location):
  - `test_compat.exe` -> `ALL_TESTS_PASSED` (registry redirection `TARGETDIR=D:\DVD Handycam ImageMixer REA\ImageMixerWin11\app`, `SetScrollInfo`, `wnaspi32.dll`, live `Ddx0` `DVDVIDEO-VTS` IFO read, DirectShow `RenderFile(Sample1.mpg)` `hr=0x00000000`, offline `ImxMatchDdxPathA`/`ImxParseTmpVmgi`/`Ddx99` tests). Note: standalone `test_compat.exe` requires `--setup-only` to have initialized DirectShow per-user filters first.
  - All 5 apps (`ImageMix.exe` `0.63s`, `ImxLay.exe` `0.84s`, `PartialMovieEdit.exe` `0.21s`, `IMxVCDDVD.exe` `0.44s`, `Imxinput.exe` `3.91s`) and tab switches (`2010`, `2030`, `2040`, `2080`, `2030`) -> `ALL_E2E_PASSED`.
- Live GUI capture ([imx_re/handycam_popup.png](imx_re/handycam_popup.png) & [imx_re/handycam_main_loaded.png](imx_re/handycam_main_loaded.png)): `Imxinput.exe` tab `2080` displays `ComboBox id=12000` selected to **`DVD Handycam`**, progresses cleanly through `Reading file...`, and populates clip thumbnails with dates, durations (`00:00:11:01`, `00:01:03:11`, `00:01:03:18`, `00:00:36:14`), resolution (`704x576`), and sizes.
