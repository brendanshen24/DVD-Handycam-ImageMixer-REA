import Foundation
import AVFoundation
import CoreMedia
import CoreVideo

/// Native macOS hardware-accelerated MPEG-2 -> MP4/HEVC/ProRes transcoder with built-in
/// YUV 4:2:0 (`NV12`) deinterlacing (Bob 2× 50p/59.94p, Motion-Adaptive YADIF 25p/29.97p, and Field Blend).
///
/// Zero external runtime dependencies: decodes MPEG-2 + AC-3 via `AVAssetReader` (VideoToolbox/AudioToolbox),
/// deinterlaces directly in YCbCr video range without RGB conversion loss, and encodes via `AVAssetWriter`.
public enum VideoDeinterlacer {

    /// Raw snapshot of a decoded NV12 frame (`Plane 0` = Y luma, `Plane 1` = interleaved CbCr chroma).
    public struct NV12Frame: @unchecked Sendable {
        public let width: Int
        public let height: Int
        public let yBytesPerRow: Int
        public let uvWidth: Int     // in CbCr pixel pairs (width / 2)
        public let uvHeight: Int    // height / 2
        public let uvBytesPerRow: Int
        public let yPlane: [UInt8]
        public let uvPlane: [UInt8]
        public let pts: CMTime
        public let topFieldFirstHint: Bool?
        public let colorAttachments: CFDictionary?
    }

