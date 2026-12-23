import XCTest
import AVFoundation
@testable import ImageMixerCore

final class ImageMixerCoreTests: XCTestCase {

    // MARK: - 1. Unfinalized Sony DVD-RW (TmpFS v2 0x0020) End-to-End Parsing, Thumbnails & Exports

    func testUnfinalizedTmpFSV2EndToEnd() async throws {
        let isoData = try SyntheticDiscBuilder.buildUnfinalizedTmpFSV2Image(corruptAnchor: false)
        let tmpDir = FileManager.default.temporaryDirectory.appendingPathComponent("imx_test_v2_\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: tmpDir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: tmpDir) }

        let isoURL = tmpDir.appendingPathComponent("unfinalized_dvdrw.iso")
        try isoData.write(to: isoURL)

        let session = try HandycamDiscSession.openImage(url: isoURL)
        defer { session.close() }

        XCTAssertEqual(session.format, .unfinalizedDVDVideo)
        XCTAssertEqual(session.diagnostics.tmpFSVersion, 0x0020)
        XCTAssertEqual(session.diagnostics.tmpFSAnchorLBA, 0x2C0)
        XCTAssertEqual(session.diagnostics.tmpFSVmgiLBA, 0x320)
        XCTAssertEqual(session.clips.count, 3, "Expected 2 NTSC clips in VTS_01 + 1 PAL clip in VTS_02")

        // Verify Sony ARI_DATA per-clip timestamps & video/audio metadata
        let cal = Calendar(identifier: .gregorian)
        let c1 = session.clips[0]
        XCTAssertEqual(c1.video.standard, "NTSC")
        XCTAssertEqual(c1.video.width, 720)
        XCTAssertEqual(c1.video.height, 480)
        XCTAssertEqual(c1.video.aspectRatio, "4:3")
        XCTAssertEqual(c1.audio.codec, "AC-3")
        XCTAssertEqual(cal.component(.year, from: try XCTUnwrap(c1.recordedAt)), 2006)
        XCTAssertEqual(cal.component(.month, from: try XCTUnwrap(c1.recordedAt)), 7)
        XCTAssertEqual(cal.component(.day, from: try XCTUnwrap(c1.recordedAt)), 4)

        let c3 = session.clips[2]
        XCTAssertEqual(c3.video.standard, "PAL")
        XCTAssertEqual(c3.video.width, 720)
        XCTAssertEqual(c3.video.height, 576)
        XCTAssertEqual(c3.video.aspectRatio, "16:9")
        XCTAssertEqual(cal.component(.month, from: try XCTUnwrap(c3.recordedAt)), 8)

        // Verify native macOS AVFoundation thumbnail generation from real MPEG-2 stream
        let thumb = await ThumbnailGenerator.generateThumbnail(session: session, clip: c1)
        let cgImg = try XCTUnwrap(thumb, "Expected native AVFoundation MPEG-2 thumbnail")
        XCTAssertGreaterThan(cgImg.width, 0)
        XCTAssertGreaterThan(cgImg.height, 0)

        // Verify Lossless MPEG-2 export (.mpg)
        let mpgDir = tmpDir.appendingPathComponent("out_mpg")
        let mpgURLs = try await ClipExporter.exportClips(
            session: session,
            clips: [c1],
            destinationDirectory: mpgDir,
            options: ExportOptions(format: .losslessMPEG2, rebaseTimestamps: true, stripNavPacks: true),
            onProgress: { _ in }
        )
        XCTAssertEqual(mpgURLs.count, 1)
        let mpgAsset = AVURLAsset(url: mpgURLs[0])
        let mpgReadable = try await mpgAsset.load(.isReadable)
        let mpgTracks = try await mpgAsset.load(.tracks)
        XCTAssertTrue(mpgReadable, "Exported lossless .mpg must be natively readable on macOS")
        XCTAssertGreaterThanOrEqual(mpgTracks.count, 2, "Expected both MPEG-2 video and AC-3 audio tracks")

        // Verify native macOS hardware-accelerated MP4 (H.264 + AAC) export + metadata preservation!
        let mp4Dir = tmpDir.appendingPathComponent("out_mp4")
        let mp4URLs = try await ClipExporter.exportClips(
            session: session,
            clips: [c1],
            destinationDirectory: mp4Dir,
            options: ExportOptions(format: .mp4H264, preserveRecordingDate: true),
            onProgress: { _ in }
        )
        XCTAssertEqual(mp4URLs.count, 1)
        let mp4Asset = AVURLAsset(url: mp4URLs[0])
        let mp4Playable = try await mp4Asset.load(.isPlayable)
        let mp4Dur = try await mp4Asset.load(.duration)
        let mp4Tracks = try await mp4Asset.load(.tracks)
        let mp4Meta = try await mp4Asset.load(.commonMetadata)
        XCTAssertTrue(mp4Playable, "Exported MP4 must be playable")
        XCTAssertGreaterThan(mp4Dur.seconds, 0.2)
        XCTAssertGreaterThanOrEqual(mp4Tracks.count, 2, "Expected video + audio tracks in MP4")

        // Check embedded creationDate metadata & POSIX file date
        let hasCreationDateMeta = mp4Meta.contains(where: { $0.commonKey == .commonKeyCreationDate })
        XCTAssertTrue(hasCreationDateMeta, "Expected embedded .commonKeyCreationDate metadata for Apple Photos")
        let attrs = try FileManager.default.attributesOfItem(atPath: mp4URLs[0].path)
        let fsModDate = try XCTUnwrap(attrs[.modificationDate] as? Date)
        XCTAssertEqual(cal.component(.year, from: fsModDate), 2006)

        // Verify Combined multi-clip MP4 export (clip 1 + clip 2 stitched seamlessly!)
        let combinedDir = tmpDir.appendingPathComponent("out_combined")
        let combURLs = try await ClipExporter.exportClips(
            session: session,
            clips: [c1, session.clips[1]],
            destinationDirectory: combinedDir,
            options: ExportOptions(format: .mp4H264, combineIntoSingleFile: true, combinedFileName: "MergedHoliday"),
            onProgress: { _ in }
        )
        XCTAssertEqual(combURLs.count, 1)
        XCTAssertEqual(combURLs[0].lastPathComponent, "MergedHoliday.mp4")
        let combDur = try await AVURLAsset(url: combURLs[0]).load(.duration)
        XCTAssertGreaterThan(combDur.seconds, mp4Dur.seconds, "Combined MP4 duration should exceed single clip duration")

        // Verify Raw Virtual VIDEO_TS export
        let vtsExportDir = tmpDir.appendingPathComponent("out_vts")
        let vtsFiles = try ClipExporter.exportVirtualFiles(
            session: session,
            to: vtsExportDir,
            onProgress: { _, _ in }
        )
        XCTAssertGreaterThanOrEqual(vtsFiles.count, 6)
        XCTAssertTrue(FileManager.default.fileExists(atPath: vtsExportDir.appendingPathComponent("VIDEO_TS/VTS_01_0.IFO").path))
        XCTAssertTrue(FileManager.default.fileExists(atPath: vtsExportDir.appendingPathComponent("VIDEO_TS/VTS_01_1.VOB").path))

        // Verify opening that exported VIDEO_TS folder directly via openFolder!
        let folderSession = try HandycamDiscSession.openFolder(url: vtsExportDir)
        XCTAssertEqual(folderSession.clips.count, 3)
        folderSession.close()
    }

    // MARK: - 2. Corrupt-Anchor DVD-RW Fallback Reverse Scan (0x6E0..0x500 / 0x4E0..0x300)

    func testCorruptAnchorReverseRecoveryScan() throws {
        let isoData = try SyntheticDiscBuilder.buildUnfinalizedTmpFSV2Image(corruptAnchor: true)
        let reader = MockSCSIDiscReader(sourceName: "CorruptAnchor.iso", imageData: isoData)
        let session = try HandycamDiscSession.openSectorReader(reader)
        defer { session.close() }

        XCTAssertEqual(session.format, .unfinalizedDVDVideo)
        XCTAssertNil(session.diagnostics.tmpFSAnchorLBA)
        XCTAssertEqual(session.diagnostics.tmpFSVmgiLBA, 0x320)
        XCTAssertEqual(session.clips.count, 3)
    }

    // MARK: - 3. Unfinalized Sony DVD+RW (TmpFS v1 0x0010 Direct at 0x2C0)

    func testUnfinalizedTmpFSV1() throws {
        let isoData = try SyntheticDiscBuilder.buildUnfinalizedTmpFSV1Image()
        let reader = MockSCSIDiscReader(sourceName: "DVDPlusRW_v1.iso", imageData: isoData)
        let session = try HandycamDiscSession.openSectorReader(reader)
        defer { session.close() }

        XCTAssertEqual(session.format, .unfinalizedDVDVideo)
        XCTAssertEqual(session.diagnostics.tmpFSVersion, 0x0010)
        XCTAssertEqual(session.diagnostics.tmpFSVmgiLBA, 0x2C0)
        XCTAssertEqual(session.clips.count, 1)
        let cal = Calendar(identifier: .gregorian)
        XCTAssertEqual(cal.component(.year, from: try XCTUnwrap(session.clips[0].recordedAt)), 2005)
    }

    // MARK: - 4. Unfinalized Incremental DVD-R (Multi-Track SCSI READ TRACK INFO)

    func testUnfinalizedDVDRMultiTrackSCSI() throws {
        let mockReader = try SyntheticDiscBuilder.buildUnfinalizedDVDRMockReader()
        let session = try HandycamDiscSession.openSectorReader(mockReader)
        defer { session.close() }

        XCTAssertEqual(session.format, .unfinalizedDVDVideo)
        XCTAssertEqual(session.diagnostics.tmpFSVmgiLBA, 0x900)
        XCTAssertEqual(session.diagnostics.tracks.count, 2)
        XCTAssertEqual(session.clips.count, 1)
        let cal = Calendar(identifier: .gregorian)
        XCTAssertEqual(cal.component(.year, from: try XCTUnwrap(session.clips[0].recordedAt)), 2007)
    }

    // MARK: - 5. Finalized ISO-9660 DVD-Video

    func testFinalizedISO9660DVDVideo() throws {
        let isoData = try SyntheticDiscBuilder.buildFinalizedISO9660Image()
        let reader = MockSCSIDiscReader(sourceName: "FinalizedISO.iso", imageData: isoData)
        let session = try HandycamDiscSession.openSectorReader(reader)
        defer { session.close() }

        XCTAssertEqual(session.format, .finalizedDVDVideo)
        XCTAssertEqual(session.clips.count, 1)
        let cal = Calendar(identifier: .gregorian)
        XCTAssertEqual(cal.component(.year, from: try XCTUnwrap(session.clips[0].recordedAt)), 2008)
    }

    // MARK: - 6. UDF 2.00 DVD-VR (`DVD_RTAV/VR_MANGR.IFO` + `VR_MOVIE.VRO`)

    func testUDFDVDVRDiscParsingAndExport() async throws {
        let isoData = try SyntheticDiscBuilder.buildUDFDVDVRImage()
        let reader = MockSCSIDiscReader(sourceName: "HandycamVR.iso", imageData: isoData)
        let session = try HandycamDiscSession.openSectorReader(reader)
        defer { session.close() }

        XCTAssertEqual(session.format, .dvdVR)
        XCTAssertEqual(session.clips.count, 1)
        XCTAssertEqual(session.clips[0].title, "Family Holiday VR")
        let cal = Calendar(identifier: .gregorian)
        XCTAssertEqual(cal.component(.year, from: try XCTUnwrap(session.clips[0].recordedAt)), 2006)
        XCTAssertEqual(cal.component(.month, from: try XCTUnwrap(session.clips[0].recordedAt)), 11)

        // Verify exporting VR clip directly to MP4!
        let tmpDir = FileManager.default.temporaryDirectory.appendingPathComponent("imx_test_vr_\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: tmpDir) }
        let urls = try await ClipExporter.exportClips(
            session: session,
            clips: session.clips,
            destinationDirectory: tmpDir,
            options: ExportOptions(format: .mp4H264),
            onProgress: { _ in }
        )
        XCTAssertEqual(urls.count, 1)
        let playable = try await AVURLAsset(url: urls[0]).load(.isPlayable)
        XCTAssertTrue(playable)
    }

    // MARK: - 7. Raw MPEG-2 Deep Recovery Scanner

    func testRawRecoveryScanner() throws {
        let isoData = try SyntheticDiscBuilder.buildRawRecoveryOnlyImage()
        let reader = MockSCSIDiscReader(sourceName: "DamagedRaw.iso", imageData: isoData)
        let session = try HandycamDiscSession.openSectorReader(reader, allowRawRecoveryScan: true)
        defer { session.close() }

        XCTAssertEqual(session.format, .rawRecovery)
        XCTAssertEqual(session.clips.count, 1)
        XCTAssertGreaterThanOrEqual(session.clips[0].totalSectors, 100)
    }

    // MARK: - 8. MPEG-2 Timestamp Rebaser Unit Verification

    func testMPEG2RebaserZeroAnchorAndDiscontinuity() {
        func makeVideoPack(scr: UInt64, pts: UInt64, dts: UInt64) -> Data {
            var p = [UInt8](repeating: 0, count: 2048)
            p[0] = 0x00; p[1] = 0x00; p[2] = 0x01; p[3] = 0xBA
            MPEG2Rebaser.encodeSCR(base: scr, ext: 123, into: &p, at: 4)
            p[13] = 0xF8 // 0 stuffing
            // Video PES (0xE0) with PTS + DTS
            p[14] = 0x00; p[15] = 0x00; p[16] = 0x01; p[17] = 0xE0
            p[18] = 0x07; p[19] = 0xEA
            p[20] = 0x80 // MPEG-2 PES
            p[21] = 0xC0 // PTS + DTS
            p[22] = 0x0A // 10 bytes header data
            MPEG2Rebaser.encodePTS(pts, prefix: 0x30, into: &p, at: 23)
            MPEG2Rebaser.encodePTS(dts, prefix: 0x10, into: &p, at: 28)
            return Data(p)
        }

        let rebaser = MPEG2Rebaser(rebaseTimestamps: true, stripNavPacks: true)
        let nav = SyntheticDiscBuilder.makeDVDNavPack(lba: 5)
        let p1 = makeVideoPack(scr: 900_000, pts: 927_000, dts: 924_000)
        let p2 = makeVideoPack(scr: 909_000, pts: 936_000, dts: 933_000)
        // Simulate STC reset back to 45_000 (cell/clip boundary)
        let p3 = makeVideoPack(scr: 45_000, pts: 72_000, dts: 69_000)

        var stream = Data()
        stream.append(nav)
        stream.append(p1)
        stream.append(p2)
        stream.append(p3)

        let out = rebaser.process(stream)
        XCTAssertEqual(rebaser.navPacksStripped, 1)
        XCTAssertEqual(rebaser.discontinuitiesHandled, 1)
        XCTAssertEqual(out.count, 3 * 2048)

        let b1 = [UInt8](out[0..<2048])
        let b2 = [UInt8](out[2048..<4096])
        let b3 = [UInt8](out[4096..<6144])

        XCTAssertEqual(MPEG2Rebaser.decodeSCR(b1, at: 4).base, 0)
        XCTAssertEqual(MPEG2Rebaser.decodeSCR(b1, at: 4).ext, 123)
        XCTAssertEqual(MPEG2Rebaser.decodePTS(b1, at: 23), 27_000)
        XCTAssertEqual(MPEG2Rebaser.decodePTS(b1, at: 28), 24_000)

        XCTAssertEqual(MPEG2Rebaser.decodeSCR(b2, at: 4).base, 9_000)
        XCTAssertEqual(MPEG2Rebaser.decodePTS(b2, at: 23), 36_000)

        // After discontinuity, SCR & PTS must strictly increase past p2's max PTS (36_000)
        let scr3 = MPEG2Rebaser.decodeSCR(b3, at: 4).base
        let pts3 = MPEG2Rebaser.decodePTS(b3, at: 23)
        XCTAssertGreaterThan(scr3, 36_000)
        XCTAssertEqual(pts3 - scr3, 27_000, "Relative PTS-SCR A/V sync offset must be preserved across cell reset")
    }

    // MARK: - 9. Deinterlacing Modes (Bob 2x 50p/59.94p, Motion-Adaptive YADIF, Blend, Off)

    func testDeinterlaceModesEndToEndAndMotionRemoval() async throws {
        // 9a. Synthetic combing check: static vs moving alternating scanlines
        let w = 16, h = 16
        func makeFrame(evenVal: UInt8, oddVal: UInt8) -> VideoDeinterlacer.NV12Frame {
            var y = [UInt8](repeating: 0, count: w * h)
            for row in 0..<h {
                let val = (row % 2 == 0) ? evenVal : oddVal
                for col in 0..<w { y[row * w + col] = val }
            }
            let uv = [UInt8](repeating: 128, count: w * (h / 2))
            return VideoDeinterlacer.NV12Frame(
                width: w, height: h, yBytesPerRow: w,
                uvWidth: w / 2, uvHeight: h / 2, uvBytesPerRow: w,
                yPlane: y, uvPlane: uv, pts: .zero, topFieldFirstHint: true, colorAttachments: nil
            )
        }

        var pbOpt: CVPixelBuffer?
        XCTAssertEqual(CVPixelBufferCreate(kCFAllocatorDefault, w, h, kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange, nil, &pbOpt), kCVReturnSuccess)
        let pb = try XCTUnwrap(pbOpt)

        // Moving scene (prev odd=20, curr even=200, curr odd=220 -> large temporal diff on odd rows):
        // Keeping even rows (200) should interpolate odd rows spatially to ~200 (removing comb!).
        let prevMove = makeFrame(evenVal: 40, oddVal: 20)
        let currMove = makeFrame(evenVal: 200, oddVal: 20)
        let nextMove = makeFrame(evenVal: 200, oddVal: 200)
        VideoDeinterlacer.deinterlaceYADIF(prev: prevMove, curr: currMove, next: nextMove, keepParity: 0, isSecondField: false, into: pb)
        CVPixelBufferLockBaseAddress(pb, .readOnly)
        let stride = CVPixelBufferGetBytesPerRowOfPlane(pb, 0)
        let ptr = try XCTUnwrap(CVPixelBufferGetBaseAddressOfPlane(pb, 0)?.assumingMemoryBound(to: UInt8.self))
        let midOdd = ptr[5 * stride + 8]
        CVPixelBufferUnlockBaseAddress(pb, .readOnly)
        XCTAssertGreaterThan(midOdd, 150, "YADIF must eliminate moving combing on interpolated odd scanline")

        // Static scene (prev == curr == next): must preserve fine alternating horizontal pattern!
        let staticF = makeFrame(evenVal: 200, oddVal: 40)
        VideoDeinterlacer.deinterlaceYADIF(prev: staticF, curr: staticF, next: staticF, keepParity: 0, isSecondField: false, into: pb)
        CVPixelBufferLockBaseAddress(pb, .readOnly)
        let staticOdd = ptr[5 * stride + 8]
        CVPixelBufferUnlockBaseAddress(pb, .readOnly)
        XCTAssertEqual(staticOdd, 40, "YADIF must preserve full vertical resolution in static areas")

        // 9b. Real PAL 576i MPEG-2 -> Bob 2x (50p), YADIF (25p), Blend (25p) MP4 exports!
        let isoData = try SyntheticDiscBuilder.buildUnfinalizedTmpFSV2Image(corruptAnchor: false)
        let tmpDir = FileManager.default.temporaryDirectory.appendingPathComponent("imx_deint_test_\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: tmpDir, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: tmpDir) }

        let isoURL = tmpDir.appendingPathComponent("disc.iso")
        try isoData.write(to: isoURL)
        let session = try HandycamDiscSession.openImage(url: isoURL)
        defer { session.close() }

        let palClip = session.clips[2] // PAL 720x576 25i
        for mode in [DeinterlaceMode.bobDoubleRate, .yadif, .blend] {
            let outDir = tmpDir.appendingPathComponent("out_\(mode.shortName.prefix(3))")
            let urls = try await ClipExporter.exportClips(
                session: session,
                clips: [palClip],
                destinationDirectory: outDir,
                options: ExportOptions(format: .mp4H264, deinterlaceMode: mode, fieldOrder: .topFieldFirst, preserveRecordingDate: true),
                onProgress: { _ in }
            )
            XCTAssertEqual(urls.count, 1)
            let asset = AVURLAsset(url: urls[0])
            let playable = try await asset.load(.isPlayable)
            let vTracks = try await asset.loadTracks(withMediaType: .video)
            let vTrack = try XCTUnwrap(vTracks.first)
            let fps = try await vTrack.load(.nominalFrameRate)
            let aTracks = try await asset.loadTracks(withMediaType: .audio)
            XCTAssertTrue(playable, "Deinterlaced (\(mode.shortName)) MP4 must be playable")
            XCTAssertGreaterThanOrEqual(aTracks.count, 1, "Deinterlaced MP4 must retain audio track")
            if mode == .bobDoubleRate {
                XCTAssertGreaterThan(fps, 40.0, "Bob 2x PAL export should be ~50 fps (got \(fps))")
            } else {
                XCTAssertLessThan(fps, 35.0, "\(mode.shortName) PAL export should preserve ~25 fps (got \(fps))")
            }
        }
    }

    // MARK: - 10. Live macOS IOKit Optical Drive Enumeration Smoke Test

    func testLiveMacOSOpticalDriveDiscoveryDoesNotCrash() {
        let drives = OpticalDriveManager.discoverDrives()
        // On a Mac without a DVD drive attached this is empty; if a drive is attached it populates valid info.
        for d in drives {
            XCTAssertNotEqual(d.id, 0)
        }
    }
}
