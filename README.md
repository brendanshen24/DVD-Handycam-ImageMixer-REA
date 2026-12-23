# DVD Handycam ImageMixer REA (Windows 10 / 11 & macOS Ports)

Portable Windows 10/11 and native **macOS** ports of **ImageMixer Ver.1.5 for Sony DVD Handycam** (`1.5.7.0E for Sony`), including full reverse-engineering disassembly, analysis scripts, and user-mode unfinalized disc support allowing USB Sony DVD Handycams (`SONY DDX-A1000` / unfinalized DVD-R, DVD-RW, DVD+RW, DVD-VR, & finalized discs) to export videos without finalizing or installing kernel drivers.

- **macOS (Apple Silicon & Intel, macOS 14+):** See [ImageMixerMac/README.md](ImageMixerMac/README.md) (`ImageMixer.app` + `imx-cli`).
- **Reverse-engineering notes:** See [FINDINGS.md](FINDINGS.md) for disassembly notes, Sony IOCTL tables, on-disc `TmpFS` structures, and test evidence.

---

## Folder Structure

- `ImageMixerMac/` — Native macOS port (SwiftUI + AppKit + IOKit SCSI + AVFoundation, see [ImageMixerMac/README.md](ImageMixerMac/README.md)):
  - `build_app.sh` — Builds `build/ImageMixer.app` (GUI) and `build/imx-cli` (CLI)
  - `Sources/CMacSCSI/` — IOKit `MMCDeviceInterface` / `SCSITaskDeviceInterface` raw optical SCSI & `DiskArbitration` bridge
  - `Sources/ImageMixerCore/` — Unfinalized Sony `TmpFS` v1/v2/DVD-R, UDF/ISO-9660, DVD-Video IFO, DVD-VR `VR_MANGR.IFO`, raw MPEG-2 recovery, timestamp rebaser, and native `AVFoundation` `.mp4`/`.mov`/`.mpg` exporters
  - `Sources/ImageMixerApp/` — Native macOS SwiftUI app with live preview player, batch export sheet, and disc diagnostics / raw hex sector viewer
  - `Sources/imx-cli/` — Command-line disc inspector and clip exporter
  - `Tests/ImageMixerCoreTests/` — End-to-end automated tests across all unfinalized & finalized disc formats
