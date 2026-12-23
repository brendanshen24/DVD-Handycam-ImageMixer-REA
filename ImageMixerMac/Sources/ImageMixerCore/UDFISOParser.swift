import Foundation

/// A contiguous run of 2048-byte sectors on the disc backing part or all of a file.
public struct DiscFileExtent: Hashable, Sendable {
    public let startLBA: UInt32
    public let byteLength: UInt64

    public init(startLBA: UInt32, byteLength: UInt64) {
        self.startLBA = startLBA
        self.byteLength = byteLength
    }
}

/// File entry discovered by UDF or ISO-9660 filesystem parsing (supports multi-extent / fragmented files).
public struct DiscFSNode: Sendable {
    public let path: String        // Normalized uppercase/preserve path with '/', e.g. "VIDEO_TS/VTS_01_1.VOB"
    public let sizeBytes: UInt64
    public let extents: [DiscFileExtent]
    public let inlineData: Data?
    public let modifiedAt: Date?
    public let isDirectory: Bool

    public func toVirtualDiscFile() -> VirtualDiscFile {
        VirtualDiscFile(
            path: path,
            startLBA: extents.first?.startLBA ?? 0,
            sizeBytes: sizeBytes,
            modifiedAt: modifiedAt,
            isDirectory: isDirectory
        )
    }
}

/// Lightweight, read-only UDF (ECMA-167 v1.02 / 1.50 / 2.00 / 2.01 / 2.50 + VAT!) and ISO-9660 (ECMA-119)
/// parser operating directly over `DiscSectorReader`.
///
/// Enables reading BOTH finalized DVD-Video (`VIDEO_TS`) AND unfinalized/unmounted DVD-VR (`DVD_RTAV`)
/// directly over macOS raw SCSI or `.iso` images even when macOS refuses to mount the disc.
public enum UDFISOParser {

    public static func parse(reader: DiscSectorReader) -> (fsType: String, nodes: [DiscFSNode], notes: [String])? {
        if let udf = parseUDF(reader: reader) {
            return udf
        }
        if let iso = parseISO9660(reader: reader) {
            return iso
        }
        return nil
    }

    // MARK: - UDF (ECMA-167) Parser

    private struct UDFPartition {
        let number: UInt16
        let startLBA: UInt32
        let lengthSectors: UInt32
    }

    private struct UDFAllocation {
        let extents: [DiscFileExtent]
        let inlineData: Data?
        let sizeBytes: UInt64
        let isDirectory: Bool
        let modifiedAt: Date?
    }

