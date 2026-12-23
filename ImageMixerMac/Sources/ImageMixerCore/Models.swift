import Foundation

public enum DiscFormat: String, Codable, Sendable {
    case unfinalizedDVDVideo = "Unfinalized DVD-Video (TmpFS)"
    case finalizedDVDVideo   = "Finalized DVD-Video"
    case dvdVR               = "DVD-VR (VR Mode)"
    case rawRecovery         = "Raw MPEG-2 Recovery Scan"
    case unknown             = "Unknown Format"

    public var isUnfinalized: Bool {
        self == .unfinalizedDVDVideo || self == .rawRecovery
    }

    public var badgeText: String {
        switch self {
        case .unfinalizedDVDVideo: return "Unfinalized (TmpFS)"
        case .finalizedDVDVideo:   return "DVD-Video"
        case .dvdVR:               return "DVD-VR"
        case .rawRecovery:         return "Raw Recovery"
        case .unknown:             return "Unknown"
        }
    }
}

public struct OpticalDriveInfo: Identifiable, Hashable, Sendable {
    public let id: UInt64           // IORegistry entry ID
    public let vendor: String
    public let product: String
    public let revision: String
    public let bsdName: String
    public let mountPath: String
    public let usbVendorID: UInt16
    public let usbProductID: UInt16
    public let isSonyHandycam: Bool
    public let hasMedia: Bool
    public let exclusiveAvailable: Bool

    public init(
        id: UInt64,
        vendor: String,
        product: String,
        revision: String,
        bsdName: String,
        mountPath: String,
        usbVendorID: UInt16,
        usbProductID: UInt16,
        isSonyHandycam: Bool,
        hasMedia: Bool,
        exclusiveAvailable: Bool
    ) {
        self.id = id
        self.vendor = vendor
        self.product = product
        self.revision = revision
        self.bsdName = bsdName
        self.mountPath = mountPath
        self.usbVendorID = usbVendorID
        self.usbProductID = usbProductID
        self.isSonyHandycam = isSonyHandycam
        self.hasMedia = hasMedia
        self.exclusiveAvailable = exclusiveAvailable
    }

    public var displayName: String {
        if isSonyHandycam {
            if product.uppercased().contains("DDX") {
                return "Sony DVD Handycam (\(product))"
            }
            return "Sony DVD Handycam"
        }
        return "\(vendor) \(product)".trimmingCharacters(in: .whitespaces)
    }

    public var subtitle: String {
        var parts: [String] = []
        if !revision.isEmpty { parts.append("Rev \(revision)") }
        if !bsdName.isEmpty { parts.append("/dev/\(bsdName)") }
        if !mountPath.isEmpty { parts.append(URL(fileURLWithPath: mountPath).lastPathComponent) }
        if usbVendorID != 0 {
            parts.append(String(format: "USB %04X:%04X", usbVendorID, usbProductID))
        }
        return parts.joined(separator: " • ")
    }
}

public struct VideoAttributes: Hashable, Sendable {
    public let standard: String        // "NTSC" or "PAL"
    public let width: Int
    public let height: Int
    public let aspectRatio: String     // "4:3" or "16:9"
    public let frameRate: Double       // 29.97 or 25.0
    public let codec: String           // "MPEG-2" or "MPEG-1"

    public init(standard: String, width: Int, height: Int, aspectRatio: String, frameRate: Double, codec: String = "MPEG-2") {
        self.standard = standard
        self.width = width
        self.height = height
        self.aspectRatio = aspectRatio
        self.frameRate = frameRate
        self.codec = codec
    }

    public var resolutionText: String { "\(width)x\(height)" }
}

public struct AudioAttributes: Hashable, Sendable {
    public let codec: String           // "AC-3", "LPCM", "MPEG Audio", "DTS"
    public let sampleRateHz: Int       // 48000 or 96000
    public let channels: Int           // 2, 6, etc.

    public init(codec: String, sampleRateHz: Int, channels: Int) {
        self.codec = codec
        self.sampleRateHz = sampleRateHz
        self.channels = channels
    }

    public var summary: String {
        let ch = channels == 1 ? "Mono" : (channels == 2 ? "Stereo" : "\(channels)ch")
        let khz = sampleRateHz / 1000
        return "\(codec) \(khz)kHz \(ch)"
    }
}

