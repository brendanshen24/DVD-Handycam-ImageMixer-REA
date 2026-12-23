#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

BUILD_OUT="$SCRIPT_DIR/build"
APP_BUNDLE="$BUILD_OUT/ImageMixer.app"
CONTENTS="$APP_BUNDLE/Contents"
MACOS_DIR="$CONTENTS/MacOS"
RESOURCES_DIR="$CONTENTS/Resources"

UNIVERSAL=0
if [[ "${1:-}" == "--universal" ]]; then
    UNIVERSAL=1
fi

if [[ "$UNIVERSAL" -eq 1 ]]; then
    echo "==> Building UNIVERSAL (arm64 + x86_64) release binaries (ImageMixerApp & imx-cli)..."
    swift build -c release --arch arm64 --arch x86_64
    BIN_DIR="$(swift build -c release --arch arm64 --arch x86_64 --show-bin-path)"
else
    echo "==> Building release binaries (ImageMixerApp & imx-cli)..."
    swift build -c release
    BIN_DIR="$(swift build -c release --show-bin-path)"
fi

APP_BIN="$BIN_DIR/ImageMixerApp"
CLI_BIN="$BIN_DIR/imx-cli"

if [[ ! -x "$APP_BIN" ]]; then
    echo "Error: Missing compiled binary at $APP_BIN" >&2
    exit 1
fi

echo "==> Assembling $APP_BUNDLE..."
rm -rf "$APP_BUNDLE"
mkdir -p "$MACOS_DIR" "$RESOURCES_DIR"

cp "$APP_BIN" "$MACOS_DIR/ImageMixer"
chmod +x "$MACOS_DIR/ImageMixer"
cp "$CLI_BIN" "$BUILD_OUT/imx-cli"
chmod +x "$BUILD_OUT/imx-cli"

echo "==> Generating native macOS AppIcon.icns..."
ICONSET_DIR="$(mktemp -d)/AppIcon.iconset"
mkdir -p "$ICONSET_DIR"

swift - "$ICONSET_DIR" <<'SWIFT'
import Foundation
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers

let outDir = CommandLine.arguments[1]
let specs: [(String, Int)] = [
    ("icon_16x16.png", 16),
    ("icon_16x16@2x.png", 32),
    ("icon_32x32.png", 32),
    ("icon_32x32@2x.png", 64),
    ("icon_128x128.png", 128),
    ("icon_128x128@2x.png", 256),
    ("icon_256x256.png", 256),
    ("icon_256x256@2x.png", 512),
    ("icon_512x512.png", 512),
    ("icon_512x512@2x.png", 1024),
]

