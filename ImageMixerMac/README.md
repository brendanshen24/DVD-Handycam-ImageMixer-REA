# ImageMixer for Sony DVD Handycam — macOS Port

Native macOS port (Apple Silicon & Intel, macOS 14+) of **ImageMixer Ver.1.5 for Sony DVD Handycam** that reads and exports video clips directly from **unfinalized 8 cm DVD-R, DVD-RW, and DVD+RW** camcorder discs — **without finalizing the disc** and with **zero external runtime dependencies** (no Homebrew, no `ffmpeg`, no kernel extensions, and no `sudo` required).

## Quick Start

### 1. Build the macOS App & CLI

```bash
cd ImageMixerMac
./build_app.sh
```

This builds:
- **`ImageMixerMac/build/ImageMixer.app`** — Native SwiftUI + AppKit + AVKit GUI application
- **`ImageMixerMac/build/imx-cli`** — Companion command-line tool sharing the same core engine

Launch the app:

```bash
open build/ImageMixer.app
```

Or run the automated test suite:

```bash
swift test
```

### 2. Connecting Your Sony DVD Handycam (Unfinalized Disc)

1. Put your Sony DVD Handycam into **USB / Disc** mode and connect it to your Mac (or insert the unfinalized 8 cm mini-DVD into an external USB DVD drive).
2. **Important:** Because unfinalized discs do not have a finalized UDF/ISO-9660 volume table, macOS may pop up *"The disk you attached was not readable by this computer."*
   - Always click **Ignore** (never click **Initialize**!).
3. Open **ImageMixer.app**, locate your Handycam under **Connected Optical Drives** in the sidebar, and click **Load Disc**.
4. Preview any clip directly inside the app, select the clips you want, and click **Export Selected…** to export as:
   - **MP4 (H.264 + AAC)** — Recommended for macOS QuickTime & Apple Photos (native VideoToolbox hardware encoding)
   - **MP4 (HEVC / H.265 + AAC)** — Smaller files on modern Macs
   - **QuickTime MOV (Apple ProRes 422)** — Ready for Final Cut Pro / DaVinci Resolve / Premiere
   - **Lossless MPEG-2 (`.mpg`)** — Exact original camcorder stream with zero re-encoding and rebased `00:00:00` SCR/PTS/DTS timestamps
   - **Built-in Deinterlacing** (for MP4 / HEVC / ProRes exports, with selectable **Field Order** TFF/BFF/Auto):
     - **Bob 2× Frame Rate (50p / 59.94p)** — Motion-adaptive YADIF field doubling for silky-smooth camcorder motion (default)
     - **Motion-Adaptive YADIF (25p / 29.97p)** — Preserves full static sharpness while removing moving combing
     - **Field Blend (25p / 29.97p)** — Soft film-like vertical field blend
     - **Off** — Keep original interlaced scanlines