    /// Transcodes an MPEG-2 Program Stream to `.mp4` (H.264/HEVC) or `.mov` (ProRes 422)
    /// applying the selected `DeinterlaceMode` and `FieldOrder`.
    public static func transcodeWithDeinterlace(
        sourceURL: URL,
        destinationURL: URL,
        format: ExportFormat,
        mode: DeinterlaceMode,
        fieldOrder: FieldOrder,
        creationDate: Date?,
        isCancelled: @escaping @Sendable () -> Bool,
        onProgress: @escaping @Sendable (Double) -> Void
    ) async throws {
        let asset = AVURLAsset(url: sourceURL)
        let videoTracks = try await asset.loadTracks(withMediaType: .video)
        guard let vTrack = videoTracks.first else {
            throw ImageMixerError.exportFailed("No video track found in \(sourceURL.lastPathComponent).")
        }
        let audioTracks = try await asset.loadTracks(withMediaType: .audio)
        let aTrack = audioTracks.first

        let duration = try await asset.load(.duration)
        let totalSecs = max(0.05, duration.seconds.isFinite ? duration.seconds : 1.0)
        let nominalFPS = Double(try await vTrack.load(.nominalFrameRate))
        let srcFPS = (nominalFPS >= 20.0 && nominalFPS <= 65.0) ? nominalFPS : 29.97
        let frameDur = CMTime(seconds: 1.0 / srcFPS, preferredTimescale: 90_000)
        let halfFrameDur = CMTime(seconds: 0.5 / srcFPS, preferredTimescale: 90_000)

        // Compute square-pixel DAR dimensions (e.g. 704x576 PAL 4:3 -> 768x576, 720x480 NTSC 4:3 -> 654x480)
        let formatDescs = try await vTrack.load(.formatDescriptions)
        let naturalSize = try await vTrack.load(.naturalSize)
        var outWidth = Int(naturalSize.width.rounded())
        var outHeight = Int(naturalSize.height.rounded())
        if let fd = formatDescs.first {
            let pres = CMVideoFormatDescriptionGetPresentationDimensions(
                fd, usePixelAspectRatio: true, useCleanAperture: true
            )
            if pres.width >= 160 && pres.height >= 120 {
                outWidth = Int(pres.width.rounded())
                outHeight = Int(pres.height.rounded())
            }
        }
        outWidth = max(16, (outWidth / 2) * 2)
        outHeight = max(16, (outHeight / 2) * 2)

        // Build AVAssetReader (video -> NV12, audio -> Linear PCM)
        let reader = try AVAssetReader(asset: asset)
        let videoOutput = AVAssetReaderTrackOutput(track: vTrack, outputSettings: [
            kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange
        ])
        videoOutput.alwaysCopiesSampleData = false
        guard reader.canAdd(videoOutput) else {
            throw ImageMixerError.exportFailed("AVAssetReader cannot decode MPEG-2 video track.")
        }
        reader.add(videoOutput)

        var audioOutput: AVAssetReaderTrackOutput?
        var audioChannels = 2
        var audioSampleRate = 48_000.0
        if let at = aTrack {
            if let afd = (try? await at.load(.formatDescriptions))?.first,
               let asbd = CMAudioFormatDescriptionGetStreamBasicDescription(afd)?.pointee {
                if asbd.mChannelsPerFrame > 0 && asbd.mChannelsPerFrame <= 6 {
                    audioChannels = Int(asbd.mChannelsPerFrame)
                }
                if asbd.mSampleRate >= 8000 {
                    audioSampleRate = asbd.mSampleRate
                }
            }
            let ao = AVAssetReaderTrackOutput(track: at, outputSettings: [
                AVFormatIDKey: kAudioFormatLinearPCM,
                AVLinearPCMBitDepthKey: 16,
                AVLinearPCMIsFloatKey: false,
                AVLinearPCMIsBigEndianKey: false,
                AVLinearPCMIsNonInterleaved: false,
            ])
            ao.alwaysCopiesSampleData = false
            if reader.canAdd(ao) {
                reader.add(ao)
                audioOutput = ao
            }
        }

        // Build AVAssetWriter
        try? FileManager.default.removeItem(at: destinationURL)
        let fileType: AVFileType = (format == .movProRes) ? .mov : .mp4
        let writer = try AVAssetWriter(outputURL: destinationURL, fileType: fileType)
        if fileType == .mp4 {
            writer.shouldOptimizeForNetworkUse = true
        }
        if let date = creationDate {
            let item = AVMutableMetadataItem()
            item.identifier = .commonIdentifierCreationDate
            item.value = ISO8601DateFormatter().string(from: date) as NSString
            item.dataType = kCMMetadataBaseDataType_UTF8 as String
            writer.metadata = [item]
        }

        let isDoubleRate = (mode == .bobDoubleRate)
        let videoSettings = buildVideoSettings(
            format: format,
            width: outWidth,
            height: outHeight,
            doubleRate: isDoubleRate
        )
        let videoInput = AVAssetWriterInput(mediaType: .video, outputSettings: videoSettings)
        videoInput.expectsMediaDataInRealTime = false

        let srcW = max(16, Int(naturalSize.width.rounded()))
        let srcH = max(16, Int(naturalSize.height.rounded()))
        let adaptor = AVAssetWriterInputPixelBufferAdaptor(
            assetWriterInput: videoInput,
            sourcePixelBufferAttributes: [
                kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange,
                kCVPixelBufferWidthKey as String: srcW,
                kCVPixelBufferHeightKey as String: srcH,
            ]
        )
        guard writer.canAdd(videoInput) else {
            throw ImageMixerError.exportFailed("AVAssetWriter cannot configure \(format.shortName) video encoder.")
        }
        writer.add(videoInput)

        var audioInput: AVAssetWriterInput?
        if audioOutput != nil {
            let aSettings: [String: Any]
            if format == .movProRes {
                aSettings = [
                    AVFormatIDKey: kAudioFormatLinearPCM,
                    AVSampleRateKey: audioSampleRate,
                    AVNumberOfChannelsKey: audioChannels,
                    AVLinearPCMBitDepthKey: 16,
                    AVLinearPCMIsFloatKey: false,
                    AVLinearPCMIsBigEndianKey: false,
                    AVLinearPCMIsNonInterleaved: false,
                ]
            } else {
                aSettings = [
                    AVFormatIDKey: kAudioFormatMPEG4AAC,
                    AVSampleRateKey: audioSampleRate,
                    AVNumberOfChannelsKey: audioChannels,
                    AVEncoderBitRateKey: audioChannels > 2 ? 384_000 : 192_000,
                ]
            }
            let ai = AVAssetWriterInput(mediaType: .audio, outputSettings: aSettings)
            ai.expectsMediaDataInRealTime = false
            if writer.canAdd(ai) {
                writer.add(ai)
                audioInput = ai
            }
        }

        guard reader.startReading() else {
            throw ImageMixerError.exportFailed(reader.error?.localizedDescription ?? "Failed to start AVAssetReader.")
        }
        guard writer.startWriting() else {
            reader.cancelReading()
            throw ImageMixerError.exportFailed(writer.error?.localizedDescription ?? "Failed to start AVAssetWriter.")
        }

        // Prime first frame to determine exact starting PTS for startSession
        let firstVideoFrame = readNextNV12Frame(from: videoOutput)
        guard let firstFrame = firstVideoFrame else {
            reader.cancelReading()
            writer.cancelWriting()
            try? FileManager.default.removeItem(at: destinationURL)
            throw ImageMixerError.exportFailed("No decodable video frames found in clip.")
        }

        let startPTS = firstFrame.pts.isValid && firstFrame.pts.seconds >= 0 ? firstFrame.pts : .zero
        writer.startSession(atSourceTime: startPTS)

        // Interleave video & audio on dedicated serial queues via requestMediaDataWhenReady
        let group = DispatchGroup()
        let errorBox = LockedError()

        // 1. Audio pump (concurrent with video so AVAssetWriter never stalls waiting for interleaved samples)
        if let aOut = audioOutput, let aIn = audioInput {
            let audioPump = AudioPump(
                output: aOut,
                input: aIn,
                group: group,
                errorBox: errorBox,
                isCancelled: isCancelled
            )
            audioPump.start()
        }

        // 2. Video deinterlacing & encoding pump (3-frame sliding window: prev, curr, next)
        let videoPump = VideoPump(
            output: videoOutput,
            input: videoInput,
            adaptor: adaptor,
            writer: writer,
            firstFrame: firstFrame,
            startPTS: startPTS,
            totalSecs: totalSecs,
            frameDur: frameDur,
            halfFrameDur: halfFrameDur,
            mode: mode,
            fieldOrder: fieldOrder,
            group: group,
            errorBox: errorBox,
            isCancelled: isCancelled,
            onProgress: onProgress
        )
        videoPump.start()

        await withCheckedContinuation { (cont: CheckedContinuation<Void, Never>) in
            group.notify(queue: DispatchQueue.global(qos: .userInitiated)) {
                cont.resume()
            }
        }

        if isCancelled() {
            reader.cancelReading()
            writer.cancelWriting()
            try? FileManager.default.removeItem(at: destinationURL)
            throw ImageMixerError.cancelled
        }

        if let err = errorBox.error {
            reader.cancelReading()
            writer.cancelWriting()
            try? FileManager.default.removeItem(at: destinationURL)
            throw ImageMixerError.exportFailed(err.localizedDescription)
        }

        await writer.finishWriting()
        guard writer.status == .completed else {
            try? FileManager.default.removeItem(at: destinationURL)
            throw ImageMixerError.exportFailed(writer.error?.localizedDescription ?? "AVAssetWriter did not complete.")
        }
        onProgress(1.0)
    }

