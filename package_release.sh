#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
VERSION="${1:-1.5.7}"
DIST_DIR="$REPO_ROOT/dist/v${VERSION}"
STAGE_DIR="$(mktemp -d)"
trap 'rm -rf "$STAGE_DIR"' EXIT

echo "================================================================"
echo " Packaging ImageMixer for Sony DVD Handycam v${VERSION} (PC + Mac)"
echo "================================================================"

mkdir -p "$DIST_DIR"

# ------------------------------------------------------------------
# 1. Build Universal macOS release (arm64 + x86_64)
# ------------------------------------------------------------------
echo ""
echo "==> [1/4] Building macOS Universal binary (arm64 + x86_64)..."
"$REPO_ROOT/ImageMixerMac/build_app.sh" --universal

MAC_APP="$REPO_ROOT/ImageMixerMac/build/ImageMixer.app"
MAC_CLI="$REPO_ROOT/ImageMixerMac/build/imx-cli"

echo "==> Verifying macOS universal architectures & code signature..."
lipo -info "$MAC_APP/Contents/MacOS/ImageMixer"
lipo -info "$MAC_CLI"
codesign --verify --deep --strict "$MAC_APP"

# ------------------------------------------------------------------
# 2. Package macOS DMG & ZIP
# ------------------------------------------------------------------
echo ""
echo "==> [2/4] Packaging macOS Universal DMG and ZIP..."
MAC_STAGE="$STAGE_DIR/ImageMixer-macOS"
mkdir -p "$MAC_STAGE"
cp -R "$MAC_APP" "$MAC_STAGE/ImageMixer.app"
cp "$MAC_CLI" "$MAC_STAGE/imx-cli"
cp "$REPO_ROOT/ImageMixerMac/README.md" "$MAC_STAGE/README.md"
ln -s /Applications "$MAC_STAGE/Applications"

MAC_DMG="$DIST_DIR/ImageMixer-v${VERSION}-macOS-universal.dmg"
rm -f "$MAC_DMG"
hdiutil create \
    -volname "ImageMixer ${VERSION}" \
    -srcfolder "$MAC_STAGE" \
    -ov \
    -format UDZO \
    -imagekey zlib-level=9 \
    "$MAC_DMG"

# For ZIP, omit the /Applications symlink so unzipping into Downloads is clean
rm -f "$MAC_STAGE/Applications"
MAC_ZIP="$DIST_DIR/ImageMixer-v${VERSION}-macOS-universal.zip"
rm -f "$MAC_ZIP"
ditto -c -k --sequesterRsrc --keepParent "$MAC_STAGE" "$MAC_ZIP"

# ------------------------------------------------------------------
# 3. Package Windows 10/11 Portable ZIP
# ------------------------------------------------------------------
echo ""
echo "==> [3/4] Packaging Windows 10/11 Portable ZIP..."
WIN_SRC="$REPO_ROOT/ImageMixerWin11"
if [[ ! -f "$WIN_SRC/ImageMixerWin11.exe" || ! -d "$WIN_SRC/app" ]]; then
    echo "Error: Missing Windows runtime files in $WIN_SRC" >&2
    exit 1
fi

WIN_STAGE="$STAGE_DIR/ImageMixer-Windows-Portable"
mkdir -p "$WIN_STAGE"
cp "$WIN_SRC/ImageMixerWin11.exe" "$WIN_STAGE/"
cp -R "$WIN_SRC/app" "$WIN_STAGE/app"
cp "$REPO_ROOT/README.md" "$WIN_STAGE/README.md"
cp "$REPO_ROOT/FINDINGS.md" "$WIN_STAGE/FINDINGS.md"

# Remove any macOS metadata files from Windows staging tree
find "$WIN_STAGE" \( -name ".DS_Store" -o -name "._*" \) -delete

WIN_ZIP="$DIST_DIR/ImageMixer-v${VERSION}-Windows-Portable.zip"
rm -f "$WIN_ZIP"
(cd "$STAGE_DIR" && zip -r -q -9 "$WIN_ZIP" "ImageMixer-Windows-Portable")

# ------------------------------------------------------------------
# 4. Generate SHA-256 Checksums & Release Notes
# ------------------------------------------------------------------
echo ""
echo "==> [4/4] Generating SHA256SUMS.txt & RELEASE_NOTES.md..."
(
    cd "$DIST_DIR"
    shasum -a 256 \
        "ImageMixer-v${VERSION}-macOS-universal.dmg" \
        "ImageMixer-v${VERSION}-macOS-universal.zip" \
        "ImageMixer-v${VERSION}-Windows-Portable.zip" \
        > SHA256SUMS.txt
)

