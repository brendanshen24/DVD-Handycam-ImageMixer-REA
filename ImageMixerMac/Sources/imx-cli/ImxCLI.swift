import Foundation
import ImageMixerCore

@main
struct ImxCLI {
    static func main() async {
        let args = Array(CommandLine.arguments.dropFirst())
        guard let cmd = args.first else {
            printUsage()
            exit(0)
        }

        let rest = Array(args.dropFirst())
        do {
            switch cmd {
            case "drives":
                cmdDrives()
            case "info":
                try cmdInfo(rest)
            case "list":
                try cmdList(rest)
            case "export":
                try await cmdExport(rest)
            case "dump-iso":
                try cmdDumpISO(rest)
            case "export-vts":
                try cmdExportVTS(rest)
            case "read-sector":
                try cmdReadSector(rest)
            case "-h", "--help", "help":
                printUsage()
            default:
                fputs("Unknown command: \(cmd)\n\n", stderr)
                printUsage()
                exit(1)
            }
        } catch {
            fputs("Error: \(error.localizedDescription)\n", stderr)
            exit(1)
        }
    }

    // MARK: - Commands

    private static func cmdDrives() {
        let drives = OpticalDriveManager.discoverDrives()
        if drives.isEmpty {
            print("No optical drives or Sony DVD Handycams detected.")
            return
        }
        print("Detected Optical Drives (\(drives.count)):")
        for (i, d) in drives.enumerated() {
            let tag = d.isSonyHandycam ? "[SONY HANDYCAM]" : "[OPTICAL DRIVE]"
            let media = d.hasMedia ? "Disc Inserted" : "No Disc"
            print("  [\(i)] \(tag) \(d.displayName) — \(media)")
            var details: [String] = []
            details.append("Vendor=\(d.vendor) Product=\(d.product) Rev=\(d.revision)")
            if d.usbVendorID != 0 {
                details.append(String(format: "USB=%04X:%04X", d.usbVendorID, d.usbProductID))
            }
            if !d.bsdName.isEmpty { details.append("BSD=/dev/\(d.bsdName)") }
            if !d.mountPath.isEmpty { details.append("Mount=\(d.mountPath)") }
            print("      \(details.joined(separator: " | "))")
        }
    }

    private static func cmdInfo(_ args: [String]) throws {
        let (session, _) = try openSourceFromArgs(args)
        defer { session.close() }

        let d = session.diagnostics
        print("Source:       \(session.sourceTitle)")
        print("Format:       \(session.format.rawValue)")
        print("Clips Found:  \(session.clips.count)")
        if !d.scsiVendor.isEmpty || !d.scsiProduct.isEmpty {
            print("SCSI Inquiry: \(d.scsiVendor) \(d.scsiProduct) (Rev \(d.scsiRevision))")
        }
        if let ms = d.mediaStatus {
            print("Media Status: \(ms.statusDescription) (code=\(ms.discStatusCode), session=\(ms.lastSessionState), erasable=\(ms.erasable))")
            print("Track Range:  \(ms.firstTrack)..\(ms.lastTrack), totalSectors=\(ms.totalSectors)")
        }
        if let ver = d.tmpFSVersion {
            print(String(format: "Sony TmpFS:   v0x%04X  anchorLBA=%@  vmgiLBA=%@",
                         ver,
                         d.tmpFSAnchorLBA.map { String(format: "0x%X", $0) } ?? "direct",
                         d.tmpFSVmgiLBA.map { String(format: "0x%X", $0) } ?? "-"))
        }
        if !d.tracks.isEmpty {
            print("\nTracks (\(d.tracks.count)):")
            for t in d.tracks {
                print(String(format: "  Track %02d (Ses %d): start=0x%06X size=%u lra=%@ nwa=%@%@",
                             t.trackNumber, t.sessionNumber, t.trackStartAddress, t.trackSize,
                             t.lraValid ? String(format: "0x%06X", t.lastRecordedAddress) : "n/a",
                             t.nwaValid ? String(format: "0x%06X", t.nextWritableAddress) : "n/a",
                             t.isBlank ? " [BLANK]" : ""))
            }
        }
        if !d.virtualFiles.isEmpty {
            print("\nVirtual Files (\(d.virtualFiles.count)):")
            for vf in d.virtualFiles {
                if vf.isDirectory {
                    print("  [DIR]  \(vf.path)")
                } else {
                    print("  [FILE] \(pad(vf.path, 28)) LBA=\(String(format: "0x%06X", vf.startLBA))  size=\(vf.sizeBytes) bytes")
                }
            }
        }
        if !d.notes.isEmpty {
            print("\nParser Notes:")
            for n in d.notes { print("  • \(n)") }
        }
    }