    // MARK: - Video Codec Settings

    private static func buildVideoSettings(
        format: ExportFormat,
        width: Int,
        height: Int,
        doubleRate: Bool
    ) -> [String: Any] {
        switch format {
        case .mp4H264:
            return [
                AVVideoCodecKey: AVVideoCodecType.h264,
                AVVideoWidthKey: width,
                AVVideoHeightKey: height,
                AVVideoScalingModeKey: AVVideoScalingModeResizeAspectFill,
                AVVideoCompressionPropertiesKey: [
                    AVVideoAverageBitRateKey: doubleRate ? 10_000_000 : 7_000_000,
                    AVVideoProfileLevelKey: AVVideoProfileLevelH264HighAutoLevel,
                    AVVideoAllowFrameReorderingKey: true,
                ]
            ]
        case .mp4HEVC:
            return [
                AVVideoCodecKey: AVVideoCodecType.hevc,
                AVVideoWidthKey: width,
                AVVideoHeightKey: height,
                AVVideoScalingModeKey: AVVideoScalingModeResizeAspectFill,
                AVVideoCompressionPropertiesKey: [
                    AVVideoAverageBitRateKey: doubleRate ? 7_500_000 : 5_000_000,
                    AVVideoAllowFrameReorderingKey: true,
                ]
            ]
        case .movProRes:
            return [
                AVVideoCodecKey: AVVideoCodecType.proRes422,
                AVVideoWidthKey: width,
                AVVideoHeightKey: height,
                AVVideoScalingModeKey: AVVideoScalingModeResizeAspectFill,
            ]
        case .losslessMPEG2:
            return [:]
        }
    }

    // MARK: - Frame Extraction & PixelBuffer Helpers

    private static func readNextNV12Frame(from output: AVAssetReaderTrackOutput) -> NV12Frame? {
        while let sb = output.copyNextSampleBuffer() {
            guard let pb = CMSampleBufferGetImageBuffer(sb) else { continue }
            let pts = CMSampleBufferGetPresentationTimeStamp(sb)

            // Read optional field order hint from CoreVideo attachments
            var tffHint: Bool? = nil
            let attachments = CVBufferCopyAttachments(pb, .shouldPropagate)
            if let dict = attachments as? [CFString: Any],
               let detail = dict[kCVImageBufferFieldDetailKey] as? String {
                if detail == (kCVImageBufferFieldDetailSpatialFirstLineEarly as String) ||
                   detail == (kCVImageBufferFieldDetailTemporalTopFirst as String) {
                    tffHint = true
                } else if detail == (kCVImageBufferFieldDetailSpatialFirstLineLate as String) ||
                          detail == (kCVImageBufferFieldDetailTemporalBottomFirst as String) {
                    tffHint = false
                }
            }

            CVPixelBufferLockBaseAddress(pb, .readOnly)
            defer { CVPixelBufferUnlockBaseAddress(pb, .readOnly) }

            let w = CVPixelBufferGetWidthOfPlane(pb, 0)
            let h = CVPixelBufferGetHeightOfPlane(pb, 0)
            let yStride = CVPixelBufferGetBytesPerRowOfPlane(pb, 0)
            let uvW = CVPixelBufferGetWidthOfPlane(pb, 1)
            let uvH = CVPixelBufferGetHeightOfPlane(pb, 1)
            let uvStride = CVPixelBufferGetBytesPerRowOfPlane(pb, 1)

            guard let yBase = CVPixelBufferGetBaseAddressOfPlane(pb, 0),
                  let uvBase = CVPixelBufferGetBaseAddressOfPlane(pb, 1)
            else { continue }

            let yCopy = Array(UnsafeBufferPointer(start: yBase.assumingMemoryBound(to: UInt8.self), count: yStride * h))
            let uvCopy = Array(UnsafeBufferPointer(start: uvBase.assumingMemoryBound(to: UInt8.self), count: uvStride * uvH))

            return NV12Frame(
                width: w,
                height: h,
                yBytesPerRow: yStride,
                uvWidth: uvW,
                uvHeight: uvH,
                uvBytesPerRow: uvStride,
                yPlane: yCopy,
                uvPlane: uvCopy,
                pts: pts,
                topFieldFirstHint: tffHint,
                colorAttachments: attachments
            )
        }
        return nil
    }

