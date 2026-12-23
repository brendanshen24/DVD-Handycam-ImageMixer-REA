import Foundation
import AVFoundation
import CoreGraphics
import CoreMedia

// MARK: - Native macOS Thumbnail Generator (AVFoundation + VideoToolbox MPEG-2)

public enum ThumbnailGenerator {
    /// Extracts a native `CGImage` thumbnail from a Handycam clip's leading VOBU using built-in
    /// macOS MPEG-2 decoding (`AVURLAsset` + `AVAssetImageGenerator`).
    public static func generateThumbnail(
        session: HandycamDiscSession,
        clip: HandycamClip,
        maxSize: CGSize = CGSize(width: 320, height: 240)
    ) async -> CGImage? {
        // Read 96 sectors (192 KB = ~1 GOP) first to minimize optical drive seeks; fall back to 256 if needed
        for sectorBudget in [96, 256] {
            if Task.isCancelled { return nil }
            if let img = await decodeLeadThumbnail(session: session, clip: clip, maxSectors: sectorBudget, maxSize: maxSize) {
                return img
            }
            if clip.totalSectors <= UInt64(sectorBudget) { break }
        }
        return nil
    }

    private static func decodeLeadThumbnail(
        session: HandycamDiscSession,
        clip: HandycamClip,
        maxSectors: Int,
        maxSize: CGSize
    ) async -> CGImage? {
        do {
            let lead = try session.readClipLeadSample(clip, maxSectors: maxSectors)
            guard !lead.isEmpty else { return nil }

            let rebaser = MPEG2Rebaser(rebaseTimestamps: true, stripNavPacks: true)
            var clean = rebaser.process(lead)
            clean.append(rebaser.finish())
            let payload = clean.count >= 2048 ? clean : lead

            let tmpURL = FileManager.default.temporaryDirectory
                .appendingPathComponent("imx_thumb_\(UUID().uuidString).mpg")
            try payload.write(to: tmpURL, options: .atomic)
            defer { try? FileManager.default.removeItem(at: tmpURL) }

            let asset = AVURLAsset(url: tmpURL)
            let gen = AVAssetImageGenerator(asset: asset)
            gen.appliesPreferredTrackTransform = true
            gen.maximumSize = maxSize
            gen.requestedTimeToleranceBefore = .positiveInfinity
            gen.requestedTimeToleranceAfter = .positiveInfinity

            let times: [CMTime] = [
                CMTime(seconds: 0.25, preferredTimescale: 600),
                .zero
            ]
            for t in times {
                if let result = try? await gen.image(at: t) {
                    return result.image
                }
            }
            return nil
        } catch {
            return nil
        }
    }
}

// MARK: - Disc Dump Result

public struct DiscDumpResult: Sendable {
    public let outputURL: URL
    public let totalSectors: UInt32
    public let unreadableSectors: Int
}

// MARK: - Clip & Disc Exporter

public enum ClipExporter {

