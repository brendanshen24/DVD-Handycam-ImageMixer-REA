import Foundation

/// High-level opened Handycam disc session (from live macOS SCSI optical drive, raw disc image, or folder/volume).
public final class HandycamDiscSession: @unchecked Sendable {
    public let sourceTitle: String
    public let format: DiscFormat
    public let clips: [HandycamClip]
    public let diagnostics: DiscDiagnostics
    public let fileSystem: DiscFileSystem?
    public let sectorReader: DiscSectorReader?

    private init(
        sourceTitle: String,
        format: DiscFormat,
        clips: [HandycamClip],
        diagnostics: DiscDiagnostics,
        fileSystem: DiscFileSystem?,
        sectorReader: DiscSectorReader?
    ) {
        self.sourceTitle = sourceTitle
        self.format = format
        self.clips = clips
        self.diagnostics = diagnostics
        self.fileSystem = fileSystem
        self.sectorReader = sectorReader
    }

    deinit {
        close()
    }

    /// Whether this session is reading directly from a physical optical SCSI drive (where seeks are expensive).
    public var isPhysicalOpticalDrive: Bool {
        !diagnostics.scsiVendor.isEmpty || !diagnostics.scsiProduct.isEmpty
    }

    public func close() {
        sectorReader?.close()
    }

    public func eject() -> Bool {
        sectorReader?.eject() ?? false
    }

    // MARK: - Open Entry Points

    /// Opens a live macOS optical drive (Sony DVD Handycam or any USB/SATA DVD drive).
    /// Automatically chooses mounted folder reading if finalized & mounted (unless `forceRawSCSI`),
    /// or acquires exclusive `SCSITaskDeviceInterface` for unfinalized discs!
    public static func openDrive(
        _ drive: OpticalDriveInfo,
        forceRawSCSI: Bool = false,
        allowRawRecoveryScan: Bool = false
    ) throws -> HandycamDiscSession {
        // Fast path for finalized / mounted discs when macOS already mounted VIDEO_TS or DVD_RTAV
        if !forceRawSCSI && !allowRawRecoveryScan && !drive.mountPath.isEmpty {
            let volURL = URL(fileURLWithPath: drive.mountPath)
            let vtsURL = volURL.appendingPathComponent("VIDEO_TS")
            let vrURL = volURL.appendingPathComponent("DVD_RTAV")
            if FileManager.default.fileExists(atPath: vtsURL.path) || FileManager.default.fileExists(atPath: vrURL.path) {
                if let session = try? openFolder(url: volURL, overrideTitle: drive.displayName) {
                    return session
                }
            }
        }

        // Primary Handycam path: acquire exclusive IOKit SCSITaskDeviceInterface for raw READ(10)
        do {
            let scsi = try SCSIDiscSectorReader(drive: drive, attemptUnmountIfBusy: true)
            let cached = CachedSectorReader(wrapping: scsi, cacheSectorCount: 512)
            return try openSectorReader(
                cached,
                sourceTitle: drive.displayName,
                allowRawRecoveryScan: allowRawRecoveryScan
            )
        } catch let scsiErr {
            // Secondary fallback: try raw /dev/rdiskN if BSD device exists
            if !drive.bsdName.isEmpty, let bsdReader = try? RawBSDDeviceSectorReader(bsdName: drive.bsdName) {
                let cached = CachedSectorReader(wrapping: bsdReader, cacheSectorCount: 512)
                if let sess = try? openSectorReader(
                    cached,
                    sourceTitle: drive.displayName,
                    allowRawRecoveryScan: allowRawRecoveryScan
                ) {
                    return sess
                }
                cached.close()
            }
            throw scsiErr
        }
    }

    /// Opens a raw disc image file (`.iso`, `.img`, `.bin`, `.cdr`) — supports both unfinalized TmpFS and finalized UDF/ISO images.
    public static func openImage(url: URL, allowRawRecoveryScan: Bool = false) throws -> HandycamDiscSession {
        let img = try FileImageSectorReader(url: url)
        let cached = CachedSectorReader(wrapping: img, cacheSectorCount: 512)
        return try openSectorReader(
            cached,
            sourceTitle: url.lastPathComponent,
            allowRawRecoveryScan: allowRawRecoveryScan
        )
    }