- `ImageMixerWin11\` — Ready-to-run Windows 10/11 application & source code:
  - `ImageMixerWin11.exe` — Portable launcher & per-user setup tool ([src/ImxLauncher.c](ImageMixerWin11/src/ImxLauncher.c))
  - `app\` — Deployed ImageMixer 1.5 runtime files, patched EXEs (importing `ImxCompat.dll`), [ImxCompat.dll](ImageMixerWin11/src/ImxCompat.c), and [wnaspi32.dll](ImageMixerWin11/src/wnaspi32.c)
  - `src\` — C sources:
    - [ImxCompat.c](ImageMixerWin11/src/ImxCompat.c) — IAT compatibility shim, Win10/11 UI/registry fixes, and `\\.\DdxN` / `TmpFS` / Sony IOCTL virtualization
    - [imx_tmpfs.h](ImageMixerWin11/src/imx_tmpfs.h) — Shared big-endian `DVDV-TMPVMGI` parser and `\\.\DdxN` path/wildcard helpers
    - [wnaspi32.c](ImageMixerWin11/src/wnaspi32.c) & [wnaspi32.def](ImageMixerWin11/src/wnaspi32.def) — 32-bit ASPI-over-SPTI bridge
    - [ImxLauncher.c](ImageMixerWin11/src/ImxLauncher.c) — Per-user DirectShow filter registration and `HKCU\Software\PIXELA_Win11` configuration
  - `tests\test_compat.c` — Self-contained 32-bit compatibility & unit test suite
  - `build.bat` — Builds all 32-bit binaries using MSVC (`vcvars32.bat`)
- `imx_re\` — Reverse-engineering workspace (`xp_extract\`, `disasm\`, `rea_evidence\`, probes, and verification screenshots)
- Desktop shortcut: `C:\Users\speak\Desktop\DVD Handycam ImageMixer REA.lnk` -> points here (moved onto `D:` to keep ~888 MB off `C:`).

---

## How to Run

1. Connect your Sony DVD Handycam via USB (if importing from camcorder disc) and wait for Windows to assign an optical drive letter (e.g., `F:`).
2. Launch **`ImageMixerWin11\ImageMixerWin11.exe`**.
   - On startup, it aligns portable paths and registers the bundled DirectShow `.ax` filters in `HKEY_CURRENT_USER\Software\Classes` (no admin elevation required).
3. Optional launcher CLI flags:
   - `ImageMixerWin11.exe --setup-only` — Initializes portable config and per-user DirectShow filters without starting the UI
   - `ImageMixerWin11.exe --register` — Forces DirectShow filter re-registration before launching
   - `ImageMixerWin11.exe --app <ImageMix|Imxinput|ImxLay|PartialMovieEdit|IMxVCDDVD>` — Launches a specific ImageMixer module directly

---

## How to Build & Verify

Requires Visual Studio 2022 Build Tools (`vcvars32.bat`, x86 32-bit toolchain) and 64-bit Python 3.10 for `e2e_verify.py`:

```bat
cd /d "D:\DVD Handycam ImageMixer REA\ImageMixerWin11"
build.bat
ImageMixerWin11.exe --setup-only
.\build\test_compat.exe
```

To run the full 5-app E2E test suite (requires `--setup-only` first so DirectShow filters are registered):

```bat
python "D:\DVD Handycam ImageMixer REA\imx_re\e2e_verify.py"
```

---

## What Changed vs Original XP Install

Only 2 new DLLs (`ImxCompat.dll`, `wnaspi32.dll`) were added and the 5 main EXEs (`ImageMix.exe`, `Imxinput.exe`, `ImxLay.exe`, `PartialMovieEdit.exe`, `IMxVCDDVD.exe`) were patched solely to import `ImxCompat.dll!ImxCompatInit`. All original PIXELA `.dll`, `.pii`, `.ax`, and `sonypvi2.dll` / `SonyPVC2.dll` binaries inside `app\` remain unmodified byte-for-byte relative to XP.

### Known Scope & Limitations
- Disc reading, `DVD Handycam` enumeration (`Ddx0`), unfinalized `TmpFS` virtual `VIDEO_TS` parsing, and video thumbnail extraction (`GetIMxThumbnail` 1..25) are implemented and verified against a live `SONY DDX-A1000` (`F:`) with an unfinalized DVD-RW disc.
- `TmpFS` virtualization is strictly read-only (`GENERIC_WRITE` on virtual files returns `ERROR_ACCESS_DENIED`; no SCSI write/erase/finalize CDBs are issued by the bridge).
- **Not tested live**: full album clip import via `Hook_CopyFileA`, finalized-disc read-through under `\\.\DdxN\...`, and disc writing/burning/finalization via `IMxVCDDVD.exe`.
- While an ImageMixer process keeps a Sony `CDROM` device active, `ImxCompat.dll` holds one shared `hRawKeepalive` handle on `\\.\<Drive>:` (`FILE_SHARE_READ | FILE_SHARE_WRITE`) to prevent 4-second `cdrom.sys` re-probe delays; it closes automatically on `IOCTL_STORAGE_EJECT_MEDIA` or process exit.
- Only active scripts in `imx_re\` (`e2e_verify.py`, `verify_handycam_ui.py`, `snap_pw.ps1`, `snap_ui.ps1`, `probe_ddx.c`) had their paths updated after moving off `C:`; older one-off RE scripts in `imx_re\` still reference `D:\imx_re` or the old `scratch` folder.
