import Foundation
import CMacSCSI

/// Abstraction over a 2048-byte sector source (Live macOS SCSI optical drive, Raw BSD device, or Disc Image file).
public protocol DiscSectorReader: AnyObject, Sendable {
    var sourceName: String { get }
    var totalSectors: UInt32? { get }

    func readSectors(lba: UInt32, count: Int) throws -> Data
    func readDiscInformation() -> DiscMediaStatus?
    func readTrackInformation(track: Int) -> DiscTrackInfo?
    func inquiryStrings() -> (vendor: String, product: String, revision: String)?
    func eject() -> Bool
    func close()
}

public extension DiscSectorReader {
    func readSector(lba: UInt32) throws -> Data {
        try readSectors(lba: lba, count: 1)
    }

    func readDiscInformation() -> DiscMediaStatus? { nil }
    func readTrackInformation(track: Int) -> DiscTrackInfo? { nil }
    func inquiryStrings() -> (vendor: String, product: String, revision: String)? { nil }
    func eject() -> Bool { false }
    func close() {}
}

// MARK: - Live macOS IOKit SCSI/MMC Optical Drive Reader

public final class SCSIDiscSectorReader: DiscSectorReader, @unchecked Sendable {
    public let sourceName: String
    private let drive: OpticalDriveInfo
    private var session: OpaquePointer?
    private let lock = NSLock()
    private var cachedTotalSectors: UInt32?

    public var totalSectors: UInt32? {
        lock.lock()
        defer { lock.unlock() }
        return cachedTotalSectors
    }

    public var hasExclusiveAccess: Bool {
        lock.lock()
        defer { lock.unlock() }
        guard let s = session else { return false }
        return mac_scsi_has_exclusive(s)
    }

    public init(drive: OpticalDriveInfo, attemptUnmountIfBusy: Bool = true) throws {
        self.drive = drive
        self.sourceName = drive.displayName
        var err: Int32 = 0
        guard let sess = mac_scsi_open(drive.id, attemptUnmountIfBusy, &err) else {
            throw ImageMixerError.deviceOpenFailed(String(format: "IOReturn 0x%08X", err))
        }
        self.session = sess
        if !mac_scsi_has_exclusive(sess) {
            mac_scsi_close(sess)
            self.session = nil
            throw ImageMixerError.exclusiveAccessDenied(
                String(format: "IOReturn 0x%08X (another app or mounted volume holds the drive)", err)
            )
        }
        // Probe disc info / capacity eagerly to populate totalSectors
        if let di = readDiscInformation(), di.totalSectors > 0 {
            self.cachedTotalSectors = di.totalSectors
        } else if let cap = queryReadCapacity() {
            self.cachedTotalSectors = cap
        }
    }

    deinit {
        close()
    }

    public func close() {
        lock.lock()
        if let s = session {
            mac_scsi_close(s)
            session = nil
        }
        lock.unlock()
    }

    private func queryReadCapacity() -> UInt32? {
        lock.lock()
        defer { lock.unlock() }
        guard let s = session else { return nil }
        let cdb: [UInt8] = [0x25, 0, 0, 0, 0, 0, 0, 0, 0, 0]
        var buf = [UInt8](repeating: 0, count: 8)
        var res = MacSCSICommandResult()
        let ok = cdb.withUnsafeBufferPointer { cdbPtr in
            buf.withUnsafeMutableBufferPointer { bufPtr in
                mac_scsi_exec_cdb_in(s, cdbPtr.baseAddress, 10, bufPtr.baseAddress, 8, 5000, &res)
            }
        }
        guard ok else { return nil }
        let d = Data(buf)
        let lastLba = BinaryHelpers.be32(d, at: 0)
        return lastLba > 0 ? lastLba &+ 1 : nil
    }