    public static func parseUDF(reader: DiscSectorReader) -> (fsType: String, nodes: [DiscFSNode], notes: [String])? {
        var notes: [String] = []

        // 1. Locate Anchor Volume Descriptor Pointer (AVDP, tag 2) at LBA 256 (or 512 or N-256)
        var avdpCandidates: [UInt32] = [256, 512]
        if let total = reader.totalSectors, total > 257 {
            avdpCandidates.append(total - 257)
            avdpCandidates.append(total - 1)
        }
        if let di = reader.readDiscInformation(), di.lastTrack >= 1 {
            if let ti = reader.readTrackInformation(track: di.lastTrack) {
                let end = ti.lraValid && ti.lastRecordedAddress > 0 ? ti.lastRecordedAddress : (ti.trackStartAddress &+ ti.trackSize)
                if end > 256 { avdpCandidates.append(end - 256) }
                if end > 1 { avdpCandidates.append(end) }
            }
        }

        var avdp: Data?
        var avdpLBA: UInt32 = 0
        for cand in avdpCandidates {
            if let sec = try? reader.readSector(lba: cand), udfTagID(sec) == 2 {
                avdp = sec
                avdpLBA = cand
                break
            }
        }
        guard let avdpData = avdp else { return nil }

        let mvdsLen = BinaryHelpers.le32(avdpData, at: 16)
        let mvdsLoc = BinaryHelpers.le32(avdpData, at: 20)
        let rvdsLen = BinaryHelpers.le32(avdpData, at: 24)
        let rvdsLoc = BinaryHelpers.le32(avdpData, at: 28)

        // 2. Scan Main Volume Descriptor Sequence (fallback to Reserve VDS)
        var partitions: [UInt16: UDFPartition] = [:]
        var fsdLoc: UInt32 = 0
        var fsdPart: UInt16 = 0
        var hasFSD = false
        var hasVirtualPartition = false
        var virtualPartitionIndex: UInt16 = 1

        func scanVDS(loc: UInt32, byteLen: UInt32) {
            let secCount = min(64, max(1, Int((byteLen + 2047) / 2048)))
            for i in 0..<secCount {
                guard let sec = try? reader.readSector(lba: loc &+ UInt32(i)) else { continue }
                let tag = udfTagID(sec)
                if tag == 8 { break } // Terminating Descriptor
                if tag == 5 {
                    // Partition Descriptor
                    let partNum = BinaryHelpers.le16(sec, at: 22)
                    let partStart = BinaryHelpers.le32(sec, at: 188)
                    let partLen = BinaryHelpers.le32(sec, at: 192)
                    partitions[partNum] = UDFPartition(number: partNum, startLBA: partStart, lengthSectors: partLen)
                } else if tag == 6 {
                    // Logical Volume Descriptor (LVD)
                    // LogicalVolumeContentsUse (long_ad at offset 248): len(4), loc(4), partRef(2)
                    let fsdByteLen = BinaryHelpers.le32(sec, at: 248)
                    if fsdByteLen >= 512 {
                        fsdLoc = BinaryHelpers.le32(sec, at: 252)
                        fsdPart = BinaryHelpers.le16(sec, at: 256)
                        hasFSD = true
                    }
                    // Check Partition Maps at offset 440 for Type 2 Virtual Partition (DVD-R VAT!)
                    let mapTableLen = Int(BinaryHelpers.le32(sec, at: 264))
                    let numMaps = Int(BinaryHelpers.le32(sec, at: 268))
                    var p = 440
                    let end = min(2048, 440 + mapTableLen)
                    for idx in 0..<numMaps {
                        guard p + 2 <= end else { break }
                        let mapType = sec[sec.startIndex + p]
                        let mapLen = Int(sec[sec.startIndex + p + 1])
                        guard mapLen >= 6 && p + mapLen <= end else { break }
                        if mapType == 2 && mapLen >= 36 {
                            let idStr = BinaryHelpers.ascii(sec, at: p + 4, length: 24)
                            if idStr.contains("*UDF Virtual Partition") {
                                hasVirtualPartition = true
                                virtualPartitionIndex = UInt16(idx)
                            }
                        }
                        p += mapLen
                    }
                }
            }
        }

        if mvdsLoc > 0 && mvdsLen > 0 { scanVDS(loc: mvdsLoc, byteLen: mvdsLen) }
        if (!hasFSD || partitions.isEmpty) && rvdsLoc > 0 && rvdsLen > 0 {
            scanVDS(loc: rvdsLoc, byteLen: rvdsLen)
        }
        guard hasFSD, let primaryPart = partitions[0] ?? partitions.values.first else { return nil }
        notes.append(String(format: "UDF AVDP at LBA 0x%X, partition start=0x%X, FSD loc=%u part=%u", avdpLBA, primaryPart.startLBA, fsdLoc, fsdPart))

        // 3. If Virtual Partition (UDF 1.50/2.00 VAT on unfinalized DVD-R), load VAT table from end of track/image
        var vatTable: [UInt32] = []
        if hasVirtualPartition {
            vatTable = loadVAT(reader: reader, partitionStart: primaryPart.startLBA)
            if !vatTable.isEmpty {
                notes.append("Loaded UDF Virtual Allocation Table (\(vatTable.count) entries)")
            }
        }

        func resolveLBA(block: UInt32, partRef: UInt16) -> UInt32 {
            if hasVirtualPartition && partRef == virtualPartitionIndex && Int(block) < vatTable.count {
                let mapped = vatTable[Int(block)]
                if mapped != 0xFFFF_FFFF {
                    return primaryPart.startLBA &+ mapped
                }
            }
            let part = partitions[partRef] ?? primaryPart
            return part.startLBA &+ block
        }

        // 4. Read File Set Descriptor (tag 256)
        let fsdAbsLBA = resolveLBA(block: fsdLoc, partRef: fsdPart)
        guard let fsdSec = try? reader.readSector(lba: fsdAbsLBA), udfTagID(fsdSec) == 256 else {
            return nil
        }

        // Root Directory ICB long_ad at offset 400: len(4), loc(4), partRef(2)
        let rootLoc = BinaryHelpers.le32(fsdSec, at: 404)
        let rootPart = BinaryHelpers.le16(fsdSec, at: 408)

        var nodes: [DiscFSNode] = []
        var visitedICBs = Set<UInt64>()

        func parseFileEntry(block: UInt32, partRef: UInt16) -> UDFAllocation? {
            let lba = resolveLBA(block: block, partRef: partRef)
            guard let sec = try? reader.readSector(lba: lba) else { return nil }
            let tag = udfTagID(sec)
            guard tag == 261 || tag == 266 else { return nil } // FE (261) or EFE (266)

            let fileType = sec[sec.startIndex + 16 + 11] // ICBTag.FileType
            let icbFlags = BinaryHelpers.le16(sec, at: 16 + 18)
            let allocType = icbFlags & 0x07
            let isDir = (fileType == 4)

            let infoLen: UInt64
            let eaLen: Int
            let adLen: Int
            let adBase: Int
            let mtimeOffset: Int

            if tag == 261 {
                infoLen = BinaryHelpers.le64(sec, at: 56)
                mtimeOffset = 96
                eaLen = Int(BinaryHelpers.le32(sec, at: 168))
                adLen = Int(BinaryHelpers.le32(sec, at: 172))
                adBase = 176 + eaLen
            } else {
                // Extended File Entry (tag 266)
                infoLen = BinaryHelpers.le64(sec, at: 56)
                mtimeOffset = 108
                eaLen = Int(BinaryHelpers.le32(sec, at: 208))
                adLen = Int(BinaryHelpers.le32(sec, at: 212))
                adBase = 216 + eaLen
            }
            guard adBase >= 0 && adBase <= 2048 else { return nil }
            let safeAdLen = min(adLen, 2048 - adBase)
            let modDate = parseUDFTimestamp(sec, at: mtimeOffset)

            if allocType == 3 {
                // Immediate / inline data inside the FE sector itself
                let inlineLen = min(Int(infoLen), safeAdLen)
                let inline = sec.subdata(in: adBase..<(adBase + inlineLen))
                return UDFAllocation(extents: [], inlineData: inline, sizeBytes: infoLen, isDirectory: isDir, modifiedAt: modDate)
            }

            var extents: [DiscFileExtent] = []
            func parseADs(_ buf: Data, start: Int, length: Int, isLong: Bool, depth: Int) {
                guard depth < 8 else { return }
                let entrySize = isLong ? 16 : 8
                var p = start
                let end = min(buf.count, start + length)
                while p + entrySize <= end {
                    let rawLen = BinaryHelpers.le32(buf, at: p)
                    let extType = (rawLen >> 30) & 0x03
                    let byteLen = UInt64(rawLen & 0x3FFF_FFFF)
                    if byteLen == 0 { break }
                    let locBlock = BinaryHelpers.le32(buf, at: p + 4)
                    let extPart: UInt16 = isLong ? BinaryHelpers.le16(buf, at: p + 8) : partRef

                    if extType == 3 {
                        // Next extent of allocation descriptors (tag 258 AED)
                        let aedLBA = resolveLBA(block: locBlock, partRef: extPart)
                        if let aedSec = try? reader.readSector(lba: aedLBA), udfTagID(aedSec) == 258 {
                            let nextLen = Int(BinaryHelpers.le32(aedSec, at: 20))
                            parseADs(aedSec, start: 24, length: min(nextLen, 2048 - 24), isLong: isLong, depth: depth + 1)
                        }
                        break
                    } else if extType == 0 {
                        // Recorded and allocated extent
                        let absLBA = resolveLBA(block: locBlock, partRef: extPart)
                        extents.append(DiscFileExtent(startLBA: absLBA, byteLength: byteLen))
                    }
                    p += entrySize
                }
            }

            if allocType == 0 {
                parseADs(sec, start: adBase, length: safeAdLen, isLong: false, depth: 0)
            } else if allocType == 1 {
                parseADs(sec, start: adBase, length: safeAdLen, isLong: true, depth: 0)
            }
            return UDFAllocation(extents: extents, inlineData: nil, sizeBytes: infoLen, isDirectory: isDir, modifiedAt: modDate)
        }

        func readAllocationData(_ alloc: UDFAllocation, maxBytes: Int = 4 * 1024 * 1024) -> Data {
            if let inline = alloc.inlineData { return inline }
            let target = min(Int(alloc.sizeBytes), maxBytes)
            var out = Data()
            out.reserveCapacity(target)
            for ext in alloc.extents {
                if out.count >= target { break }
                let want = min(Int(ext.byteLength), target - out.count)
                let secs = (want + 2047) / 2048
                if let raw = try? reader.readSectors(lba: ext.startLBA, count: secs) {
                    out.append(raw.prefix(want))
                }
            }
            return out
        }

        func walkDirectory(block: UInt32, partRef: UInt16, prefix: String, depth: Int) {
            guard depth < 6 else { return }
            let key = (UInt64(partRef) << 32) | UInt64(block)
            guard visitedICBs.insert(key).inserted else { return }
            guard let dirAlloc = parseFileEntry(block: block, partRef: partRef), dirAlloc.isDirectory else { return }

            let dirData = readAllocationData(dirAlloc)
            var p = 0
            while p + 38 <= dirData.count {
                guard udfTagID(dirData, offset: p) == 257 else { break } // FID
                let chars = dirData[dirData.startIndex + p + 18]
                let lfi = Int(dirData[dirData.startIndex + p + 19])
                let icbBlock = BinaryHelpers.le32(dirData, at: p + 24)
                let icbPart = BinaryHelpers.le16(dirData, at: p + 28)
                let liu = Int(BinaryHelpers.le16(dirData, at: p + 36))
                let nameStart = p + 38 + liu
                let fidLen = ((38 + liu + lfi + 3) / 4) * 4
                guard fidLen >= 38 && p + fidLen <= dirData.count else { break }

                let isDeleted = (chars & 0x04) != 0
                let isParent  = (chars & 0x08) != 0
                let isDir     = (chars & 0x02) != 0

                if !isDeleted && !isParent && lfi > 0 && nameStart + lfi <= dirData.count {
                    let name = decodeDString(dirData.subdata(in: nameStart..<(nameStart + lfi)))
                    if !name.isEmpty {
                        let fullPath = prefix.isEmpty ? name : "\(prefix)/\(name)"
                        if isDir {
                            nodes.append(DiscFSNode(path: fullPath, sizeBytes: 0, extents: [], inlineData: nil, modifiedAt: nil, isDirectory: true))
                            walkDirectory(block: icbBlock, partRef: icbPart, prefix: fullPath, depth: depth + 1)
                        } else if let fe = parseFileEntry(block: icbBlock, partRef: icbPart) {
                            nodes.append(DiscFSNode(
                                path: fullPath,
                                sizeBytes: fe.sizeBytes,
                                extents: fe.extents,
                                inlineData: fe.inlineData,
                                modifiedAt: fe.modifiedAt,
                                isDirectory: false
                            ))
                        }
                    }
                }
                p += fidLen
            }
        }

        walkDirectory(block: rootLoc, partRef: rootPart, prefix: "", depth: 0)
        guard !nodes.isEmpty else { return nil }
        return ("UDF", nodes, notes)
    }