    private static func cmdList(_ args: [String]) throws {
        let (session, _) = try openSourceFromArgs(args)
        defer { session.close() }

        print("\(session.sourceTitle) — \(session.format.rawValue) (\(session.clips.count) clip(s))\n")
        print("\(pad("#", 4)) \(pad("Date / Time", 23)) \(pad("Length", 12)) \(pad("Video", 17)) \(pad("Audio", 19)) Size")
        print(String(repeating: "-", count: 88))
        for clip in session.clips {
            print("\(pad("\(clip.index)", 4)) \(pad(clip.formattedDate, 23)) \(pad(clip.timecodeString, 12)) \(pad("\(clip.video.resolutionText) \(clip.video.standard) \(clip.video.aspectRatio)", 17)) \(pad(clip.audio.summary, 19)) \(clip.formattedSize)")
        }
    }

    private static func cmdExport(_ args: [String]) async throws {
        let (session, remaining) = try openSourceFromArgs(args)
        defer { session.close() }

        var outDirPath: String?
        var formatStr = "mp4"
        var deintStr = "bob"
        var fieldOrderStr = "auto"
        var clipIndices: Set<Int>?
        var combine = false
        var combinedName = "Handycam_Export"
        var stripNav = false
        var noRebase = false
        var noDate = false

        var i = 0
        while i < remaining.count {
            let arg = remaining[i]
            switch arg {
            case "--out", "-o":
                i += 1
                guard i < remaining.count else { throw ImageMixerError.exportFailed("Missing value for --out") }
                outDirPath = remaining[i]
            case "--format", "-f":
                i += 1
                guard i < remaining.count else { throw ImageMixerError.exportFailed("Missing value for --format") }
                formatStr = remaining[i].lowercased()
            case "--deinterlace", "-d":
                i += 1
                guard i < remaining.count else { throw ImageMixerError.exportFailed("Missing value for --deinterlace") }
                deintStr = remaining[i].lowercased()
            case "--field-order":
                i += 1
                guard i < remaining.count else { throw ImageMixerError.exportFailed("Missing value for --field-order") }
                fieldOrderStr = remaining[i].lowercased()
            case "--clips", "-c":
                i += 1
                guard i < remaining.count else { throw ImageMixerError.exportFailed("Missing value for --clips") }
                let nums = remaining[i].split(separator: ",").compactMap { Int($0.trimmingCharacters(in: .whitespaces)) }
                clipIndices = Set(nums)
            case "--combine":
                combine = true
            case "--name":
                i += 1
                guard i < remaining.count else { throw ImageMixerError.exportFailed("Missing value for --name") }
                combinedName = remaining[i]
            case "--strip-nav":
                stripNav = true
            case "--no-rebase":
                noRebase = true
            case "--no-date":
                noDate = true
            default:
                throw ImageMixerError.exportFailed("Unknown option: \(arg)")
            }
            i += 1
        }

        guard let outPath = outDirPath else {
            throw ImageMixerError.exportFailed("Please specify an output directory with --out <dir>.")
        }

        let format: ExportFormat
        switch formatStr {
        case "mp4", "h264": format = .mp4H264
        case "hevc", "h265": format = .mp4HEVC
        case "mov", "prores": format = .movProRes
        case "mpg", "mpeg2", "lossless": format = .losslessMPEG2
        default:
            throw ImageMixerError.exportFailed("Unsupported --format '\(formatStr)'. Use: mp4, hevc, mov, mpg")
        }

        let deinterlaceMode: DeinterlaceMode
        switch deintStr {
        case "bob", "bob2x", "2x", "50p", "60p": deinterlaceMode = .bobDoubleRate
        case "yadif", "adaptive", "1x":          deinterlaceMode = .yadif
        case "blend":                            deinterlaceMode = .blend
        case "off", "none":                      deinterlaceMode = .off
        default:
            throw ImageMixerError.exportFailed("Unsupported --deinterlace '\(deintStr)'. Use: bob, yadif, blend, off")
        }

        let fieldOrder: FieldOrder
        switch fieldOrderStr {
        case "auto":         fieldOrder = .auto
        case "tff", "top":   fieldOrder = .topFieldFirst
        case "bff", "bottom": fieldOrder = .bottomFieldFirst
        default:
            throw ImageMixerError.exportFailed("Unsupported --field-order '\(fieldOrderStr)'. Use: auto, tff, bff")
        }

        let targetClips: [HandycamClip]
        if let wanted = clipIndices {
            targetClips = session.clips.filter { wanted.contains($0.index) }
        } else {
            targetClips = session.clips
        }
        guard !targetClips.isEmpty else {
            throw ImageMixerError.exportFailed("No matching clips selected for export.")
        }

        let options = ExportOptions(
            format: format,
            deinterlaceMode: deinterlaceMode,
            fieldOrder: fieldOrder,
            rebaseTimestamps: !noRebase,
            stripNavPacks: stripNav,
            combineIntoSingleFile: combine,
            combinedFileName: combinedName,
            preserveRecordingDate: !noDate
        )

        let deintDesc = (format == .losslessMPEG2) ? "" : " [deinterlace: \(deinterlaceMode.shortName)]"
        print("Exporting \(targetClips.count) clip(s) as \(format.shortName)\(deintDesc) -> \(outPath)")
        let progressState = ProgressThrottle()
        let urls = try await ClipExporter.exportClips(
            session: session,
            clips: targetClips,
            destinationDirectory: URL(fileURLWithPath: outPath),
            options: options,
            onProgress: { prog in
                let pct = Int(prog.overallFraction * 100)
                if progressState.shouldPrint(percent: pct, stage: prog.stage, clip: prog.currentClipIndex) {
                    fputs("\r[\(pct)%] \(prog.stage): \(prog.currentClipTitle) (\(prog.currentClipIndex)/\(prog.totalClips))   ", stderr)
                    fflush(stderr)
                }
            }
        )
        fputs("\n", stderr)
        print("Done! Created \(urls.count) file(s):")
        for u in urls {
            print("  \(u.path)")
        }
    }

    private static func cmdDumpISO(_ args: [String]) throws {
        let (session, remaining) = try openSourceFromArgs(args)
        defer { session.close() }

        guard let outPath = remaining.first else {
            throw ImageMixerError.exportFailed("Specify output .iso path: imx-cli dump-iso --drive 0 output.iso")
        }

        let dest = URL(fileURLWithPath: outPath)
        let res = try ClipExporter.exportDiscImage(
            session: session,
            to: dest,
            onProgress: { done, total in
                let pct = Int((Double(done) / Double(max(1, total))) * 100)
                fputs("\rDumping disc sectors: \(pct)% (\(done / (1024 * 1024)) / \(total / (1024 * 1024)) MB)   ", stderr)
                fflush(stderr)
            }
        )
        fputs("\n", stderr)
        print("Saved \(res.totalSectors) sectors to \(res.outputURL.path) (unreadable zero-filled: \(res.unreadableSectors))")
    }

    private static func cmdExportVTS(_ args: [String]) throws {
        let (session, remaining) = try openSourceFromArgs(args)
        defer { session.close() }

        guard let outPath = remaining.first else {
            throw ImageMixerError.exportFailed("Specify output directory: imx-cli export-vts <source> <out-dir>")
        }
        let files = try ClipExporter.exportVirtualFiles(
            session: session,
            to: URL(fileURLWithPath: outPath),
            onProgress: { name, frac in
                fputs("\r[\(Int(frac * 100))%] Copying \(name)   ", stderr)
                fflush(stderr)
            }
        )
        fputs("\n", stderr)
        print("Exported \(files.count) raw disc file(s) to \(outPath)")
    }

    private static func cmdReadSector(_ args: [String]) throws {
        let (session, remaining) = try openSourceFromArgs(args)
        defer { session.close() }

        guard let lbaStr = remaining.first else {
            throw ImageMixerError.exportFailed("Specify LBA: imx-cli read-sector <source> 0x2C0")
        }
        guard let reader = session.sectorReader else {
            throw ImageMixerError.exportFailed("Source is not sector-backed.")
        }
        let lba: UInt32?
        if lbaStr.lowercased().hasPrefix("0x") {
            lba = UInt32(lbaStr.dropFirst(2), radix: 16)
        } else {
            lba = UInt32(lbaStr, radix: 10)
        }
        guard let targetLBA = lba else {
            throw ImageMixerError.exportFailed("Invalid LBA: \(lbaStr)")
        }
        let sec = try reader.readSector(lba: targetLBA)
        let bytes = [UInt8](sec)
        print(String(format: "Sector LBA 0x%06X (%u):", targetLBA, targetLBA))
        for row in stride(from: 0, to: bytes.count, by: 16) {
            var hex = ""
            var asc = ""
            for i in row..<min(row + 16, bytes.count) {
                hex += String(format: "%02X ", bytes[i])
                if i - row == 7 { hex += " " }
                asc += (bytes[i] >= 32 && bytes[i] <= 126) ? String(UnicodeScalar(bytes[i])) : "."
            }
            print("\(String(format: "%04X", row)): \(pad(hex, 50)) |\(asc)|")
        }
    }

    private static func pad(_ s: String, _ width: Int) -> String {
        if s.count >= width { return s }
        return s + String(repeating: " ", count: width - s.count)
    }

    private final class ProgressThrottle: @unchecked Sendable {
        private let lock = NSLock()
        private var lastPct = -1
        private var lastStage = ""
        private var lastClip = -1

        func shouldPrint(percent: Int, stage: String, clip: Int) -> Bool {
            lock.lock()
            defer { lock.unlock() }
            if percent != lastPct || stage != lastStage || clip != lastClip {
                lastPct = percent
                lastStage = stage
                lastClip = clip
                return true
            }
            return false
        }
    }

    // MARK: - Source Parsing (`--drive <idx>` or `<path>`, plus optional `--recovery`)

    private static func openSourceFromArgs(_ args: [String]) throws -> (HandycamDiscSession, [String]) {
        var remaining = args
        var recovery = false
        if let idx = remaining.firstIndex(of: "--recovery") {
            recovery = true
            remaining.remove(at: idx)
        }

        if remaining.first == "--drive" {
            guard remaining.count >= 2, let driveIdx = Int(remaining[1]) else {
                throw ImageMixerError.deviceOpenFailed("Expected drive index after --drive (run `imx-cli drives` first).")
            }
            let drives = OpticalDriveManager.discoverDrives()
            guard driveIdx >= 0 && driveIdx < drives.count else {
                throw ImageMixerError.deviceOpenFailed("Drive index \(driveIdx) out of range (\(drives.count) drive(s) found).")
            }
            let sess = try HandycamDiscSession.openDrive(
                drives[driveIdx],
                forceRawSCSI: recovery,
                allowRawRecoveryScan: recovery
            )
            return (sess, Array(remaining.dropFirst(2)))
        }

        guard let path = remaining.first else {
            throw ImageMixerError.deviceOpenFailed("Missing source. Pass `--drive <index>` or a path to an `.iso`/`.img` file or `VIDEO_TS` folder.")
        }
        let url = URL(fileURLWithPath: path)
        var isDir: ObjCBool = false
        guard FileManager.default.fileExists(atPath: url.path, isDirectory: &isDir) else {
            throw ImageMixerError.fileNotFound(url.path)
        }
        let sess: HandycamDiscSession
        if isDir.boolValue {
            sess = try HandycamDiscSession.openFolder(url: url)
        } else {
            sess = try HandycamDiscSession.openImage(url: url, allowRawRecoveryScan: recovery)
        }
        return (sess, Array(remaining.dropFirst()))
    }

    private static func printUsage() {
        print("""
        imx-cli — Sony DVD Handycam Unfinalized Disc Exporter for macOS

        USAGE:
          imx-cli drives
              List connected Sony DVD Handycams & optical drives via macOS IOKit.

          imx-cli info <source> [--recovery]
              Show disc format, SCSI track table, Sony TmpFS headers, and virtual files.

          imx-cli list <source> [--recovery]
              List all video clips with Sony recording timestamps, durations, and formats.

          imx-cli export <source> --out <dir> [options]
              Export clips from an unfinalized or finalized disc without finalizing.
              Options:
                --format <fmt>        mp4 (default, H.264+AAC), hevc, mov (ProRes), mpg (lossless)
                --deinterlace <mode>  bob (default, 50p/59.94p), yadif (25p/29.97p), blend, off
                --field-order <ord>   auto (default TFF), tff, bff
                --clips 1,2,3         Export only specific 1-based clip numbers
                --combine             Merge selected clips into one continuous movie file
                --name <stem>         Filename stem when using --combine
                --strip-nav           Strip DVD PCI/DSI NAV packs in lossless .mpg mode
                --no-rebase           Keep raw disc SCR/PTS/DTS timestamps
                --no-date             Do not apply Sony recording date metadata
                --recovery            Enable raw MPEG-2 recovery scan if TmpFS/IFO is corrupt

          imx-cli dump-iso <source> <output.iso>
              Dump raw 2048-byte disc sectors directly to an .iso image file.

          imx-cli export-vts <source> <output-dir>
              Copy raw virtual VIDEO_TS / DVD_RTAV files from an unfinalized disc.

          imx-cli read-sector <source> <lba>
              Hex-dump any 2048-byte sector (e.g. 0x2C0, 0x300).

        SOURCE:
          --drive <index>        Live macOS optical drive (index from `imx-cli drives`)
          /path/to/disc.iso      Raw disc image (.iso / .img / .bin)
          /path/to/VIDEO_TS      Local folder or mounted DVD volume
        """)
    }
}