func renderIcon(size: Int) -> CGImage? {
    let s = CGFloat(size)
    let cs = CGColorSpaceCreateDeviceRGB()
    guard let ctx = CGContext(
        data: nil, width: size, height: size, bitsPerComponent: 8, bytesPerRow: 0,
        space: cs, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    ) else { return nil }

    // Rounded squircle background (deep Sony Handycam blue gradient)
    let pad = s * 0.08
    let rect = CGRect(x: pad, y: pad, width: s - 2 * pad, height: s - 2 * pad)
    let corner = s * 0.22
    let bgPath = CGPath(roundedRect: rect, cornerWidth: corner, cornerHeight: corner, transform: nil)
    ctx.saveGState()
    ctx.addPath(bgPath)
    ctx.clip()

    let bgColors = [
        CGColor(red: 0.07, green: 0.14, blue: 0.30, alpha: 1.0),
        CGColor(red: 0.14, green: 0.36, blue: 0.68, alpha: 1.0),
        CGColor(red: 0.05, green: 0.10, blue: 0.22, alpha: 1.0),
    ] as CFArray
    if let grad = CGGradient(colorsSpace: cs, colors: bgColors, locations: [0.0, 0.55, 1.0]) {
        ctx.drawLinearGradient(grad, start: CGPoint(x: 0, y: s), end: CGPoint(x: s, y: 0), options: [])
    }
    ctx.restoreGState()

    // Subtle border highlight
    ctx.saveGState()
    ctx.addPath(bgPath)
    ctx.setStrokeColor(CGColor(red: 1, green: 1, blue: 1, alpha: 0.22))
    ctx.setLineWidth(max(1, s * 0.012))
    ctx.strokePath()
    ctx.restoreGState()

    let center = CGPoint(x: s * 0.5, y: s * 0.5)
    let outerR = s * 0.32
    let innerR = s * 0.105

    // 8cm Mini-DVD optical disc body (metallic silver/cyan rainbow reflection)
    ctx.saveGState()
    let discPath = CGMutablePath()
    discPath.addEllipse(in: CGRect(x: center.x - outerR, y: center.y - outerR, width: outerR * 2, height: outerR * 2))
    discPath.addEllipse(in: CGRect(x: center.x - innerR, y: center.y - innerR, width: innerR * 2, height: innerR * 2))
    ctx.addPath(discPath)
    ctx.clip(using: .evenOdd)

    let discColors = [
        CGColor(red: 0.88, green: 0.93, blue: 0.98, alpha: 1.0),
        CGColor(red: 0.60, green: 0.82, blue: 0.98, alpha: 1.0),
        CGColor(red: 0.96, green: 0.98, blue: 1.00, alpha: 1.0),
        CGColor(red: 0.52, green: 0.68, blue: 0.90, alpha: 1.0),
        CGColor(red: 0.85, green: 0.91, blue: 0.97, alpha: 1.0),
    ] as CFArray
    if let dGrad = CGGradient(colorsSpace: cs, colors: discColors, locations: [0.0, 0.28, 0.52, 0.78, 1.0]) {
        ctx.drawLinearGradient(
            dGrad,
            start: CGPoint(x: center.x - outerR, y: center.y + outerR),
            end: CGPoint(x: center.x + outerR, y: center.y - outerR),
            options: []
        )
    }

    // Subtle iridescent wedge
    ctx.setFillColor(CGColor(red: 0.45, green: 0.88, blue: 1.0, alpha: 0.35))
    ctx.move(to: center)
    ctx.addArc(center: center, radius: outerR, startAngle: 0.45, endAngle: 1.05, clockwise: false)
    ctx.closePath()
    ctx.fillPath()

    ctx.setFillColor(CGColor(red: 0.75, green: 0.58, blue: 1.0, alpha: 0.25))
    ctx.move(to: center)
    ctx.addArc(center: center, radius: outerR, startAngle: 3.55, endAngle: 4.15, clockwise: false)
    ctx.closePath()
    ctx.fillPath()
    ctx.restoreGState()

    // Inner hub ring
    ctx.setStrokeColor(CGColor(red: 1, green: 1, blue: 1, alpha: 0.75))
    ctx.setLineWidth(max(1, s * 0.015))
    ctx.strokeEllipse(in: CGRect(x: center.x - innerR * 1.45, y: center.y - innerR * 1.45, width: innerR * 2.9, height: innerR * 2.9))

    // Orange/amber export badge at bottom-right (unfinalized clip export arrow)
    let badgeR = s * 0.145
    let badgeC = CGPoint(x: s * 0.73, y: s * 0.27)
    ctx.setFillColor(CGColor(red: 0.98, green: 0.52, blue: 0.10, alpha: 1.0))
    ctx.fillEllipse(in: CGRect(x: badgeC.x - badgeR, y: badgeC.y - badgeR, width: badgeR * 2, height: badgeR * 2))
    ctx.setStrokeColor(CGColor(red: 1, green: 1, blue: 1, alpha: 0.9))
    ctx.setLineWidth(max(1, s * 0.018))
    ctx.strokeEllipse(in: CGRect(x: badgeC.x - badgeR, y: badgeC.y - badgeR, width: badgeR * 2, height: badgeR * 2))

    // White play/export triangle inside badge
    ctx.setFillColor(CGColor(red: 1, green: 1, blue: 1, alpha: 1.0))
    let tri = CGMutablePath()
    tri.move(to: CGPoint(x: badgeC.x - badgeR * 0.30, y: badgeC.y + badgeR * 0.42))
    tri.addLine(to: CGPoint(x: badgeC.x + badgeR * 0.45, y: badgeC.y))
    tri.addLine(to: CGPoint(x: badgeC.x - badgeR * 0.30, y: badgeC.y - badgeR * 0.42))
    tri.closeSubpath()
    ctx.addPath(tri)
    ctx.fillPath()

    return ctx.makeImage()
}

for (name, px) in specs {
    if let img = renderIcon(size: px) {
        let url = URL(fileURLWithPath: outDir).appendingPathComponent(name)
        if let dest = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil) {
            CGImageDestinationAddImage(dest, img, nil)
            CGImageDestinationFinalize(dest)
        }
    }
}
SWIFT

iconutil -c icns "$ICONSET_DIR" -o "$RESOURCES_DIR/AppIcon.icns"
rm -rf "$(dirname "$ICONSET_DIR")"

echo "==> Writing Contents/Info.plist (unsandboxed for IOKit SCSI optical access)..."
cat > "$CONTENTS/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleExecutable</key>
    <string>ImageMixer</string>
    <key>CFBundleIconFile</key>
    <string>AppIcon</string>
    <key>CFBundleIdentifier</key>
    <string>com.imagemixer.mac</string>
    <key>CFBundleInfoDictionaryVersion</key>
    <string>6.0</string>
    <key>CFBundleName</key>
    <string>ImageMixer</string>
    <key>CFBundleDisplayName</key>
    <string>ImageMixer for Sony DVD Handycam</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>1.5.7</string>
    <key>CFBundleVersion</key>
    <string>1</string>
    <key>LSMinimumSystemVersion</key>
    <string>14.0</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>NSPrincipalClass</key>
    <string>NSApplication</string>
    <key>CFBundleDocumentTypes</key>
    <array>
        <dict>
            <key>CFBundleTypeName</key>
            <string>DVD Disc Image</string>
            <key>CFBundleTypeRole</key>
            <string>Viewer</string>
            <key>LSHandlerRank</key>
            <string>Alternate</string>
            <key>CFBundleTypeExtensions</key>
            <array>
                <string>iso</string>
                <string>img</string>
                <string>bin</string>
                <string>cdr</string>
            </array>
        </dict>
    </array>
</dict>
</plist>
PLIST

echo "==> Ad-hoc code signing $APP_BUNDLE..."
codesign --force --deep --sign - "$APP_BUNDLE"

echo ""
echo "Build complete!"
echo "  App bundle: $APP_BUNDLE"
echo "  CLI binary: $BUILD_OUT/imx-cli"
echo ""
echo "Launch with: open \"$APP_BUNDLE\""
SWIFT_DONE=1