    /// Exports one or more clips from a `HandycamDiscSession` to `destinationDirectory`.
    /// Supports Lossless `.mpg` (zero re-encoding) and native macOS hardware-accelerated
    /// `.mp4` (H.264 / HEVC + AAC) and `.mov` (Apple ProRes 422) via `AVAssetExportSession`.
    public static func exportClips(
        session: HandycamDiscSession,
        clips: [HandycamClip],
        destinationDirectory: URL,
        options: ExportOptions,
        onProgress: @escaping @Sendable (ExportProgress) -> Void,
        isCancelled: @escaping @Sendable () -> Bool = { false }
    ) async throws -> [URL] {
        guard !clips.isEmpty else { return [] }
        try FileManager.default.createDirectory(at: destinationDirectory, withIntermediateDirectories: true)

        if options.combineIntoSingleFile {
            let outURL = try await exportCombined(
                session: session,
                clips: clips,
                destinationDirectory: destinationDirectory,
                options: options,
                onProgress: onProgress,
                isCancelled: isCancelled
            )
            return [outURL]
        }

        let grandTotalBytes = max(1, clips.reduce(UInt64(0)) { $0 + $1.totalBytes })
        var completedBytes: UInt64 = 0
        var outputs: [URL] = []

        for (idx, clip) in clips.enumerated() {
            if isCancelled() { throw ImageMixerError.cancelled }

            let baseName = clip.suggestedFilename(extension: options.format.fileExtension)
            let destURL = uniqueDestinationURL(directory: destinationDirectory, filename: baseName)
            let clipBytes = max(1, clip.totalBytes)
            let clipWeight = Double(clipBytes) / Double(grandTotalBytes)
            let bytesBeforeClip = completedBytes
            let baseOverall = Double(bytesBeforeClip) / Double(grandTotalBytes)

            if options.format == .losslessMPEG2 {
                try streamClipsToMPEG2(
                    session: session,
                    clips: [clip],
                    outputURL: destURL,
                    rebaseTimestamps: options.rebaseTimestamps,
                    stripNavPacks: options.stripNavPacks,
                    isCancelled: isCancelled
                ) { processed, total in
                    let frac = min(1.0, Double(processed) / Double(max(1, total)))
                    onProgress(ExportProgress(
                        currentClipIndex: idx + 1,
                        totalClips: clips.count,
                        currentClipTitle: clip.title,
                        stage: "Extracting MPEG-2 from disc",
                        clipFraction: frac,
                        overallFraction: min(1.0, baseOverall + frac * clipWeight),
                        bytesProcessed: bytesBeforeClip + processed,
                        bytesTotal: grandTotalBytes
                    ))
                }
            } else {
                let tmpMPG = FileManager.default.temporaryDirectory
                    .appendingPathComponent("imx_stage_\(UUID().uuidString).mpg")
                defer { try? FileManager.default.removeItem(at: tmpMPG) }

                // Stage 1: Extract & rebase MPEG-2 from optical disc (0%..35% of clip)
                try streamClipsToMPEG2(
                    session: session,
                    clips: [clip],
                    outputURL: tmpMPG,
                    rebaseTimestamps: options.rebaseTimestamps,
                    stripNavPacks: true,
                    isCancelled: isCancelled
                ) { processed, total in
                    let extractFrac = min(1.0, Double(processed) / Double(max(1, total)))
                    let clipFrac = extractFrac * 0.35
                    onProgress(ExportProgress(
                        currentClipIndex: idx + 1,
                        totalClips: clips.count,
                        currentClipTitle: clip.title,
                        stage: "Reading disc sectors",
                        clipFraction: clipFrac,
                        overallFraction: min(1.0, baseOverall + clipFrac * clipWeight),
                        bytesProcessed: bytesBeforeClip + processed,
                        bytesTotal: grandTotalBytes
                    ))
                }

                // Stage 2: Native macOS AVFoundation hardware transcode + optional deinterlacing (35%..100% of clip)
                try await transcodeMPEG2(
                    sourceURL: tmpMPG,
                    destinationURL: destURL,
                    format: options.format,
                    deinterlaceMode: options.deinterlaceMode,
                    fieldOrder: options.fieldOrder,
                    creationDate: options.preserveRecordingDate ? clip.recordedAt : nil,
                    isCancelled: isCancelled
                ) { transFrac in
                    let clipFrac = 0.35 + transFrac * 0.65
                    let stageName = options.deinterlaceMode == .off
                        ? "Encoding \(options.format.shortName)"
                        : "Deinterlacing & encoding \(options.format.shortName)"
                    onProgress(ExportProgress(
                        currentClipIndex: idx + 1,
                        totalClips: clips.count,
                        currentClipTitle: clip.title,
                        stage: stageName,
                        clipFraction: clipFrac,
                        overallFraction: min(1.0, baseOverall + clipFrac * clipWeight),
                        bytesProcessed: bytesBeforeClip + clipBytes,
                        bytesTotal: grandTotalBytes
                    ))
                }
            }

            if options.preserveRecordingDate, let recDate = clip.recordedAt {
                applyFilesystemDate(recDate, to: destURL)
            }

            completedBytes += clipBytes
            outputs.append(destURL)
        }

        return outputs
    }