    /// Opens a mounted DVD volume or local folder containing `VIDEO_TS` or `DVD_RTAV`.
    public static func openFolder(url: URL, overrideTitle: String? = nil) throws -> HandycamDiscSession {
        let fs = LocalDirectoryFileSystem(rootURL: url)
        var diag = DiscDiagnostics(sourceDescription: url.path)
        diag.virtualFiles = fs.allFiles

        // Check DVD-VR first (DVD_RTAV/VR_MANGR.IFO)
        if fs.fileExists("DVD_RTAV/VR_MANGR.IFO") || fs.fileExists("DVD_RTAV/VR_MANGR.BUP") {
            let clips = DVDVRParser.parseClips(fs: fs, notes: &diag.notes)
            if !clips.isEmpty {
                return HandycamDiscSession(
                    sourceTitle: overrideTitle ?? url.lastPathComponent,
                    format: .dvdVR,
                    clips: clips,
                    diagnostics: diag,
                    fileSystem: fs,
                    sectorReader: nil
                )
            }
        }

        // Check DVD-Video (VIDEO_TS)
        if fs.fileExists("VIDEO_TS/VIDEO_TS.IFO") || fs.fileExists("VIDEO_TS/VTS_01_0.IFO") || fs.fileExists("VIDEO_TS/VTS_01_1.VOB") {
            let fmt: DiscFormat = fs.fileExists("VIDEO_TS/VIDEO_TS.IFO") ? .finalizedDVDVideo : .unfinalizedDVDVideo
            let clips = DVDVideoParser.parseClips(fs: fs, format: fmt, notes: &diag.notes)
            if !clips.isEmpty {
                return HandycamDiscSession(
                    sourceTitle: overrideTitle ?? url.lastPathComponent,
                    format: fmt,
                    clips: clips,
                    diagnostics: diag,
                    fileSystem: fs,
                    sectorReader: nil
                )
            }
        }

        throw ImageMixerError.unsupportedDiscFormat("No VIDEO_TS or DVD_RTAV structure found in \(url.lastPathComponent).")
    }

    /// Core detection pipeline over any `DiscSectorReader` (live SCSI drive, mock SCSI transport, or raw image).
    public static func openSectorReader(
        _ reader: DiscSectorReader,
        sourceTitle: String? = nil,
        allowRawRecoveryScan: Bool = false
    ) throws -> HandycamDiscSession {
        var diag = DiscDiagnostics(sourceDescription: sourceTitle ?? reader.sourceName)
        if let inq = reader.inquiryStrings() {
            diag.scsiVendor = inq.vendor
            diag.scsiProduct = inq.product
            diag.scsiRevision = inq.revision
        }
        if let di = reader.readDiscInformation() {
            diag.mediaStatus = di
            let maxT = min(di.lastTrack, 99)
            if maxT >= 1 {
                for t in max(1, di.firstTrack)...maxT {
                    if let ti = reader.readTrackInformation(track: t) {
                        diag.tracks.append(ti)
                    }
                }
            }
        }

        // 1. Check Sony Unfinalized DVD-Video (`TmpFS`: DVD-RW, DVD+RW, DVD-R) FIRST!
        if let tmpfs = TmpFSParser.probe(reader: reader) {
            diag.tmpFSVersion = tmpfs.version
            diag.tmpFSAnchorLBA = tmpfs.anchorLBA
            diag.tmpFSVmgiLBA = tmpfs.vmgiLBA
            diag.notes.append(contentsOf: tmpfs.notes)
            diag.virtualFiles = tmpfs.files

            let fs = SectorBackedFileSystem(kindDescription: "Sony TmpFS", reader: reader, virtualFiles: tmpfs.files)
            let clips = DVDVideoParser.parseClips(fs: fs, format: .unfinalizedDVDVideo, notes: &diag.notes)
            if !clips.isEmpty {
                return HandycamDiscSession(
                    sourceTitle: sourceTitle ?? reader.sourceName,
                    format: .unfinalizedDVDVideo,
                    clips: clips,
                    diagnostics: diag,
                    fileSystem: fs,
                    sectorReader: reader
                )
            }
        }

        // 2. Check UDF (ECMA-167 v1.02/1.50/2.00/2.01 + VAT) or ISO-9660 directly over raw sectors
        if let fsParsed = UDFISOParser.parse(reader: reader) {
            diag.notes.append(contentsOf: fsParsed.notes)
            let fs = SectorBackedFileSystem(kindDescription: fsParsed.fsType, reader: reader, nodes: fsParsed.nodes)
            diag.virtualFiles = fs.allFiles

            // 2a. DVD-VR (`DVD_RTAV/VR_MANGR.IFO`) — works for unfinalized & finalized DVD-RW VR discs!
            if fs.fileExists("DVD_RTAV/VR_MANGR.IFO") || fs.fileExists("DVD_RTAV/VR_MANGR.BUP") {
                let clips = DVDVRParser.parseClips(fs: fs, notes: &diag.notes)
                if !clips.isEmpty {
                    return HandycamDiscSession(
                        sourceTitle: sourceTitle ?? reader.sourceName,
                        format: .dvdVR,
                        clips: clips,
                        diagnostics: diag,
                        fileSystem: fs,
                        sectorReader: reader
                    )
                }
            }

            // 2b. Finalized DVD-Video (`VIDEO_TS`)
            if fs.fileExists("VIDEO_TS/VIDEO_TS.IFO") || fs.fileExists("VIDEO_TS/VTS_01_0.IFO") || fs.fileExists("VIDEO_TS/VTS_01_1.VOB") {
                let clips = DVDVideoParser.parseClips(fs: fs, format: .finalizedDVDVideo, notes: &diag.notes)
                if !clips.isEmpty {
                    return HandycamDiscSession(
                        sourceTitle: sourceTitle ?? reader.sourceName,
                        format: .finalizedDVDVideo,
                        clips: clips,
                        diagnostics: diag,
                        fileSystem: fs,
                        sectorReader: reader
                    )
                }
            }
        }

        // 3. Optional deep raw sector recovery scan for damaged/corrupt discs
        if allowRawRecoveryScan {
            diag.notes.append("No TmpFS/UDF/ISO filesystem detected; running raw MPEG-2 NAV pack recovery scan...")
            let clips = RawRecoveryScanner.scan(reader: reader)
            if !clips.isEmpty {
                diag.notes.append("Raw recovery scan found \(clips.count) MPEG-2 video sequence(s)")
                return HandycamDiscSession(
                    sourceTitle: sourceTitle ?? reader.sourceName,
                    format: .rawRecovery,
                    clips: clips,
                    diagnostics: diag,
                    fileSystem: nil,
                    sectorReader: reader
                )
            }
        }

        reader.close()
        throw ImageMixerError.unsupportedDiscFormat(
            "No Sony TmpFS, DVD-Video, or DVD-VR structure was found on \(sourceTitle ?? reader.sourceName). " +
            "If the disc is damaged or uses an unusual layout, try Deep Recovery Scan."
        )
    }