    private static func loadVAT(reader: DiscSectorReader, partitionStart: UInt32) -> [UInt32] {
        var candidates: [UInt32] = []
        if let di = reader.readDiscInformation(), di.lastTrack >= 1 {
            if let ti = reader.readTrackInformation(track: di.lastTrack) {
                let end = ti.lraValid && ti.lastRecordedAddress > 0 ? ti.lastRecordedAddress : (ti.trackStartAddress &+ ti.trackSize &- 1)
                for back in UInt32(0)..<UInt32(32) where end >= back {
                    candidates.append(end - back)
                }
            }
        }
        if let total = reader.totalSectors, total > 0 {
            for back in UInt32(1)...UInt32(min(32, total)) {
                candidates.append(total - back)
            }
        }
        for lba in candidates {
            guard let sec = try? reader.readSector(lba: lba) else { continue }
            let tag = udfTagID(sec)
            guard tag == 261 || tag == 266 else { continue }
            let fileType = sec[sec.startIndex + 16 + 11]
            // UDF 1.50 VAT uses fileType 0; UDF 2.00+ VAT uses fileType 248
            if fileType != 248 && fileType != 0 { continue }
            let infoLen = Int(BinaryHelpers.le64(sec, at: 56))
            let icbFlags = BinaryHelpers.le16(sec, at: 16 + 18)
            let allocType = icbFlags & 0x07
            let eaLen = Int(BinaryHelpers.le32(sec, at: tag == 261 ? 168 : 208))
            let adLen = Int(BinaryHelpers.le32(sec, at: tag == 261 ? 172 : 212))
            let adBase = (tag == 261 ? 176 : 216) + eaLen

            var vatBytes = Data()
            if allocType == 3 && adBase + min(infoLen, adLen) <= 2048 {
                vatBytes = sec.subdata(in: adBase..<(adBase + min(infoLen, adLen)))
            } else if allocType == 0 && adBase + 8 <= 2048 {
                let len = Int(BinaryHelpers.le32(sec, at: adBase) & 0x3FFF_FFFF)
                let blk = BinaryHelpers.le32(sec, at: adBase + 4)
                let secs = min(128, (len + 2047) / 2048)
                if let raw = try? reader.readSectors(lba: partitionStart &+ blk, count: secs) {
                    vatBytes = raw.prefix(min(infoLen, raw.count))
                }
            }
            guard vatBytes.count >= 40 else { continue }
            if fileType == 248 {
                // UDF 2.00+ VAT header: headerLength at offset 0 (LE16)
                let hdrLen = Int(BinaryHelpers.le16(vatBytes, at: 0))
                guard hdrLen >= 36 && hdrLen < vatBytes.count else { continue }
                let count = (vatBytes.count - hdrLen) / 4
                return (0..<count).map { BinaryHelpers.le32(vatBytes, at: hdrLen + $0 * 4) }
            } else if vatBytes.count >= 36 {
                // UDF 1.50 VAT trailer (36 bytes at end with "*UDF Virtual Alloc Tbl")
                let trailerStart = vatBytes.count - 36
                if BinaryHelpers.ascii(vatBytes, at: trailerStart + 4, length: 22).contains("Virtual Alloc Tbl") {
                    let count = trailerStart / 4
                    return (0..<count).map { BinaryHelpers.le32(vatBytes, at: $0 * 4) }
                }
            }
        }
        return []
    }