    public func readSectors(lba: UInt32, count: Int) throws -> Data {
        guard count > 0 else { return Data() }
        lock.lock()
        defer { lock.unlock() }
        guard let s = session else {
            throw ImageMixerError.deviceOpenFailed("SCSI session is closed")
        }

        var result = Data(count: count * 2048)
        var remaining = count
        var curLBA = lba
        var writeOffset = 0
        let maxChunk = 64 // 128 KB (4 DVD ECC blocks) for fast sequential optical throughput

        while remaining > 0 {
            let n = min(remaining, maxChunk)
            var cmdRes = MacSCSICommandResult()
            let ok = result.withUnsafeMutableBytes { rawBuf -> Bool in
                guard let base = rawBuf.baseAddress?.assumingMemoryBound(to: UInt8.self) else { return false }
                return mac_scsi_read_sectors(s, curLBA, UInt16(n), base.advanced(by: writeOffset), &cmdRes)
            }
            if ok {
                curLBA &+= UInt32(n)
                writeOffset += n * 2048
                remaining -= n
            } else if n > 16 {
                // Fall back to 16-sector (32 KB) ECC blocks before single-sector fallback
                var subRem = n
                while subRem > 0 {
                    let subN = min(subRem, 16)
                    var eccRes = MacSCSICommandResult()
                    let eccOk = result.withUnsafeMutableBytes { rawBuf -> Bool in
                        guard let base = rawBuf.baseAddress?.assumingMemoryBound(to: UInt8.self) else { return false }
                        return mac_scsi_read_sectors(s, curLBA, UInt16(subN), base.advanced(by: writeOffset), &eccRes)
                    }
                    if eccOk {
                        curLBA &+= UInt32(subN)
                        writeOffset += subN * 2048
                        remaining -= subN
                        subRem -= subN
                    } else {
                        for _ in 0..<subN {
                            var singleRes = MacSCSICommandResult()
                            let sOk = result.withUnsafeMutableBytes { rawBuf -> Bool in
                                guard let base = rawBuf.baseAddress?.assumingMemoryBound(to: UInt8.self) else { return false }
                                return mac_scsi_read_sectors(s, curLBA, 1, base.advanced(by: writeOffset), &singleRes)
                            }
                            if !sOk {
                                throw ImageMixerError.sectorReadFailed(
                                    lba: curLBA,
                                    count: 1,
                                    detail: String(format: "SCSI status=0x%02X sense=%02X/%02X/%02X ioRet=0x%08X",
                                                   singleRes.taskStatus, singleRes.senseKey, singleRes.asc, singleRes.ascq, singleRes.ioReturn)
                                )
                            }
                            curLBA &+= 1
                            writeOffset += 2048
                            remaining -= 1
                            subRem -= 1
                        }
                    }
                }
            } else if n > 1 {
                // Fall back to single-sector reads if a multi-sector read crossed a track boundary
                for _ in 0..<n {
                    var singleRes = MacSCSICommandResult()
                    let sOk = result.withUnsafeMutableBytes { rawBuf -> Bool in
                        guard let base = rawBuf.baseAddress?.assumingMemoryBound(to: UInt8.self) else { return false }
                        return mac_scsi_read_sectors(s, curLBA, 1, base.advanced(by: writeOffset), &singleRes)
                    }
                    if !sOk {
                        throw ImageMixerError.sectorReadFailed(
                            lba: curLBA,
                            count: 1,
                            detail: String(format: "SCSI status=0x%02X sense=%02X/%02X/%02X ioRet=0x%08X",
                                           singleRes.taskStatus, singleRes.senseKey, singleRes.asc, singleRes.ascq, singleRes.ioReturn)
                        )
                    }
                    curLBA &+= 1
                    writeOffset += 2048
                    remaining -= 1
                }
            } else {
                throw ImageMixerError.sectorReadFailed(
                    lba: curLBA,
                    count: 1,
                    detail: String(format: "SCSI status=0x%02X sense=%02X/%02X/%02X ioRet=0x%08X",
                                   cmdRes.taskStatus, cmdRes.senseKey, cmdRes.asc, cmdRes.ascq, cmdRes.ioReturn)
                )
            }
        }
        return result
    }