cat > "$DIST_DIR/RELEASE_NOTES.md" <<NOTES
# ImageMixer for Sony DVD Handycam — v${VERSION} (Windows 10/11 & macOS)

Export video clips directly from **unfinalized 8 cm DVD-R, DVD-RW, and DVD+RW** Sony DVD Handycam discs on modern **macOS** and **Windows 10/11** — **without finalizing the disc**, without XP kernel drivers, and without administrator privileges.

---

## Downloads

| Platform | Package | Requirements |
|---|---|---|
| **macOS (Recommended)** | \`ImageMixer-v${VERSION}-macOS-universal.dmg\` | macOS 14+ (Universal: Apple Silicon & Intel) |
| **macOS (ZIP Archive)** | \`ImageMixer-v${VERSION}-macOS-universal.zip\` | macOS 14+ (Universal: Apple Silicon & Intel) |
| **Windows 10 / 11 (PC)** | \`ImageMixer-v${VERSION}-Windows-Portable.zip\` | Windows 10 or Windows 11 (x86/x64, portable — no install) |

---

## macOS Highlights (Native Port)

- **Zero external dependencies**: Uses built-in macOS \`IOKit\`, \`DiskArbitration\`, \`AVFoundation\`, and \`VideoToolbox\` (no Homebrew, no \`ffmpeg\`, no kexts, no \`sudo\`).
- **Unfinalized Disc Reading**: Reads Sony \`TmpFS\` v1/v2 (DVD-RW / DVD+RW), incremental multi-track DVD-R, UDF 1.02–2.50 (+ VAT) / DVD-VR (\`VR_MANGR.IFO\`), finalized DVD-Video, raw \`.iso\`/\`.img\` images, and Deep MPEG-2 Recovery scans directly over raw SCSI.
- **Built-in Deinterlacing Options** (for MP4 / HEVC / ProRes conversion exports):
  - **Bob 2× Frame Rate (50p / 59.94p)** — Motion-adaptive YADIF field doubling for silky-smooth camcorder motion (default)
  - **Motion-Adaptive YADIF (25p / 29.97p)** — Preserves full static vertical sharpness while removing combing
  - **Field Blend (25p / 29.97p)** — Soft film-like deinterlacing
  - **Off** — Keep original interlaced scanlines
  - Selectable **Field Order** (Auto/TFF Sony Handycam default, TFF, or BFF)
- **Export Formats**: MP4 (H.264 + AAC), MP4 (HEVC + AAC), QuickTime MOV (Apple ProRes 422), Lossless MPEG-2 (\`.mpg\` with rebased \`00:00:00\` timestamps), raw \`.iso\` disc backup, and raw \`VIDEO_TS\` / \`DVD_RTAV\` folder export.
- **Original Recording Timestamps**: Extracts Sony \`ARI_DATA\` / \`USRTYPE1\` dates from each clip's VOBU and preserves them in Apple Photos metadata and Finder dates.
- **Companion CLI (\`imx-cli\`)**: Full scriptable drive inspection, listing, exporting, and raw sector hex viewer included.

> **macOS Unfinalized Disc Tip:** If macOS shows *"The disk you attached was not readable by this computer"*, always click **Ignore** (never Initialize!), then open **ImageMixer.app** and click **Load Disc**.
>
> **macOS First Launch (Ad-Hoc Signed):** Because the app is ad-hoc signed, if Gatekeeper blocks first launch, right-click **ImageMixer.app** → **Open** (or run \`xattr -dr com.apple.quarantine /Applications/ImageMixer.app\`).

---

## Windows 10 / 11 Highlights (Portable Port)

- Extract \`ImageMixer-v${VERSION}-Windows-Portable.zip\` anywhere and run **\`ImageMixerWin11.exe\`**.
- Automatically registers the bundled DirectShow filters per-user in \`HKCU\` (no admin elevation required).
- Includes user-mode \`ImxCompat.dll\` (\`\\\\.\\DdxN\` / \`TmpFS\` / Sony IOCTL virtualization) and \`wnaspi32.dll\` (ASPI-over-SPTI) so Sony DVD Handycams (\`SONY DDX-A1000\`) work on modern 64-bit Windows without the legacy XP \`sonypvt2.sys\` kernel driver.

---

## Checksums (\`SHA256SUMS.txt\`)

\`\`\`
$(cat "$DIST_DIR/SHA256SUMS.txt")
\`\`\`
NOTES

echo ""
echo "================================================================"
echo " Release v${VERSION} packaged in: $DIST_DIR"
echo "================================================================"
ls -lh "$DIST_DIR"
echo ""
cat "$DIST_DIR/SHA256SUMS.txt"