public struct ClipSectorSpan: Hashable, Sendable {
    /// Virtual filename inside the disc filesystem (e.g. "VIDEO_TS/VTS_01_1.VOB" or "DVD_RTAV/VR_MOVIE.VRO")
    /// OR nil if raw LBA span directly on the disc.
    public let vtsNumber: Int          // 1..99 for DVD-Video (spans VTS_XX_1..9.VOB), 0 for VR / Raw
    public let filePath: String?       // Used for DVD-VR ("DVD_RTAV/VR_MOVIE.VRO") or single-file
    public let startSector: UInt32     // Sector offset within the VTS VOB set, VRO file, or raw disc
    public let sectorCount: UInt32     // Number of 2048-byte sectors
    public let isRawDiscLBA: Bool      // True if startSector is an absolute disc LBA

    public init(vtsNumber: Int, filePath: String? = nil, startSector: UInt32, sectorCount: UInt32, isRawDiscLBA: Bool = false) {
        self.vtsNumber = vtsNumber
        self.filePath = filePath
        self.startSector = startSector
        self.sectorCount = sectorCount
        self.isRawDiscLBA = isRawDiscLBA
    }

    public var byteLength: UInt64 { UInt64(sectorCount) * 2048 }
}

public struct HandycamClip: Identifiable, Hashable, Sendable {
    public let id: String
    public let index: Int              // 1-based display index
    public let title: String           // e.g. "Clip 01" or "Title 1 - Scene 1"
    public let vtsNumber: Int          // 1..99 (0 for VR/Raw)
    public let titleNumber: Int
    public let chapterNumber: Int
    public let recordedAt: Date?
    public let durationSeconds: Double
    public let timecodeString: String  // "HH:MM:SS:FF" matching ImageMixer
    public let video: VideoAttributes
    public let audio: AudioAttributes
    public let spans: [ClipSectorSpan]
    public let isStillImage: Bool
    public let discFormat: DiscFormat

    public init(
        id: String,
        index: Int,
        title: String,
        vtsNumber: Int,
        titleNumber: Int,
        chapterNumber: Int,
        recordedAt: Date?,
        durationSeconds: Double,
        timecodeString: String,
        video: VideoAttributes,
        audio: AudioAttributes,
        spans: [ClipSectorSpan],
        isStillImage: Bool = false,
        discFormat: DiscFormat
    ) {
        self.id = id
        self.index = index
        self.title = title
        self.vtsNumber = vtsNumber
        self.titleNumber = titleNumber
        self.chapterNumber = chapterNumber
        self.recordedAt = recordedAt
        self.durationSeconds = durationSeconds
        self.timecodeString = timecodeString
        self.video = video
        self.audio = audio
        self.spans = spans
        self.isStillImage = isStillImage
        self.discFormat = discFormat
    }

    public var totalSectors: UInt64 {
        spans.reduce(0) { $0 + UInt64($1.sectorCount) }
    }

    public var totalBytes: UInt64 {
        totalSectors * 2048
    }

    public var formattedSize: String {
        let mb = Double(totalBytes) / (1024.0 * 1024.0)
        if mb >= 1024.0 {
            return String(format: "%.2f GB", mb / 1024.0)
        }
        return String(format: "%.3f MB", mb)
    }

    private static let displayDateLock = NSLock()
    private static let displayDateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd h:mm:ss a"
        return df
    }()
    private static let filenameDateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd_HH-mm-ss"
        return df
    }()

    public var formattedDate: String {
        guard let d = recordedAt else { return "Unknown Date" }
        Self.displayDateLock.lock()
        defer { Self.displayDateLock.unlock() }
        return Self.displayDateFormatter.string(from: d)
    }

    public func suggestedFilename(extension ext: String) -> String {
        let num = String(format: "%02d", index)
        if let d = recordedAt {
            Self.displayDateLock.lock()
            let stamp = Self.filenameDateFormatter.string(from: d)
            Self.displayDateLock.unlock()
            return "\(stamp)_Clip\(num).\(ext)"
        }
        return "Handycam_Clip_\(num).\(ext)"
    }
}

public struct VirtualDiscFile: Identifiable, Hashable, Sendable {
    public var id: String { path }
    public let path: String            // Normalized with '/', e.g. "VIDEO_TS/VTS_01_1.VOB"
    public let startLBA: UInt32
    public let sizeBytes: UInt64
    public let modifiedAt: Date?
    public let isDirectory: Bool

    public init(path: String, startLBA: UInt32, sizeBytes: UInt64, modifiedAt: Date? = nil, isDirectory: Bool = false) {
        self.path = path
        self.startLBA = startLBA
        self.sizeBytes = sizeBytes
        self.modifiedAt = modifiedAt
        self.isDirectory = isDirectory
    }
}