    /// Rapidly extracts a single clip to a local temporary `.mpg` file for native `AVPlayer` preview.
    public static func exportClipToTempMPEG2(
        session: HandycamDiscSession,
        clip: HandycamClip,
        outputURL: URL,
        isCancelled: () -> Bool = { false },
        onProgress: (UInt64, UInt64) -> Void = { _, _ in }
    ) throws -> URL {
        try streamClipsToMPEG2(
            session: session,
            clips: [clip],
            outputURL: outputURL,
            rebaseTimestamps: true,
            stripNavPacks: true,
            isCancelled: isCancelled,
            onBytes: onProgress
        )
        return outputURL
    }

    /// Dumps all recorded raw 2048-byte sectors from an optical disc session to an `.iso` file
    /// (equivalent to ImageMixer's `SaveDVDImage`).
    public static func exportDiscImage(
        session: HandycamDiscSession,
        to destinationURL: URL,
        onProgress: @escaping @Sendable (UInt64, UInt64) -> Void,
        isCancelled: @escaping @Sendable () -> Bool = { false }
    ) throws -> DiscDumpResult {
        guard let reader = session.sectorReader else {
            throw ImageMixerError.exportFailed("Raw disc image dump requires a sector-backed disc or image source.")
        }

        // Determine total sectors from reader capacity, media status, tracks, or highest virtual file end
        var maxSec: UInt32 = reader.totalSectors ?? 0
        if let ms = session.diagnostics.mediaStatus, ms.totalSectors > maxSec {
            maxSec = ms.totalSectors
        }
        for t in session.diagnostics.tracks {
            let end = t.lraValid && t.lastRecordedAddress > 0
                ? (t.lastRecordedAddress &+ 1)
                : (t.trackStartAddress &+ t.trackSize)
            if end > maxSec { maxSec = end }
        }
        for vf in session.diagnostics.virtualFiles where !vf.isDirectory {
            let secs = UInt32((vf.sizeBytes + 2047) / 2048)
            let end = vf.startLBA &+ secs
            if end > maxSec { maxSec = end }
        }
        guard maxSec > 0 else {
            throw ImageMixerError.exportFailed("Could not determine disc sector count.")
        }

        FileManager.default.createFile(atPath: destinationURL.path, contents: nil)
        let fh = try FileHandle(forWritingTo: destinationURL)
        defer { try? fh.close() }

        let totalBytes = UInt64(maxSec) * 2048
        let chunkSectors = 64
        var lba: UInt32 = 0
        var unreadable = 0
        let zeroSector = Data(count: 2048)

        while lba < maxSec {
            if isCancelled() {
                try? FileManager.default.removeItem(at: destinationURL)
                throw ImageMixerError.cancelled
            }
            let n = Int(min(UInt32(chunkSectors), maxSec - lba))
            if let chunk = try? reader.readSectors(lba: lba, count: n) {
                try fh.write(contentsOf: chunk)
            } else {
                // Retry sector-by-sector and zero-fill unrecoverable bad sectors
                for s in 0..<n {
                    if let sec = try? reader.readSector(lba: lba &+ UInt32(s)) {
                        try fh.write(contentsOf: sec)
                    } else {
                        unreadable += 1
                        try fh.write(contentsOf: zeroSector)
                    }
                }
            }
            lba &+= UInt32(n)
            onProgress(UInt64(lba) * 2048, totalBytes)
        }

        return DiscDumpResult(outputURL: destinationURL, totalSectors: maxSec, unreadableSectors: unreadable)
    }