    private static func makeOutputBuffer(pool: CVPixelBufferPool?, template: NV12Frame) throws -> CVPixelBuffer {
        var pbOpt: CVPixelBuffer?
        let status: CVReturn
        if let pool {
            status = CVPixelBufferPoolCreatePixelBuffer(kCFAllocatorDefault, pool, &pbOpt)
        } else {
            status = CVPixelBufferCreate(
                kCFAllocatorDefault,
                template.width,
                template.height,
                kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange,
                nil,
                &pbOpt
            )
        }
        guard status == kCVReturnSuccess, let pb = pbOpt else {
            throw ImageMixerError.exportFailed("Failed to allocate CVPixelBuffer (status \(status)).")
        }

        // Propagate Rec.601/Rec.709 color tags and explicitly mark output as progressive (1 field)
        if let att = template.colorAttachments as? [CFString: Any] {
            for key in [
                kCVImageBufferColorPrimariesKey,
                kCVImageBufferTransferFunctionKey,
                kCVImageBufferYCbCrMatrixKey,
                kCVImageBufferChromaLocationTopFieldKey,
                kCVImageBufferChromaLocationBottomFieldKey,
            ] {
                if let v = att[key] {
                    CVBufferSetAttachment(pb, key, v as CFTypeRef, .shouldPropagate)
                }
            }
        }
        CVBufferSetAttachment(pb, kCVImageBufferFieldCountKey, NSNumber(value: 1), .shouldPropagate)
        return pb
    }

    private static func copyRawNV12(_ src: NV12Frame, into dst: CVPixelBuffer) {
        CVPixelBufferLockBaseAddress(dst, [])
        defer { CVPixelBufferUnlockBaseAddress(dst, []) }

        let dstYStride = CVPixelBufferGetBytesPerRowOfPlane(dst, 0)
        let dstUVStride = CVPixelBufferGetBytesPerRowOfPlane(dst, 1)
        let dstH = min(src.height, CVPixelBufferGetHeightOfPlane(dst, 0))
        let dstW = min(src.width, CVPixelBufferGetWidthOfPlane(dst, 0))
        let dstUVH = min(src.uvHeight, CVPixelBufferGetHeightOfPlane(dst, 1))
        let dstUVBytes = min(src.uvWidth * 2, CVPixelBufferGetWidthOfPlane(dst, 1) * 2)

        guard let dstY = CVPixelBufferGetBaseAddressOfPlane(dst, 0)?.assumingMemoryBound(to: UInt8.self),
              let dstUV = CVPixelBufferGetBaseAddressOfPlane(dst, 1)?.assumingMemoryBound(to: UInt8.self)
        else { return }

        src.yPlane.withUnsafeBufferPointer { yBuf in
            guard let srcBase = yBuf.baseAddress else { return }
            for y in 0..<dstH {
                memcpy(dstY.advanced(by: y * dstYStride), srcBase.advanced(by: y * src.yBytesPerRow), dstW)
            }
        }
        src.uvPlane.withUnsafeBufferPointer { uvBuf in
            guard let srcBase = uvBuf.baseAddress else { return }
            for y in 0..<dstUVH {
                memcpy(dstUV.advanced(by: y * dstUVStride), srcBase.advanced(by: y * src.uvBytesPerRow), dstUVBytes)
            }
        }
    }

    // MARK: - Deinterlacing Kernels (Public for Direct Unit Testing)