    public func readDiscInformation() -> DiscMediaStatus? {
        lock.lock()
        defer { lock.unlock() }
        guard let s = session else { return nil }
        var buf = [UInt8](repeating: 0, count: 34)
        var res = MacSCSICommandResult()
        let ok = buf.withUnsafeMutableBufferPointer { ptr in
            mac_scsi_read_disc_info(s, ptr.baseAddress, UInt16(ptr.count), &res)
        }
        guard ok else { return nil }
        let data = Data(buf)
        let statusByte = data[2]
        let discStatus = statusByte & 0x03
        let sessionState = (statusByte >> 2) & 0x03
        let erasable = (statusByte & 0x10) != 0
        let firstTrack = Int(data[3])
        let lastTrack = (Int(data[11]) << 8) | Int(data[6])

        // Compute rough total sectors from last track if available
        var maxSec: UInt32 = 0
        if lastTrack > 0 {
            var tbuf = [UInt8](repeating: 0, count: 36)
            var tres = MacSCSICommandResult()
            let tok = tbuf.withUnsafeMutableBufferPointer { ptr in
                mac_scsi_read_track_info(s, 1, UInt32(lastTrack), ptr.baseAddress, UInt16(ptr.count), &tres)
            }
            if tok {
                let td = Data(tbuf)
                let start = BinaryHelpers.be32(td, at: 8)
                let size = BinaryHelpers.be32(td, at: 24)
                let lra = BinaryHelpers.be32(td, at: 28)
                let lraValid = (td[7] & 0x02) != 0
                if lraValid && lra > 0 {
                    maxSec = lra &+ 1
                } else {
                    maxSec = start &+ size
                }
            }
        }
        let hex = data.prefix(32).map { String(format: "%02X", $0) }.joined(separator: " ")
        return DiscMediaStatus(
            discStatusCode: discStatus,
            lastSessionState: sessionState,
            erasable: erasable,
            firstTrack: firstTrack,
            lastTrack: lastTrack,
            totalSectors: maxSec,
            rawDiscInfoHex: hex
        )
    }

    public func readTrackInformation(track: Int) -> DiscTrackInfo? {
        lock.lock()
        defer { lock.unlock() }
        guard let s = session, track >= 1 else { return nil }
        var buf = [UInt8](repeating: 0, count: 36)
        var res = MacSCSICommandResult()
        let ok = buf.withUnsafeMutableBufferPointer { ptr in
            mac_scsi_read_track_info(s, 1, UInt32(track), ptr.baseAddress, UInt16(ptr.count), &res)
        }
        guard ok else { return nil }
        let d = Data(buf)
        let trkNum = Int(d[2]) | (Int(d[32]) << 8)
        let sesNum = Int(d[3]) | (Int(d[33]) << 8)
        let isDamaged = (d[5] & 0x20) != 0
        let isBlank = (d[6] & 0x40) != 0
        let nwaValid = (d[7] & 0x01) != 0
        let lraValid = (d[7] & 0x02) != 0
        return DiscTrackInfo(
            trackNumber: trkNum > 0 ? trkNum : track,
            sessionNumber: sesNum,
            trackStartAddress: BinaryHelpers.be32(d, at: 8),
            nextWritableAddress: BinaryHelpers.be32(d, at: 12),
            freeBlocks: BinaryHelpers.be32(d, at: 16),
            trackSize: BinaryHelpers.be32(d, at: 24),
            lastRecordedAddress: BinaryHelpers.be32(d, at: 28),
            lraValid: lraValid,
            nwaValid: nwaValid,
            isBlank: isBlank,
            isDamaged: isDamaged
        )
    }

    public func inquiryStrings() -> (vendor: String, product: String, revision: String)? {
        (drive.vendor, drive.product, drive.revision)
    }