public struct DiscMediaStatus: Sendable {
    public let discStatusCode: UInt8   // 0=Empty, 1=Incomplete/Unfinalized, 2=Complete/Finalized, 3=Other
    public let lastSessionState: UInt8 // 0=Empty, 1=Incomplete, 2=Reserved/Damaged, 3=Complete
    public let erasable: Bool
    public let firstTrack: Int
    public let lastTrack: Int
    public let totalSectors: UInt32
    public let rawDiscInfoHex: String

    public init(
        discStatusCode: UInt8,
        lastSessionState: UInt8,
        erasable: Bool,
        firstTrack: Int,
        lastTrack: Int,
        totalSectors: UInt32,
        rawDiscInfoHex: String = ""
    ) {
        self.discStatusCode = discStatusCode
        self.lastSessionState = lastSessionState
        self.erasable = erasable
        self.firstTrack = firstTrack
        self.lastTrack = lastTrack
        self.totalSectors = totalSectors
        self.rawDiscInfoHex = rawDiscInfoHex
    }

    public var statusDescription: String {
        switch discStatusCode {
        case 0: return "Empty Disc"
        case 1: return "Unfinalized (Incomplete)"
        case 2: return "Finalized (Complete)"
        default: return "Random-Access / Other"
        }
    }
}

public struct DiscTrackInfo: Identifiable, Sendable {
    public var id: Int { trackNumber }
    public let trackNumber: Int
    public let sessionNumber: Int
    public let trackStartAddress: UInt32
    public let nextWritableAddress: UInt32
    public let freeBlocks: UInt32
    public let trackSize: UInt32
    public let lastRecordedAddress: UInt32
    public let lraValid: Bool
    public let nwaValid: Bool
    public let isBlank: Bool
    public let isDamaged: Bool

    public init(
        trackNumber: Int,
        sessionNumber: Int,
        trackStartAddress: UInt32,
        nextWritableAddress: UInt32,
        freeBlocks: UInt32,
        trackSize: UInt32,
        lastRecordedAddress: UInt32,
        lraValid: Bool,
        nwaValid: Bool,
        isBlank: Bool,
        isDamaged: Bool
    ) {
        self.trackNumber = trackNumber
        self.sessionNumber = sessionNumber
        self.trackStartAddress = trackStartAddress
        self.nextWritableAddress = nextWritableAddress
        self.freeBlocks = freeBlocks
        self.trackSize = trackSize
        self.lastRecordedAddress = lastRecordedAddress
        self.lraValid = lraValid
        self.nwaValid = nwaValid
        self.isBlank = isBlank
        self.isDamaged = isDamaged
    }
}

public struct DiscDiagnostics: Sendable {
    public var sourceDescription: String
    public var scsiVendor: String
    public var scsiProduct: String
    public var scsiRevision: String
    public var mediaStatus: DiscMediaStatus?
    public var tracks: [DiscTrackInfo]
    public var tmpFSVersion: UInt16?
    public var tmpFSAnchorLBA: UInt32?
    public var tmpFSVmgiLBA: UInt32?
    public var virtualFiles: [VirtualDiscFile]
    public var notes: [String]

    public init(
        sourceDescription: String = "",
        scsiVendor: String = "",
        scsiProduct: String = "",
        scsiRevision: String = "",
        mediaStatus: DiscMediaStatus? = nil,
        tracks: [DiscTrackInfo] = [],
        tmpFSVersion: UInt16? = nil,
        tmpFSAnchorLBA: UInt32? = nil,
        tmpFSVmgiLBA: UInt32? = nil,
        virtualFiles: [VirtualDiscFile] = [],
        notes: [String] = []
    ) {
        self.sourceDescription = sourceDescription
        self.scsiVendor = scsiVendor
        self.scsiProduct = scsiProduct
        self.scsiRevision = scsiRevision
        self.mediaStatus = mediaStatus
        self.tracks = tracks
        self.tmpFSVersion = tmpFSVersion
        self.tmpFSAnchorLBA = tmpFSAnchorLBA
        self.tmpFSVmgiLBA = tmpFSVmgiLBA
        self.virtualFiles = virtualFiles
        self.notes = notes
    }
}

public enum ExportFormat: String, CaseIterable, Identifiable, Sendable {
    case mp4H264       = "MP4 (H.264 + AAC — Recommended for macOS / Photos)"
    case mp4HEVC       = "MP4 (HEVC / H.265 + AAC)"
    case movProRes     = "QuickTime MOV (Apple ProRes 422 — Editing)"
    case losslessMPEG2 = "Lossless MPEG-2 (.mpg — Original Stream, Zero Re-encoding)"

    public var id: String { rawValue }

    public var fileExtension: String {
        switch self {
        case .mp4H264, .mp4HEVC: return "mp4"
        case .movProRes:         return "mov"
        case .losslessMPEG2:     return "mpg"
        }
    }