    /// Vertical `[1, 2, 1] / 4` field blend deinterlacer in native YUV 4:2:0 (`NV12`).
    public static func deinterlaceBlend(curr: NV12Frame, into dst: CVPixelBuffer) {
        CVPixelBufferLockBaseAddress(dst, [])
        defer { CVPixelBufferUnlockBaseAddress(dst, []) }

        let dstYStride = CVPixelBufferGetBytesPerRowOfPlane(dst, 0)
        let dstUVStride = CVPixelBufferGetBytesPerRowOfPlane(dst, 1)
        let w = min(curr.width, CVPixelBufferGetWidthOfPlane(dst, 0))
        let h = min(curr.height, CVPixelBufferGetHeightOfPlane(dst, 0))
        let uvW = min(curr.uvWidth, CVPixelBufferGetWidthOfPlane(dst, 1))
        let uvH = min(curr.uvHeight, CVPixelBufferGetHeightOfPlane(dst, 1))

        guard let dstY = CVPixelBufferGetBaseAddressOfPlane(dst, 0)?.assumingMemoryBound(to: UInt8.self),
              let dstUV = CVPixelBufferGetBaseAddressOfPlane(dst, 1)?.assumingMemoryBound(to: UInt8.self)
        else { return }

        // Luma Plane 0
        curr.yPlane.withUnsafeBufferPointer { yBuf in
            guard let src = yBuf.baseAddress else { return }
            let sStride = curr.yBytesPerRow
            for y in 0..<h {
                let yUp = max(0, y - 1) * sStride
                let yMid = y * sStride
                let yDn = min(h - 1, y + 1) * sStride
                let dRow = dstY.advanced(by: y * dstYStride)
                for x in 0..<w {
                    let v = Int(src[yUp + x]) + (Int(src[yMid + x]) << 1) + Int(src[yDn + x]) + 2
                    dRow[x] = UInt8(v >> 2)
                }
            }
        }

        // Chroma Plane 1 (interleaved CbCr)
        curr.uvPlane.withUnsafeBufferPointer { uvBuf in
            guard let src = uvBuf.baseAddress else { return }
            let sStride = curr.uvBytesPerRow
            let byteW = uvW * 2
            for y in 0..<uvH {
                let yUp = max(0, y - 1) * sStride
                let yMid = y * sStride
                let yDn = min(uvH - 1, y + 1) * sStride
                let dRow = dstUV.advanced(by: y * dstUVStride)
                for x in 0..<byteW {
                    let v = Int(src[yUp + x]) + (Int(src[yMid + x]) << 1) + Int(src[yDn + x]) + 2
                    dRow[x] = UInt8(v >> 2)
                }
            }
        }
    }

    /// Motion-Adaptive Spatial-Temporal YADIF deinterlacer in native YUV 4:2:0 (`NV12`).
    ///
    /// - Parameters:
    ///   - prev: Previous interlaced frame (`t - 1`)
    ///   - curr: Current interlaced frame (`t`)
    ///   - next: Next interlaced frame (`t + 1`)
    ///   - keepParity: `0` keeps even rows (Top field) and interpolates odd rows; `1` keeps odd rows (Bottom field).
    ///   - isSecondField: `false` when reconstructing the chronologically first field of `curr` (bracketed by `prev` and `curr` opposite field),
    ///                    `true` for the second field (bracketed by `curr` and `next` opposite field).
    public static func deinterlaceYADIF(
        prev: NV12Frame,
        curr: NV12Frame,
        next: NV12Frame,
        keepParity: Int,
        isSecondField: Bool,
        into dst: CVPixelBuffer
    ) {
        CVPixelBufferLockBaseAddress(dst, [])
        defer { CVPixelBufferUnlockBaseAddress(dst, []) }

        let dstYStride = CVPixelBufferGetBytesPerRowOfPlane(dst, 0)
        let dstUVStride = CVPixelBufferGetBytesPerRowOfPlane(dst, 1)
        let w = min(curr.width, CVPixelBufferGetWidthOfPlane(dst, 0))
        let h = min(curr.height, CVPixelBufferGetHeightOfPlane(dst, 0))
        let uvW = min(curr.uvWidth, CVPixelBufferGetWidthOfPlane(dst, 1))
        let uvH = min(curr.uvHeight, CVPixelBufferGetHeightOfPlane(dst, 1))

        guard let dstY = CVPixelBufferGetBaseAddressOfPlane(dst, 0)?.assumingMemoryBound(to: UInt8.self),
              let dstUV = CVPixelBufferGetBaseAddressOfPlane(dst, 1)?.assumingMemoryBound(to: UInt8.self)
        else { return }

        // Ensure prev/next have matching dimensions (e.g. if resolution changed mid-stream)
        let p = (prev.width == curr.width && prev.height == curr.height) ? prev : curr
        let n = (next.width == curr.width && next.height == curr.height) ? next : curr

        // Plane 0: Full-resolution Y Luma (1 byte per pixel)
        p.yPlane.withUnsafeBufferPointer { pBuf in
            curr.yPlane.withUnsafeBufferPointer { cBuf in
                n.yPlane.withUnsafeBufferPointer { nBuf in
                    guard let pBase = pBuf.baseAddress,
                          let cBase = cBuf.baseAddress,
                          let nBase = nBuf.baseAddress
                    else { return }
                    yadifPlane(
                        prev: pBase, curr: cBase, next: nBase,
                        srcStride: curr.yBytesPerRow,
                        dst: dstY, dstStride: dstYStride,
                        width: w, height: h,
                        step: 1,
                        keepParity: keepParity,
                        isSecondField: isSecondField
                    )
                }
            }
        }

        // Plane 1: Interleaved CbCr Chroma (2 bytes per sample: step = 2, run Cb at offset 0 and Cr at offset 1)
        p.uvPlane.withUnsafeBufferPointer { pBuf in
            curr.uvPlane.withUnsafeBufferPointer { cBuf in
                n.uvPlane.withUnsafeBufferPointer { nBuf in
                    guard let pBase = pBuf.baseAddress,
                          let cBase = cBuf.baseAddress,
                          let nBase = nBuf.baseAddress
                    else { return }
                    // Cb channel (even bytes)
                    yadifPlane(
                        prev: pBase, curr: cBase, next: nBase,
                        srcStride: curr.uvBytesPerRow,
                        dst: dstUV, dstStride: dstUVStride,
                        width: uvW, height: uvH,
                        step: 2,
                        keepParity: keepParity,
                        isSecondField: isSecondField
                    )
                    // Cr channel (odd bytes)
                    yadifPlane(
                        prev: pBase.advanced(by: 1), curr: cBase.advanced(by: 1), next: nBase.advanced(by: 1),
                        srcStride: curr.uvBytesPerRow,
                        dst: dstUV.advanced(by: 1), dstStride: dstUVStride,
                        width: uvW, height: uvH,
                        step: 2,
                        keepParity: keepParity,
                        isSecondField: isSecondField
                    )
                }
            }
        }
    }