    public func eject() -> Bool {
        lock.lock()
        defer { lock.unlock() }
        guard let s = session else { return false }
        var res = MacSCSICommandResult()
        return mac_scsi_eject(s, &res)
    }
}

// MARK: - Disc Image File Sector Reader (.iso / .img / .cdr / .bin)

public final class FileImageSectorReader: DiscSectorReader, @unchecked Sendable {
    public let sourceName: String
    public let fileURL: URL
    public let totalSectors: UInt32?
    private let fd: Int32
    private let sectorStride: Int
    private let dataOffsetInSector: Int
    private let lock = NSLock()
    private var closed = false

    public init(url: URL) throws {
        self.fileURL = url
        self.sourceName = url.lastPathComponent
        let descriptor = open(url.path, O_RDONLY)
        if descriptor < 0 {
            throw ImageMixerError.deviceOpenFailed("Cannot open image \(url.path): \(String(cString: strerror(errno)))")
        }
        var st = stat()
        guard fstat(descriptor, &st) == 0 else {
            Darwin.close(descriptor)
            throw ImageMixerError.deviceOpenFailed("Cannot stat image \(url.path)")
        }
        self.fd = descriptor

        // Auto-detect 2352-byte MODE1 raw .bin vs 2048-byte .iso/.img
        var sync = [UInt8](repeating: 0, count: 16)
        let n = pread(descriptor, &sync, 16, 0)
        if n == 16 && sync[0] == 0x00 && sync[1] == 0xFF && sync[2] == 0xFF && sync[11] == 0x00 && (st.st_size % 2352 == 0) {
            self.sectorStride = 2352
            self.dataOffsetInSector = 16
        } else {
            self.sectorStride = 2048
            self.dataOffsetInSector = 0
        }
        let secs = UInt64(max(0, st.st_size)) / UInt64(self.sectorStride)
        self.totalSectors = UInt32(min(secs, UInt64(UInt32.max)))
    }

    deinit {
        close()
    }

    public func close() {
        lock.lock()
        if !closed {
            Darwin.close(fd)
            closed = true
        }
        lock.unlock()
    }

    public func readSectors(lba: UInt32, count: Int) throws -> Data {
        guard count > 0 else { return Data() }
        lock.lock()
        defer { lock.unlock() }
        if closed {
            throw ImageMixerError.deviceOpenFailed("Image file is closed")
        }
        if let total = totalSectors, UInt64(lba) + UInt64(count) > UInt64(total) {
            throw ImageMixerError.sectorReadFailed(lba: lba, count: count, detail: "Out of image bounds (total \(total) sectors)")
        }
        if sectorStride == 2048 {
            let byteCount = count * 2048
            let fileOffset = off_t(UInt64(lba) * 2048)
            var out = Data(count: byteCount)
            let got = out.withUnsafeMutableBytes { ptr -> ssize_t in
                guard let base = ptr.baseAddress else { return -1 }
                return pread(fd, base, byteCount, fileOffset)
            }
            guard got == byteCount else {
                throw ImageMixerError.sectorReadFailed(lba: lba, count: count, detail: "Short read (\(got)/\(byteCount))")
            }
            return out
        } else {
            var out = Data(count: count * 2048)
            for i in 0..<count {
                let off = off_t(UInt64(lba + UInt32(i)) * UInt64(sectorStride) + UInt64(dataOffsetInSector))
                let got = out.withUnsafeMutableBytes { ptr -> ssize_t in
                    guard let base = ptr.baseAddress else { return -1 }
                    return pread(fd, base.advanced(by: i * 2048), 2048, off)
                }
                guard got == 2048 else {
                    throw ImageMixerError.sectorReadFailed(lba: lba + UInt32(i), count: 1, detail: "Short raw sector read")
                }
            }
            return out
        }
    }
}

// MARK: - Raw BSD Optical Device Reader (/dev/rdiskN fallback)

public final class RawBSDDeviceSectorReader: DiscSectorReader, @unchecked Sendable {
    public let sourceName: String
    public let totalSectors: UInt32?
    private let fd: Int32
    private let lock = NSLock()
    private var closed = false