All exports preserve the **original Sony camcorder recording date & time** (extracted from `ARI_DATA` / `USRTYPE1` inside each clip's VOBU) in both MP4/MOV metadata (so Apple Photos sorts clips chronologically) and Finder timestamps.

---

## Command-Line Tool (`imx-cli`)

```bash
# List connected Sony DVD Handycams & optical drives
./build/imx-cli drives

# Inspect disc format, SCSI track table, Sony TmpFS metadata, and virtual VIDEO_TS files
./build/imx-cli info --drive 0
./build/imx-cli info /path/to/unfinalized_disc.iso

# List all clips with recording dates, durations, video/audio formats, and sizes
./build/imx-cli list --drive 0

# Export all clips directly from an unfinalized disc to MP4 (H.264 + AAC, default Bob 50p/59.94p deinterlacing)
./build/imx-cli export --drive 0 --out ~/Movies/Handycam --format mp4

# Choose deinterlacing mode (bob | yadif | blend | off) and optional field order (auto | tff | bff)
./build/imx-cli export --drive 0 --out ~/Movies/Handycam --format mp4 --deinterlace yadif --field-order tff

# Export lossless original MPEG-2 (.mpg) or combine multiple clips into one movie
./build/imx-cli export --drive 0 --out ~/Movies/Handycam --format mpg --clips 1,2,3
./build/imx-cli export --drive 0 --out ~/Movies/Handycam --format mp4 --combine --name FamilyTrip

# Dump an unfinalized optical disc to a raw 2048-byte sector .iso backup
./build/imx-cli dump-iso --drive 0 ~/Desktop/handycam_backup.iso

# Export virtual VIDEO_TS / DVD_RTAV files directly from an unfinalized disc
./build/imx-cli export-vts --drive 0 ~/Desktop/VIDEO_TS_Backup

# Inspect any raw 2048-byte disc sector (e.g. Sony TmpFS anchor at 0x2C0)
./build/imx-cli read-sector --drive 0 0x2C0
```

Add `--recovery` to `info`, `list`, or `export` (or click **Deep Scan** in the GUI) to run the raw MPEG-2/NAV-pack recovery scanner on damaged discs whose `DVDV-TMPVMGI` or `IFO` headers are unreadable.

---

## How It Works (Architecture)

On Windows, the original Sony ImageMixer 1.5 relied on a 32-bit kernel filesystem driver (`sonypvt2.sys`) to expose unfinalized camcorder discs as virtual `VIDEO_TS` volumes. On macOS, **ImageMixerMac** replaces that entire driver stack cleanly in user space using native Apple frameworks:

| Layer | Module | macOS Implementation |
|---|---|---|
| **Raw Optical SCSI Transport** | `Sources/CMacSCSI` | `IOKit` (`IOSCSIMultimediaCommandsDevice` -> `kIOMMCDeviceUserClientTypeID` -> `GetSCSITaskDeviceInterface` -> `ObtainExclusiveAccess`), raw SCSI `READ(10)` (`0x28`), `READ DISC INFORMATION` (`0x51`), `READ TRACK INFORMATION` (`0x52`), `INQUIRY` (`0x12`), `TEST UNIT READY` (`0x00`), `DiskArbitration` unmount on busy, and live USB hot-plug notifications. Strictly read-only (never sends write/erase/finalize commands). |
| **Unfinalized Sony `TmpFS`** | `TmpFSParser.swift` | Clean-room implementation of Sony's `sonypvt2.sys` parser: `TMPVMGI-ANCP` anchor at LBA `0x2C0`/`0x2E0` -> 16-sector `DVDV-TMPVMGI` v2 (`0x0020`, up to 99 VTSes + `TMP-EXT-INFO` stills), direct `DVDV-TMPVMGI` v1 (`0x0010`) for DVD+RW, multi-track incremental DVD-R discovery via SCSI `Last Recorded Address` aligned to 16-sector DVD ECC blocks, and reverse-scan recovery (`0x6E0..0x500` / `0x4E0..0x300`) when anchors are corrupt. |
| **UDF / ISO-9660 & DVD-VR** | `UDFISOParser.swift`, `DVDVRParser.swift` | Direct sector-level ECMA-167 UDF 1.02–2.50 (+ VAT) and ISO-9660 parser, plus `DVD_RTAV/VR_MANGR.IFO` (`M_AVFIT` / `M_VOBI` / `TMAPI` / `ORG_PGCI`) + `VR_MOVIE.VRO` support for DVD-RW VR Mode discs even when macOS won't mount them. |
| **DVD-Video & Sony Metadata** | `DVDVideoParser.swift`, `BinaryHelpers.swift` | Parses `VTS_XX_0.IFO` (`VTS_PTT_SRPT`, `VTS_PGCIT`, `VTS_V_ATR`, `VTS_AST_ATRT`) and decodes Sony's per-clip VOBU `ARI_DATA` / `USRTYPE1` 40-bit packed recording dates (`+0x818` Video mode, `+0x68` VR mode). |
| **Raw MPEG-2 Recovery** | `RawRecoveryScanner.swift` | Deep sector scan for DVD Navigation Packs (`00 00 01 BA` + `00 00 01 BB` + `00 00 01 BF`) and contiguous MPEG-2 Program Streams. |
| **Timestamp Rebaser & Export** | `MPEG2Rebaser.swift`, `ClipExporter.swift` | Streaming 33-bit SCR/PTS/DTS rebaser handling cell/clip STC discontinuities, optional DVD NAV pack stripping, plus native macOS `AVFoundation` + `VideoToolbox` thumbnail generation, preview playback, and hardware-accelerated MP4/HEVC/ProRes transcoding. |
| **Native macOS GUI** | `Sources/ImageMixerApp` | SwiftUI + AppKit + AVKit app with live drive sidebar, drag-and-drop `.iso`/`.img`/`VIDEO_TS` support, clip list & thumbnail grid, built-in `AVPlayer` preview inspector, export sheet, and a Disc Diagnostics & Raw Sector Hex Viewer. |

> **Note on Sandboxing:** `ImageMixer.app` is intentionally built **unsandboxed** because macOS `SCSITaskUserClient` requires non-sandboxed access to issue raw SCSI commands to USB optical drives without root privileges.