    public var shortName: String {
        switch self {
        case .mp4H264:       return "MP4 (H.264)"
        case .mp4HEVC:       return "MP4 (HEVC)"
        case .movProRes:     return "MOV (ProRes)"
        case .losslessMPEG2: return "MPEG-2 (.mpg)"
        }
    }
}

public enum DeinterlaceMode: String, CaseIterable, Identifiable, Sendable {
    case bobDoubleRate = "Bob 2× Frame Rate (50p / 59.94p — Smoothest Motion)"
    case yadif         = "Motion-Adaptive YADIF (25p / 29.97p — Sharp)"
    case blend         = "Field Blend (25p / 29.97p — Soft)"
    case off           = "Off (Keep Original Interlaced)"

    public var id: String { rawValue }

    public var shortName: String {
        switch self {
        case .bobDoubleRate: return "Bob 2× (50p/60p)"
        case .yadif:         return "YADIF (25p/30p)"
        case .blend:         return "Blend (25p/30p)"
        case .off:           return "Off"
        }
    }
}

public enum FieldOrder: String, CaseIterable, Identifiable, Sendable {
    case auto             = "Auto (Top Field First — Sony Handycam)"
    case topFieldFirst    = "Top Field First (TFF)"
    case bottomFieldFirst = "Bottom Field First (BFF)"

    public var id: String { rawValue }
}

public struct ExportOptions: Sendable {
    public var format: ExportFormat
    public var deinterlaceMode: DeinterlaceMode
    public var fieldOrder: FieldOrder
    public var rebaseTimestamps: Bool
    public var stripNavPacks: Bool
    public var combineIntoSingleFile: Bool
    public var combinedFileName: String
    public var preserveRecordingDate: Bool

    public init(
        format: ExportFormat = .mp4H264,
        deinterlaceMode: DeinterlaceMode = .bobDoubleRate,
        fieldOrder: FieldOrder = .auto,
        rebaseTimestamps: Bool = true,
        stripNavPacks: Bool = false,
        combineIntoSingleFile: Bool = false,
        combinedFileName: String = "Handycam_Export",
        preserveRecordingDate: Bool = true
    ) {
        self.format = format
        self.deinterlaceMode = deinterlaceMode
        self.fieldOrder = fieldOrder
        self.rebaseTimestamps = rebaseTimestamps
        self.stripNavPacks = stripNavPacks
        self.combineIntoSingleFile = combineIntoSingleFile
        self.combinedFileName = combinedFileName
        self.preserveRecordingDate = preserveRecordingDate
    }
}

public struct ExportProgress: Sendable {
    public let currentClipIndex: Int
    public let totalClips: Int
    public let currentClipTitle: String
    public let stage: String
    public let clipFraction: Double
    public let overallFraction: Double
    public let bytesProcessed: UInt64
    public let bytesTotal: UInt64

    public init(
        currentClipIndex: Int,
        totalClips: Int,
        currentClipTitle: String,
        stage: String,
        clipFraction: Double,
        overallFraction: Double,
        bytesProcessed: UInt64,
        bytesTotal: UInt64
    ) {
        self.currentClipIndex = currentClipIndex
        self.totalClips = totalClips
        self.currentClipTitle = currentClipTitle
        self.stage = stage
        self.clipFraction = clipFraction
        self.overallFraction = overallFraction
        self.bytesProcessed = bytesProcessed
        self.bytesTotal = bytesTotal
    }
}

public enum ImageMixerError: LocalizedError, Sendable {
    case deviceOpenFailed(String)
    case exclusiveAccessDenied(String)
    case noMediaInserted
    case sectorReadFailed(lba: UInt32, count: Int, detail: String)
    case unsupportedDiscFormat(String)
    case fileNotFound(String)
    case exportFailed(String)
    case cancelled

    public var errorDescription: String? {
        switch self {
        case .deviceOpenFailed(let msg):
            return "Could not open optical drive: \(msg)"
        case .exclusiveAccessDenied(let msg):
            return "Exclusive drive access unavailable: \(msg)"
        case .noMediaInserted:
            return "No disc is inserted in the selected drive."
        case .sectorReadFailed(let lba, let count, let detail):
            return String(format: "Failed reading %d sector(s) at LBA 0x%X: %@", count, lba, detail)
        case .unsupportedDiscFormat(let msg):
            return "Could not recognize Handycam disc structure: \(msg)"
        case .fileNotFound(let path):
            return "Virtual disc file not found: \(path)"
        case .exportFailed(let msg):
            return "Export failed: \(msg)"
        case .cancelled:
            return "Operation was cancelled."
        }
    }
}