    public init(bsdName: String) throws {
        let devPath = bsdName.hasPrefix("/dev/") ? bsdName : "/dev/r\(bsdName)"
        self.sourceName = devPath
        let descriptor = open(devPath, O_RDONLY)
        if descriptor < 0 {
            throw ImageMixerError.deviceOpenFailed("Cannot open \(devPath): \(String(cString: strerror(errno)))")
        }
        self.fd = descriptor
        self.totalSectors = nil
    }

    deinit { close() }

    public func close() {
        lock.lock()
        if !closed {
            Darwin.close(fd)
            closed = true
        }
        lock.unlock()
    }

    public func readSectors(lba: UInt32, count: Int) throws -> Data {
        guard count > 0 else { return Data() }
        lock.lock()
        defer { lock.unlock() }
        guard !closed else { throw ImageMixerError.deviceOpenFailed("Device closed") }
        let byteCount = count * 2048
        let fileOffset = off_t(UInt64(lba) * 2048)
        var out = Data(count: byteCount)
        let got = out.withUnsafeMutableBytes { ptr -> ssize_t in
            guard let base = ptr.baseAddress else { return -1 }
            return pread(fd, base, byteCount, fileOffset)
        }
        guard got == byteCount else {
            throw ImageMixerError.sectorReadFailed(lba: lba, count: count, detail: String(cString: strerror(errno)))
        }
        return out
    }
}

// MARK: - Thread-Safe LRU Sector Cache Wrapper (avoids redundant optical seeks during metadata probing)

public final class CachedSectorReader: DiscSectorReader, @unchecked Sendable {
    private let base: DiscSectorReader
    private let capacity: Int
    private let lock = NSLock()
    private var cache: [UInt32: Data] = [:]
    private var lruOrder: [UInt32] = []

    public var sourceName: String { base.sourceName }
    public var totalSectors: UInt32? { base.totalSectors }

    public init(wrapping base: DiscSectorReader, cacheSectorCount: Int = 512) {
        self.base = base
        self.capacity = max(16, cacheSectorCount)
    }

    public func readSectors(lba: UInt32, count: Int) throws -> Data {
        guard count > 0 else { return Data() }
        // Bypass cache for large sequential streaming reads (e.g. export) so we don't thrash metadata cache
        if count > 16 {
            return try base.readSectors(lba: lba, count: count)
        }

        lock.lock()
        var allHit = true
        for i in 0..<count {
            if cache[lba &+ UInt32(i)] == nil {
                allHit = false
                break
            }
        }
        if allHit {
            var out = Data(capacity: count * 2048)
            for i in 0..<count {
                let k = lba &+ UInt32(i)
                if let sec = cache[k] {
                    out.append(sec)
                }
            }
            lock.unlock()
            return out
        }
        lock.unlock()

        let fetched = try base.readSectors(lba: lba, count: count)

        lock.lock()
        for i in 0..<count {
            let k = lba &+ UInt32(i)
            let start = i * 2048
            let slice = fetched.subdata(in: start..<(start + 2048))
            if cache[k] == nil {
                lruOrder.append(k)
            }
            cache[k] = slice
        }
        while lruOrder.count > capacity {
            let oldest = lruOrder.removeFirst()
            cache.removeValue(forKey: oldest)
        }
        lock.unlock()
        return fetched
    }

    public func readDiscInformation() -> DiscMediaStatus? { base.readDiscInformation() }
    public func readTrackInformation(track: Int) -> DiscTrackInfo? { base.readTrackInformation(track: track) }
    public func inquiryStrings() -> (vendor: String, product: String, revision: String)? { base.inquiryStrings() }
    public func eject() -> Bool { base.eject() }
    public func close() {
        lock.lock()
        cache.removeAll()
        lruOrder.removeAll()
        lock.unlock()
        base.close()
    }
}