    // MARK: - Sector Streaming Helper

    /// Streams raw 2048-byte sectors for a `HandycamClip` in 128 KB (64-sector) chunks to a caller handler.
    public func streamClipSectors(
        _ clip: HandycamClip,
        chunkSectors: Int = 64,
        isCancelled: () -> Bool = { false },
        onChunk: (Data, UInt64, UInt64) throws -> Void
    ) throws {
        let totalBytes = clip.totalBytes
        var processedBytes: UInt64 = 0

        for span in clip.spans {
            if isCancelled() { throw ImageMixerError.cancelled }

            if span.isRawDiscLBA {
                guard let rdr = sectorReader else {
                    throw ImageMixerError.exportFailed("Raw sector reader unavailable")
                }
                var done: UInt32 = 0
                while done < span.sectorCount {
                    if isCancelled() { throw ImageMixerError.cancelled }
                    let n = Int(min(UInt32(chunkSectors), span.sectorCount - done))
                    let chunk = try rdr.readSectors(lba: span.startSector &+ done, count: n)
                    processedBytes += UInt64(chunk.count)
                    try onChunk(chunk, processedBytes, totalBytes)
                    done &+= UInt32(n)
                }
            } else if let path = span.filePath {
                guard let fs = fileSystem else {
                    throw ImageMixerError.exportFailed("Disc filesystem unavailable")
                }
                var done: UInt32 = 0
                while done < span.sectorCount {
                    if isCancelled() { throw ImageMixerError.cancelled }
                    let n = Int(min(UInt32(chunkSectors), span.sectorCount - done))
                    let chunk = try fs.readFile(path, offset: UInt64(span.startSector &+ done) * 2048, length: n * 2048)
                    if chunk.isEmpty { break }
                    processedBytes += UInt64(chunk.count)
                    try onChunk(chunk, processedBytes, totalBytes)
                    done &+= UInt32(n)
                }
            } else {
                guard let fs = fileSystem else {
                    throw ImageMixerError.exportFailed("Disc filesystem unavailable")
                }
                let vobReader = VTSVOBSpanReader(fs: fs, vtsNumber: span.vtsNumber)
                var done: UInt32 = 0
                while done < span.sectorCount {
                    if isCancelled() { throw ImageMixerError.cancelled }
                    let n = Int(min(UInt32(chunkSectors), span.sectorCount - done))
                    let chunk = try vobReader.readSectors(vtsSectorOffset: span.startSector &+ done, count: n)
                    if chunk.isEmpty { break }
                    processedBytes += UInt64(chunk.count)
                    try onChunk(chunk, processedBytes, totalBytes)
                    done &+= UInt32(n)
                }
            }
        }
    }

    /// Reads the leading VOBU(s) of a clip (default 256 sectors = 512 KB, clamped to clip length) for fast thumbnail generation.
    public func readClipLeadSample(_ clip: HandycamClip, maxSectors: Int = 256) throws -> Data {
        guard let first = clip.spans.first else { return Data() }
        let take = min(maxSectors, Int(first.sectorCount))
        if first.isRawDiscLBA {
            guard let rdr = sectorReader else { return Data() }
            return try rdr.readSectors(lba: first.startSector, count: take)
        } else if let path = first.filePath {
            guard let fs = fileSystem else { return Data() }
            return try fs.readFile(path, offset: UInt64(first.startSector) * 2048, length: take * 2048)
        } else {
            guard let fs = fileSystem else { return Data() }
            let vobReader = VTSVOBSpanReader(fs: fs, vtsNumber: first.vtsNumber)
            return try vobReader.readSectors(vtsSectorOffset: first.startSector, count: take)
        }
    }
}