    /// Exports the virtual `VIDEO_TS/*` or `DVD_RTAV/*` files directly to a destination folder.
    public static func exportVirtualFiles(
        session: HandycamDiscSession,
        to destinationDirectory: URL,
        onProgress: @escaping @Sendable (String, Double) -> Void,
        isCancelled: @escaping @Sendable () -> Bool = { false }
    ) throws -> [URL] {
        guard let fs = session.fileSystem else {
            throw ImageMixerError.exportFailed("No virtual filesystem is available for this disc.")
        }
        let files = fs.allFiles.filter { !$0.isDirectory && $0.sizeBytes > 0 }
        guard !files.isEmpty else {
            throw ImageMixerError.exportFailed("No files found in disc filesystem.")
        }

        let totalBytes = max(1, files.reduce(UInt64(0)) { $0 + $1.sizeBytes })
        var doneBytes: UInt64 = 0
        var written: [URL] = []

        for vf in files {
            if isCancelled() { throw ImageMixerError.cancelled }
            let outURL = destinationDirectory.appendingPathComponent(vf.path)
            try FileManager.default.createDirectory(at: outURL.deletingLastPathComponent(), withIntermediateDirectories: true)
            FileManager.default.createFile(atPath: outURL.path, contents: nil)
            let fh = try FileHandle(forWritingTo: outURL)
            defer { try? fh.close() }

            var offset: UInt64 = 0
            let chunkLen = 64 * 2048
            while offset < vf.sizeBytes {
                if isCancelled() { throw ImageMixerError.cancelled }
                let toRead = Int(min(UInt64(chunkLen), vf.sizeBytes - offset))
                let data = try fs.readFile(vf.path, offset: offset, length: toRead)
                if data.isEmpty { break }
                try fh.write(contentsOf: data)
                offset += UInt64(data.count)
                doneBytes += UInt64(data.count)
                onProgress(vf.path, min(1.0, Double(doneBytes) / Double(totalBytes)))
            }

            if let mod = vf.modifiedAt {
                applyFilesystemDate(mod, to: outURL)
            }
            written.append(outURL)
        }

        return written
    }

    // MARK: - Internal Helpers

    private static func exportCombined(
        session: HandycamDiscSession,
        clips: [HandycamClip],
        destinationDirectory: URL,
        options: ExportOptions,
        onProgress: @escaping @Sendable (ExportProgress) -> Void,
        isCancelled: @escaping @Sendable () -> Bool
    ) async throws -> URL {
        let safeStem = options.combinedFileName
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty ? "Handycam_Export" : options.combinedFileName
        let filename = safeStem.hasSuffix(".\(options.format.fileExtension)")
            ? safeStem
            : "\(safeStem).\(options.format.fileExtension)"
        let destURL = uniqueDestinationURL(directory: destinationDirectory, filename: filename)
        let firstDate = clips.compactMap(\.recordedAt).first
        let totalBytes = max(1, clips.reduce(UInt64(0)) { $0 + $1.totalBytes })

        if options.format == .losslessMPEG2 {
            try streamClipsToMPEG2(
                session: session,
                clips: clips,
                outputURL: destURL,
                rebaseTimestamps: options.rebaseTimestamps,
                stripNavPacks: options.stripNavPacks,
                isCancelled: isCancelled
            ) { processed, total in
                let frac = min(1.0, Double(processed) / Double(max(1, total)))
                onProgress(ExportProgress(
                    currentClipIndex: clips.count,
                    totalClips: clips.count,
                    currentClipTitle: "Combined Movie (\(clips.count) clips)",
                    stage: "Combining MPEG-2 stream",
                    clipFraction: frac,
                    overallFraction: frac,
                    bytesProcessed: processed,
                    bytesTotal: totalBytes
                ))
            }
        } else {
            let tmpMPG = FileManager.default.temporaryDirectory
                .appendingPathComponent("imx_combined_\(UUID().uuidString).mpg")
            defer { try? FileManager.default.removeItem(at: tmpMPG) }

            try streamClipsToMPEG2(
                session: session,
                clips: clips,
                outputURL: tmpMPG,
                rebaseTimestamps: true,
                stripNavPacks: true,
                isCancelled: isCancelled
            ) { processed, total in
                let frac = min(1.0, Double(processed) / Double(max(1, total)))
                onProgress(ExportProgress(
                    currentClipIndex: clips.count,
                    totalClips: clips.count,
                    currentClipTitle: "Combined Movie (\(clips.count) clips)",
                    stage: "Reading & stitching disc clips",
                    clipFraction: frac * 0.35,
                    overallFraction: frac * 0.35,
                    bytesProcessed: processed,
                    bytesTotal: totalBytes
                ))
            }

            try await transcodeMPEG2(
                sourceURL: tmpMPG,
                destinationURL: destURL,
                format: options.format,
                deinterlaceMode: options.deinterlaceMode,
                fieldOrder: options.fieldOrder,
                creationDate: options.preserveRecordingDate ? firstDate : nil,
                isCancelled: isCancelled
            ) { transFrac in
                let overall = 0.35 + transFrac * 0.65
                let stageName = options.deinterlaceMode == .off
                    ? "Encoding \(options.format.shortName)"
                    : "Deinterlacing & encoding \(options.format.shortName)"
                onProgress(ExportProgress(
                    currentClipIndex: clips.count,
                    totalClips: clips.count,
                    currentClipTitle: "Combined Movie (\(clips.count) clips)",
                    stage: stageName,
                    clipFraction: overall,
                    overallFraction: overall,
                    bytesProcessed: totalBytes,
                    bytesTotal: totalBytes
                ))
            }
        }

        if options.preserveRecordingDate, let d = firstDate {
            applyFilesystemDate(d, to: destURL)
        }
        return destURL
    }

