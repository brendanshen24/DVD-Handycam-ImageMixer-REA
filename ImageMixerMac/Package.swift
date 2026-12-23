// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ImageMixerMac",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .library(name: "ImageMixerCore", targets: ["ImageMixerCore"]),
        .executable(name: "ImageMixerApp", targets: ["ImageMixerApp"]),
        .executable(name: "imx-cli", targets: ["imx-cli"]),
    ],
    targets: [
        .target(
            name: "CMacSCSI",
            path: "Sources/CMacSCSI",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("IOKit"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("DiskArbitration"),
            ]
        ),
        .target(
            name: "ImageMixerCore",
            dependencies: ["CMacSCSI"],
            path: "Sources/ImageMixerCore",
            linkerSettings: [
                .linkedFramework("IOKit"),
                .linkedFramework("DiskArbitration"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("VideoToolbox"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("ImageIO"),
            ]
        ),
        .executableTarget(
            name: "ImageMixerApp",
            dependencies: ["ImageMixerCore"],
            path: "Sources/ImageMixerApp",
            linkerSettings: [
                .linkedFramework("AppKit"),
                .linkedFramework("SwiftUI"),
                .linkedFramework("AVKit"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("UniformTypeIdentifiers"),
            ]
        ),
        .executableTarget(
            name: "imx-cli",
            dependencies: ["ImageMixerCore"],
            path: "Sources/imx-cli"
        ),
        .testTarget(
            name: "ImageMixerCoreTests",
            dependencies: ["ImageMixerCore"],
            path: "Tests/ImageMixerCoreTests"
        ),
    ]
)