    /// Core YADIF motion-adaptive spatial-temporal scanline filter for a single plane/channel.
    private static func yadifPlane(
        prev: UnsafePointer<UInt8>,
        curr: UnsafePointer<UInt8>,
        next: UnsafePointer<UInt8>,
        srcStride: Int,
        dst: UnsafeMutablePointer<UInt8>,
        dstStride: Int,
        width: Int,
        height: Int,
        step: Int,
        keepParity: Int,
        isSecondField: Bool
    ) {
        // Bracketing opposite-field frames around the target field's timestamp:
        // First field (t = 0): opposite field at t = -0.5 is prev, at t = +0.5 is curr.
        // Second field (t = +0.5): opposite field at t = 0 is curr, at t = +1.0 is next.
        let oppA = isSecondField ? curr : prev
        let oppB = isSecondField ? next : curr

        for y in 0..<height {
            let dRow = dst.advanced(by: y * dstStride)
            let cRow = curr.advanced(by: y * srcStride)

            // Kept field lines: copy verbatim
            if (y & 1) == keepParity {
                if step == 1 {
                    memcpy(dRow, cRow, width)
                } else {
                    for x in 0..<width {
                        dRow[x * step] = cRow[x * step]
                    }
                }
                continue
            }

            // Boundary rows (top row 0 or bottom row height-1): mirror nearest kept scanline
            if y == 0 || y == height - 1 {
                let nearY = (y == 0) ? min(1, height - 1) : max(0, height - 2)
                let nearRow = curr.advanced(by: nearY * srcStride)
                if step == 1 {
                    memcpy(dRow, nearRow, width)
                } else {
                    for x in 0..<width {
                        dRow[x * step] = nearRow[x * step]
                    }
                }
                continue
            }

            let cUp = curr.advanced(by: (y - 1) * srcStride)
            let cDn = curr.advanced(by: (y + 1) * srcStride)
            let pUp = prev.advanced(by: (y - 1) * srcStride)
            let pDn = prev.advanced(by: (y + 1) * srcStride)
            let nUp = next.advanced(by: (y - 1) * srcStride)
            let nDn = next.advanced(by: (y + 1) * srcStride)
            let aMid = oppA.advanced(by: y * srcStride)
            let bMid = oppB.advanced(by: y * srcStride)

            let s1 = step
            let s2 = step * 2

            for x in 0..<width {
                let idx = x * step
                let c = Int(cUp[idx])
                let e = Int(cDn[idx])

                // 1. Edge-directed spatial prediction (minimizes diagonal stair-stepping)
                var spatialPred = (c + e + 1) >> 1
                if x >= 2 && x + 2 < width {
                    let score0 =
                        abs(Int(cUp[idx - s1]) - Int(cDn[idx - s1])) +
                        abs(c - e) +
                        abs(Int(cUp[idx + s1]) - Int(cDn[idx + s1])) - 1

                    let scoreL =
                        abs(Int(cUp[idx - s2]) - Int(cDn[idx])) +
                        abs(Int(cUp[idx - s1]) - Int(cDn[idx + s1])) +
                        abs(c - Int(cDn[idx + s2]))

                    let scoreR =
                        abs(c - Int(cDn[idx - s2])) +
                        abs(Int(cUp[idx + s1]) - Int(cDn[idx - s1])) +
                        abs(Int(cUp[idx + s2]) - Int(cDn[idx]))

                    var bestScore = score0
                    if scoreL < bestScore {
                        bestScore = scoreL
                        spatialPred = (Int(cUp[idx - s1]) + Int(cDn[idx + s1]) + 1) >> 1
                    }
                    if scoreR < bestScore {
                        spatialPred = (Int(cUp[idx + s1]) + Int(cDn[idx - s1]) + 1) >> 1
                    }
                }

                // 2. Temporal prediction & motion-adaptive clamping (YADIF)
                let pOpp = Int(aMid[idx])
                let nOpp = Int(bMid[idx])
                let d = (pOpp + nOpp + 1) >> 1

                let diff0 = abs(pOpp - nOpp) >> 1
                let diff1 = (abs(Int(pUp[idx]) - c) + abs(Int(pDn[idx]) - e)) >> 1
                let diff2 = (abs(Int(nUp[idx]) - c) + abs(Int(nDn[idx]) - e)) >> 1
                var diff = max(diff0, max(diff1, diff2))

                // Spatial-temporal consistency bound (preserves fine static horizontal lines without shimmer)
                let b = (Int(pUp[idx]) + Int(nUp[idx]) + 1) >> 1
                let f = (Int(pDn[idx]) + Int(nDn[idx]) + 1) >> 1
                let maxD = max(max(d - e, d - c), min(b - c, f - e))
                let minD = min(min(d - e, d - c), max(b - c, f - e))
                diff = max(diff, max(minD, -maxD))

                var out = spatialPred
                if out > d + diff {
                    out = d + diff
                } else if out < d - diff {
                    out = d - diff
                }
                if out < 0 { out = 0 } else if out > 255 { out = 255 }
                dRow[idx] = UInt8(out)
            }
        }
    }