    private static func streamClipsToMPEG2(
        session: HandycamDiscSession,
        clips: [HandycamClip],
        outputURL: URL,
        rebaseTimestamps: Bool,
        stripNavPacks: Bool,
        isCancelled: () -> Bool,
        onBytes: (UInt64, UInt64) -> Void
    ) throws {
        FileManager.default.createFile(atPath: outputURL.path, contents: nil)
        let fh = try FileHandle(forWritingTo: outputURL)
        var succeeded = false
        defer {
            try? fh.close()
            if !succeeded {
                try? FileManager.default.removeItem(at: outputURL)
            }
        }

        let totalBytes = max(1, clips.reduce(UInt64(0)) { $0 + $1.totalBytes })
        var writtenInputBytes: UInt64 = 0
        let rebaser = MPEG2Rebaser(rebaseTimestamps: rebaseTimestamps, stripNavPacks: stripNavPacks)

        for (i, clip) in clips.enumerated() {
            if i > 0 { rebaser.beginNewSegment() }
            try session.streamClipSectors(clip, chunkSectors: 64, isCancelled: isCancelled) { chunk, _, _ in
                let processed = rebaser.process(chunk)
                if !processed.isEmpty {
                    try fh.write(contentsOf: processed)
                }
                writtenInputBytes += UInt64(chunk.count)
                onBytes(writtenInputBytes, totalBytes)
            }
        }
        let tail = rebaser.finish()
        if !tail.isEmpty {
            try fh.write(contentsOf: tail)
        }
        succeeded = true
    }