    private static func udfTagID(_ data: Data, offset: Int = 0) -> UInt16 {
        guard offset >= 0 && offset + 16 <= data.count else { return 0 }
        let base = data.startIndex + offset
        // Verify ECMA-167 16-byte tag checksum (byte 4 = sum of bytes 0..3 & 5..15 mod 256)
        var sum: UInt8 = 0
        for i in 0..<16 where i != 4 {
            sum &+= data[base + i]
        }
        guard sum == data[base + 4] else { return 0 }
        return BinaryHelpers.le16(data, at: offset)
    }

    private static func decodeDString(_ data: Data) -> String {
        guard !data.isEmpty else { return "" }
        let compID = data[data.startIndex]
        let payload = data.dropFirst()
        if compID == 8 {
            return String(bytes: payload, encoding: .isoLatin1) ?? ""
        } else if compID == 16 {
            return String(data: Data(payload), encoding: .utf16BigEndian) ?? ""
        }
        return String(bytes: data, encoding: .utf8) ?? ""
    }

    private static func parseUDFTimestamp(_ data: Data, at offset: Int) -> Date? {
        guard offset >= 0 && offset + 12 <= data.count else { return nil }
        let base = data.startIndex + offset
        let year = Int(BinaryHelpers.le16(data, at: offset + 2))
        let month = Int(data[base + 4])
        let day = Int(data[base + 5])
        let hour = Int(data[base + 6])
        let minute = Int(data[base + 7])
        let second = Int(data[base + 8])
        guard year >= 1970 && year <= 2150, month >= 1 && month <= 12, day >= 1 && day <= 31 else { return nil }
        var comps = DateComponents()
        comps.year = year; comps.month = month; comps.day = day
        comps.hour = hour; comps.minute = minute; comps.second = second
        return Calendar(identifier: .gregorian).date(from: comps)
    }