    /// Serial-queue-isolated audio sample pump (owned exclusively by its DispatchQueue).
    private final class AudioPump: @unchecked Sendable {
        private let output: AVAssetReaderTrackOutput
        private let input: AVAssetWriterInput
        private let group: DispatchGroup
        private let errorBox: LockedError
        private let isCancelled: @Sendable () -> Bool
        private let queue = DispatchQueue(label: "com.imagemixer.deint.audio")
        private var finished = false

        init(
            output: AVAssetReaderTrackOutput,
            input: AVAssetWriterInput,
            group: DispatchGroup,
            errorBox: LockedError,
            isCancelled: @escaping @Sendable () -> Bool
        ) {
            self.output = output
            self.input = input
            self.group = group
            self.errorBox = errorBox
            self.isCancelled = isCancelled
        }

        func start() {
            group.enter()
            input.requestMediaDataWhenReady(on: queue) { [self] in
                while input.isReadyForMoreMediaData && !finished {
                    if isCancelled() || errorBox.hasError {
                        finish()
                        return
                    }
                    if let sb = output.copyNextSampleBuffer() {
                        if !input.append(sb) {
                            finish()
                            return
                        }
                    } else {
                        finish()
                        return
                    }
                }
            }
        }

        private func finish() {
            guard !finished else { return }
            finished = true
            input.markAsFinished()
            group.leave()
        }
    }

    /// Serial-queue-isolated video deinterlace & encode pump (owned exclusively by its DispatchQueue).
    private final class VideoPump: @unchecked Sendable {
        private let output: AVAssetReaderTrackOutput
        private let input: AVAssetWriterInput
        private let adaptor: AVAssetWriterInputPixelBufferAdaptor
        private let writer: AVAssetWriter
        private let startPTS: CMTime
        private let totalSecs: Double
        private let frameDur: CMTime
        private let halfFrameDur: CMTime
        private let mode: DeinterlaceMode
        private let fieldOrder: FieldOrder
        private let group: DispatchGroup
        private let errorBox: LockedError
        private let isCancelled: @Sendable () -> Bool
        private let onProgress: @Sendable (Double) -> Void
        private let queue = DispatchQueue(label: "com.imagemixer.deint.video")

        private var finished = false
        private var prevFrame: NV12Frame
        private var currFrame: NV12Frame?
        private var nextFrame: NV12Frame?
        private var pendingSecondField: (buffer: CVPixelBuffer, pts: CMTime)?
        private var lastEmittedPTS = CMTime.invalid

        init(
            output: AVAssetReaderTrackOutput,
            input: AVAssetWriterInput,
            adaptor: AVAssetWriterInputPixelBufferAdaptor,
            writer: AVAssetWriter,
            firstFrame: NV12Frame,
            startPTS: CMTime,
            totalSecs: Double,
            frameDur: CMTime,
            halfFrameDur: CMTime,
            mode: DeinterlaceMode,
            fieldOrder: FieldOrder,
            group: DispatchGroup,
            errorBox: LockedError,
            isCancelled: @escaping @Sendable () -> Bool,
            onProgress: @escaping @Sendable (Double) -> Void
        ) {
            self.output = output
            self.input = input
            self.adaptor = adaptor
            self.writer = writer
            self.prevFrame = firstFrame
            self.currFrame = firstFrame
            self.nextFrame = VideoDeinterlacer.readNextNV12Frame(from: output)
            self.startPTS = startPTS
            self.totalSecs = totalSecs
            self.frameDur = frameDur
            self.halfFrameDur = halfFrameDur
            self.mode = mode
            self.fieldOrder = fieldOrder
            self.group = group
            self.errorBox = errorBox
            self.isCancelled = isCancelled
            self.onProgress = onProgress
        }

        func start() {
            group.enter()
            input.requestMediaDataWhenReady(on: queue) { [self] in
                pump()
            }
        }

        private func resolveTopFieldFirst(_ frame: NV12Frame) -> Bool {
            switch fieldOrder {
            case .topFieldFirst:    return true
            case .bottomFieldFirst: return false
            case .auto:             return frame.topFieldFirstHint ?? true
            }
        }