    private static func transcodeMPEG2(
        sourceURL: URL,
        destinationURL: URL,
        format: ExportFormat,
        deinterlaceMode: DeinterlaceMode,
        fieldOrder: FieldOrder,
        creationDate: Date?,
        isCancelled: @escaping @Sendable () -> Bool,
        onProgress: @escaping @Sendable (Double) -> Void
    ) async throws {
        // When deinterlacing is enabled, route through our native YUV 4:2:0 VideoDeinterlacer pipeline
        if deinterlaceMode != .off {
            try await VideoDeinterlacer.transcodeWithDeinterlace(
                sourceURL: sourceURL,
                destinationURL: destinationURL,
                format: format,
                mode: deinterlaceMode,
                fieldOrder: fieldOrder,
                creationDate: creationDate,
                isCancelled: isCancelled,
                onProgress: onProgress
            )
            return
        }

        let asset = AVURLAsset(url: sourceURL)

        let preferredPreset: String
        let fileType: AVFileType
        switch format {
        case .mp4H264:
            preferredPreset = AVAssetExportPresetHighestQuality
            fileType = .mp4
        case .mp4HEVC:
            preferredPreset = AVAssetExportPresetHEVCHighestQuality
            fileType = .mp4
        case .movProRes:
            preferredPreset = AVAssetExportPresetAppleProRes422LPCM
            fileType = .mov
        case .losslessMPEG2:
            throw ImageMixerError.exportFailed("Lossless MPEG-2 does not require transcoding.")
        }

        let chosenPreset: String
        if await AVAssetExportSession.compatibility(ofExportPreset: preferredPreset, with: asset, outputFileType: fileType) {
            chosenPreset = preferredPreset
        } else {
            chosenPreset = AVAssetExportPresetHighestQuality
        }

        guard let exportSession = AVAssetExportSession(asset: asset, presetName: chosenPreset) else {
            throw ImageMixerError.exportFailed("macOS AVFoundation could not create an export session for \(sourceURL.lastPathComponent).")
        }

        if fileType == .mp4 {
            exportSession.shouldOptimizeForNetworkUse = true
        }

        if let date = creationDate {
            let item = AVMutableMetadataItem()
            item.identifier = .commonIdentifierCreationDate
            item.value = ISO8601DateFormatter().string(from: date) as NSString
            item.dataType = kCMMetadataBaseDataType_UTF8 as String
            exportSession.metadata = [item]
        }

        try? FileManager.default.removeItem(at: destinationURL)

        if #available(macOS 15.0, *) {
            let monitorTask = Task {
                for await state in exportSession.states(updateInterval: 0.1) {
                    if isCancelled() {
                        exportSession.cancelExport()
                        break
                    }
                    if case .exporting(let prog) = state {
                        onProgress(prog.fractionCompleted)
                    }
                }
            }
            defer { monitorTask.cancel() }

            do {
                try await exportSession.export(to: destinationURL, as: fileType)
                if isCancelled() {
                    try? FileManager.default.removeItem(at: destinationURL)
                    throw ImageMixerError.cancelled
                }
                onProgress(1.0)
            } catch let err as ImageMixerError {
                throw err
            } catch {
                try? FileManager.default.removeItem(at: destinationURL)
                if isCancelled() { throw ImageMixerError.cancelled }
                throw ImageMixerError.exportFailed(error.localizedDescription)
            }
        } else {
            try await transcodeLegacy(
                exportSession: exportSession,
                destinationURL: destinationURL,
                fileType: fileType,
                isCancelled: isCancelled,
                onProgress: onProgress
            )
        }
    }

    @available(macOS, deprecated: 15.0)
    private static func transcodeLegacy(
        exportSession: AVAssetExportSession,
        destinationURL: URL,
        fileType: AVFileType,
        isCancelled: @escaping @Sendable () -> Bool,
        onProgress: @escaping @Sendable (Double) -> Void
    ) async throws {
        exportSession.outputURL = destinationURL
        exportSession.outputFileType = fileType

        let poller = Task {
            while !Task.isCancelled {
                if isCancelled() {
                    exportSession.cancelExport()
                    break
                }
                onProgress(Double(exportSession.progress))
                try? await Task.sleep(nanoseconds: 100_000_000)
            }
        }
        defer { poller.cancel() }

        await exportSession.export()

        if isCancelled() || exportSession.status == .cancelled {
            try? FileManager.default.removeItem(at: destinationURL)
            throw ImageMixerError.cancelled
        }
        guard exportSession.status == .completed else {
            try? FileManager.default.removeItem(at: destinationURL)
            throw ImageMixerError.exportFailed(exportSession.error?.localizedDescription ?? "Unknown AVFoundation export error")
        }
        onProgress(1.0)
    }

    private static func uniqueDestinationURL(directory: URL, filename: String) -> URL {
        let base = directory.appendingPathComponent(filename)
        if !FileManager.default.fileExists(atPath: base.path) {
            return base
        }
        let stem = base.deletingPathExtension().lastPathComponent
        let ext = base.pathExtension
        for idx in 2...9999 {
            let candidate = directory.appendingPathComponent("\(stem)_\(idx).\(ext)")
            if !FileManager.default.fileExists(atPath: candidate.path) {
                return candidate
            }
        }
        return directory.appendingPathComponent("\(stem)_\(UUID().uuidString.prefix(6)).\(ext)")
    }

    private static func applyFilesystemDate(_ date: Date, to url: URL) {
        try? FileManager.default.setAttributes([
            .creationDate: date,
            .modificationDate: date
        ], ofItemAtPath: url.path)
    }
}