    // MARK: - ISO-9660 (ECMA-119) Parser

    public static func parseISO9660(reader: DiscSectorReader) -> (fsType: String, nodes: [DiscFSNode], notes: [String])? {
        // Scan volume descriptors starting at LBA 16 for Primary Volume Descriptor (type 1, "CD001")
        var pvd: Data?
        for lba in UInt32(16)..<UInt32(32) {
            guard let sec = try? reader.readSector(lba: lba), sec.count >= 2048 else { break }
            let magic = BinaryHelpers.ascii(sec, at: 1, length: 5)
            guard magic == "CD001" else { continue }
            let type = sec[sec.startIndex]
            if type == 1 {
                pvd = sec
                break
            } else if type == 255 {
                break
            }
        }
        guard let pvdData = pvd else { return nil }

        let rootOff = 156
        let rootLBA = BinaryHelpers.le32(pvdData, at: rootOff + 2)
        let rootLen = BinaryHelpers.le32(pvdData, at: rootOff + 10)
        guard rootLBA > 0 && rootLen > 0 else { return nil }

        var nodes: [DiscFSNode] = []

        func walkISODir(lba: UInt32, byteLen: UInt32, prefix: String, depth: Int) {
            guard depth < 6 else { return }
            let secs = min(64, max(1, Int((byteLen + 2047) / 2048)))
            guard let dirData = try? reader.readSectors(lba: lba, count: secs) else { return }

            var p = 0
            let limit = min(Int(byteLen), dirData.count)
            while p < limit {
                let recLen = Int(dirData[dirData.startIndex + p])
                if recLen == 0 {
                    // Advance to next 2048-byte sector boundary
                    p = ((p / 2048) + 1) * 2048
                    continue
                }
                guard p + recLen <= dirData.count && recLen >= 34 else { break }
                let extLBA = BinaryHelpers.le32(dirData, at: p + 2)
                let dataLen = UInt64(BinaryHelpers.le32(dirData, at: p + 10))
                let flags = dirData[dirData.startIndex + p + 25]
                let nameLen = Int(dirData[dirData.startIndex + p + 32])
                guard nameLen > 0 && p + 33 + nameLen <= p + recLen else {
                    p += recLen
                    continue
                }

                // Skip "." (0x00) and ".." (0x01)
                let firstChar = dirData[dirData.startIndex + p + 33]
                if nameLen == 1 && (firstChar == 0x00 || firstChar == 0x01) {
                    p += recLen
                    continue
                }

                var name = BinaryHelpers.ascii(dirData, at: p + 33, length: nameLen)
                if let semi = name.firstIndex(of: ";") {
                    name = String(name[..<semi])
                }
                if name.hasSuffix(".") {
                    name.removeLast()
                }
                let isDir = (flags & 0x02) != 0
                let modDate = parseISODate(dirData, at: p + 18)
                let fullPath = prefix.isEmpty ? name : "\(prefix)/\(name)"

                if isDir {
                    nodes.append(DiscFSNode(path: fullPath, sizeBytes: 0, extents: [], inlineData: nil, modifiedAt: modDate, isDirectory: true))
                    walkISODir(lba: extLBA, byteLen: UInt32(min(dataLen, UInt64(UInt32.max))), prefix: fullPath, depth: depth + 1)
                } else {
                    nodes.append(DiscFSNode(
                        path: fullPath,
                        sizeBytes: dataLen,
                        extents: [DiscFileExtent(startLBA: extLBA, byteLength: dataLen)],
                        inlineData: nil,
                        modifiedAt: modDate,
                        isDirectory: false
                    ))
                }
                p += recLen
            }
        }

        walkISODir(lba: rootLBA, byteLen: rootLen, prefix: "", depth: 0)
        guard !nodes.isEmpty else { return nil }
        return ("ISO-9660", nodes, ["Parsed ISO-9660 PVD (root LBA 0x\(String(rootLBA, radix: 16)))"])
    }

    private static func parseISODate(_ data: Data, at offset: Int) -> Date? {
        guard offset >= 0 && offset + 7 <= data.count else { return nil }
        let b = data.startIndex + offset
        let year = 1900 + Int(data[b])
        let month = Int(data[b + 1])
        let day = Int(data[b + 2])
        let hour = Int(data[b + 3])
        let minute = Int(data[b + 4])
        let second = Int(data[b + 5])
        guard year >= 1970 && year <= 2150, month >= 1 && month <= 12, day >= 1 && day <= 31 else { return nil }
        var comps = DateComponents()
        comps.year = year; comps.month = month; comps.day = day
        comps.hour = hour; comps.minute = minute; comps.second = second
        return Calendar(identifier: .gregorian).date(from: comps)
    }
}