        private func pump() {
            while input.isReadyForMoreMediaData && !finished {
                if isCancelled() || errorBox.hasError {
                    finish()
                    return
                }

                if let pending = pendingSecondField {
                    pendingSecondField = nil
                    if !adaptor.append(pending.buffer, withPresentationTime: pending.pts) {
                        errorBox.set(writer.error ?? ImageMixerError.exportFailed("Failed writing deinterlaced field."))
                        finish()
                        return
                    }
                    lastEmittedPTS = pending.pts
                    continue
                }

                guard let curr = currFrame else {
                    finish()
                    return
                }

                let next = nextFrame ?? curr
                let tff = resolveTopFieldFirst(curr)
                let basePTS = curr.pts.isValid ? curr.pts : (lastEmittedPTS.isValid ? CMTimeAdd(lastEmittedPTS, frameDur) : startPTS)

                do {
                    switch mode {
                    case .blend:
                        let pb = try VideoDeinterlacer.makeOutputBuffer(pool: adaptor.pixelBufferPool, template: curr)
                        VideoDeinterlacer.deinterlaceBlend(curr: curr, into: pb)
                        if !adaptor.append(pb, withPresentationTime: basePTS) {
                            throw writer.error ?? ImageMixerError.exportFailed("Failed appending blended frame.")
                        }
                        lastEmittedPTS = basePTS

                    case .yadif:
                        let pb = try VideoDeinterlacer.makeOutputBuffer(pool: adaptor.pixelBufferPool, template: curr)
                        VideoDeinterlacer.deinterlaceYADIF(prev: prevFrame, curr: curr, next: next, keepParity: tff ? 0 : 1, isSecondField: false, into: pb)
                        if !adaptor.append(pb, withPresentationTime: basePTS) {
                            throw writer.error ?? ImageMixerError.exportFailed("Failed appending YADIF frame.")
                        }
                        lastEmittedPTS = basePTS

                    case .bobDoubleRate:
                        let firstParity = tff ? 0 : 1
                        let secondParity = tff ? 1 : 0

                        let pb1 = try VideoDeinterlacer.makeOutputBuffer(pool: adaptor.pixelBufferPool, template: curr)
                        VideoDeinterlacer.deinterlaceYADIF(prev: prevFrame, curr: curr, next: next, keepParity: firstParity, isSecondField: false, into: pb1)

                        let pb2 = try VideoDeinterlacer.makeOutputBuffer(pool: adaptor.pixelBufferPool, template: curr)
                        VideoDeinterlacer.deinterlaceYADIF(prev: prevFrame, curr: curr, next: next, keepParity: secondParity, isSecondField: true, into: pb2)

                        let stepHalf: CMTime
                        if let nf = nextFrame, nf.pts.isValid && nf.pts > basePTS {
                            let delta = CMTimeSubtract(nf.pts, basePTS)
                            let halfDelta = CMTimeMultiplyByRatio(delta, multiplier: 1, divisor: 2)
                            stepHalf = (halfDelta.seconds > 0.002 && halfDelta.seconds < 0.1) ? halfDelta : halfFrameDur
                        } else {
                            stepHalf = halfFrameDur
                        }
                        let secondPTS = CMTimeAdd(basePTS, stepHalf)

                        if !adaptor.append(pb1, withPresentationTime: basePTS) {
                            throw writer.error ?? ImageMixerError.exportFailed("Failed appending Bob field 1.")
                        }
                        lastEmittedPTS = basePTS
                        pendingSecondField = (pb2, secondPTS)

                    case .off:
                        let pb = try VideoDeinterlacer.makeOutputBuffer(pool: adaptor.pixelBufferPool, template: curr)
                        VideoDeinterlacer.copyRawNV12(curr, into: pb)
                        if !adaptor.append(pb, withPresentationTime: basePTS) {
                            throw writer.error ?? ImageMixerError.exportFailed("Failed appending frame.")
                        }
                        lastEmittedPTS = basePTS
                    }

                    let elapsed = max(0.0, basePTS.seconds - startPTS.seconds)
                    onProgress(min(0.99, elapsed / totalSecs))
                } catch {
                    errorBox.set(error)
                    finish()
                    return
                }

                prevFrame = curr
                currFrame = nextFrame
                nextFrame = (nextFrame != nil) ? VideoDeinterlacer.readNextNV12Frame(from: output) : nil
            }
        }

        private func finish() {
            guard !finished else { return }
            finished = true
            input.markAsFinished()
            group.leave()
        }
    }

    private final class LockedError: @unchecked Sendable {
        private let lock = NSLock()
        private var err: Error?

        var hasError: Bool {
            lock.lock(); defer { lock.unlock() }
            return err != nil
        }

        var error: Error? {
            lock.lock(); defer { lock.unlock() }
            return err
        }

        func set(_ e: Error) {
            lock.lock()
            if err == nil { err = e }
            lock.unlock()
        }
    }
}
