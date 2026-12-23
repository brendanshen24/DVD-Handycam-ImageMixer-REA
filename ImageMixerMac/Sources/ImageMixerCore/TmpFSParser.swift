import Foundation

/// Parsed result of Sony's unfinalized DVD-Video `TmpFS` structures (`sonypvt2.sys`).
public struct TmpFSParseResult: Sendable {
    public let version: UInt16
    public let anchorLBA: UInt32?
    public let vmgiLBA: UInt32
    public let files: [VirtualDiscFile]
    public let notes: [String]
}

/// Complete user-mode implementation of Sony's `sonypvt2.sys` (`TmpfsMount` / `TmpfsLookUp`).
/// Supports:
/// - `DVDV-TMPVMGI` v2 (`0x0020`/`0x002x`) via `TMPVMGI-ANCP` anchor at `0x2C0`/`0x2E0` (DVD-RW Video mode)
/// - `DVDV-TMPVMGI` v2 fallback reverse scan `0x6E0`..`0x500` / `0x4E0`..`0x300` step `0x20`
/// - `DVDV-TMPVMGI` v1 (`0x0010`/`0x001x`) direct at `0x2C0` (DVD+RW & early DVD-RW)
/// - Unfinalized DVD-R multi-track incremental scan via SCSI `READ DISC INFO` + `READ TRACK INFO`
/// - Offline `.iso`/`.img` DVD-R tail ECC-block scan
/// - Full 16-sector (32 KB) VMGI read (supports up to 99 VTS entries + optional `VTS_XX_0.VOB` + `TMP-EXT-INFO` stills)
public enum TmpFSParser {
    private static let magicVmgi = Data("DVDV-TMPVMGI".utf8)
    private static let magicAncp = Data("TMPVMGI-ANCP".utf8)
    private static let magicExt  = Data("TMP-EXT-INFO".utf8)
    private static let magicCat  = Data("CAT-INF-0001".utf8)

    /// Attempts to discover and parse Sony `TmpFS` on a raw sector reader.
    public static func probe(reader: DiscSectorReader) -> TmpFSParseResult? {
        var notes: [String] = []

        // 1. Check LBA 0x2C0 and 0x2E0 (DVD-RW & DVD+RW standard Sony TmpFS locations)
        let sec2C0 = try? reader.readSector(lba: 0x2C0)
        let sec2E0 = try? reader.readSector(lba: 0x2E0)

        // 1a. Direct DVDV-TMPVMGI at 0x2C0 (DVD+RW / v1 format; sonypvt2.sys!0001A778)
        if let s = sec2C0, s.count >= 2048, s.prefix(12) == magicVmgi {
            let full = readVmgiBlock(reader: reader, startLBA: 0x2C0) ?? s
            if let parsed = parseVmgiData(full, reader: reader, anchorLBA: nil, vmgiLBA: 0x2C0, notes: notes + ["Found direct DVDV-TMPVMGI at LBA 0x2C0"]) {
                return parsed
            }
        }

        // 1b. Anchor TMPVMGI-ANCP at 0x2C0 or 0x2E0 (DVD-RW Video mode; sonypvt2.sys!0001A8C2)
        for (anchorLBA, secOpt) in [(UInt32(0x2C0), sec2C0), (UInt32(0x2E0), sec2E0)] {
            guard let sec = secOpt, sec.count >= 2048, sec.prefix(12) == magicAncp else { continue }
            let priLBA = BinaryHelpers.be32(sec, at: 0x10)
            let bakLBA = BinaryHelpers.be32(sec, at: 0x14)
            notes.append(String(format: "Found TMPVMGI-ANCP anchor at LBA 0x%X (primary=0x%X, backup=0x%X)", anchorLBA, priLBA, bakLBA))

            for cand in [priLBA, bakLBA] where cand != 0 {
                if let vmgi = readVmgiBlock(reader: reader, startLBA: cand),
                   vmgi.prefix(12) == magicVmgi,
                   let parsed = parseVmgiData(vmgi, reader: reader, anchorLBA: anchorLBA, vmgiLBA: cand, notes: notes) {
                    return parsed
                }
            }
        }

        // 2. Unfinalized DVD-R multi-track scan via SCSI READ DISC INFO + READ TRACK INFO (sonypvt2.sys!0001A55B)
        if let discInfo = reader.readDiscInformation(), discInfo.lastTrack >= 1 {
            notes.append("SCSI DiscInfo: status=\(discInfo.statusDescription), tracks=\(discInfo.firstTrack)..\(discInfo.lastTrack), erasable=\(discInfo.erasable)")
            let maxTrack = min(discInfo.lastTrack, 99)
            for trk in stride(from: maxTrack, through: max(1, discInfo.firstTrack), by: -1) {
                guard let ti = reader.readTrackInformation(track: trk), !ti.isBlank else { continue }
                var candidateEndAddresses: [UInt32] = []
                if ti.lraValid && ti.lastRecordedAddress >= 16 {
                    candidateEndAddresses.append(ti.lastRecordedAddress)
                }
                if ti.nwaValid && ti.nextWritableAddress >= 16 {
                    candidateEndAddresses.append(ti.nextWritableAddress &- 1)
                }
                if ti.trackSize >= 16 {
                    candidateEndAddresses.append(ti.trackStartAddress &+ ti.trackSize &- 1)
                }

                var tried = Set<UInt32>()
                for endAddr in candidateEndAddresses {
                    // Align down to 16-sector DVD ECC block boundary (exact sonypvt2.sys!0001A5C7 formula)
                    let blockLBA: UInt32
                    if (endAddr % 16) > 0 {
                        blockLBA = (endAddr / 16) * 16
                    } else if endAddr >= 16 {
                        blockLBA = endAddr - 16
                    } else {
                        continue
                    }
                    // Also check blockLBA - 16 in case trailing linking/padding ECC block exists
                    for lba in [blockLBA, blockLBA >= 16 ? blockLBA - 16 : blockLBA] {
                        guard tried.insert(lba).inserted else { continue }
                        if let vmgi = readVmgiBlock(reader: reader, startLBA: lba),
                           vmgi.prefix(12) == magicVmgi {
                            var n2 = notes
                            n2.append(String(format: "Found DVD-R incremental DVDV-TMPVMGI in track %d at LBA 0x%X", trk, lba))
                            if let parsed = parseVmgiData(vmgi, reader: reader, anchorLBA: nil, vmgiLBA: lba, notes: n2) {
                                return parsed
                            }
                        }
                    }
                }
            }
        }

        // 3. DVD-RW fallback reverse scan 0x6E0..0x500 (backup) and 0x4E0..0x300 (primary) step 0x20 (sonypvt2.sys!0001AA08)
        for bakLBA in stride(from: UInt32(0x6E0), through: UInt32(0x500), by: -0x20) {
            let priLBA = bakLBA - 0x200
            for cand in [priLBA, bakLBA] {
                if let s = try? reader.readSector(lba: cand), s.prefix(12) == magicVmgi {
                    let full = readVmgiBlock(reader: reader, startLBA: cand) ?? s
                    var n2 = notes
                    n2.append(String(format: "Recovered DVDV-TMPVMGI via reverse scan at LBA 0x%X", cand))
                    if let parsed = parseVmgiData(full, reader: reader, anchorLBA: nil, vmgiLBA: cand, notes: n2) {
                        return parsed
                    }
                }
            }
        }

        // 4. Offline DVD-R image tail scan (check last 64 ECC blocks of an .iso/.img file)
        if let total = reader.totalSectors, total >= 32 {
            let lastECC = ((total - 1) / 16) * 16
            let minECC = lastECC > 64 * 16 ? lastECC - 64 * 16 : 0
            var cur = lastECC
            while cur >= minECC {
                if let s = try? reader.readSector(lba: cur), s.prefix(12) == magicVmgi {
                    let full = readVmgiBlock(reader: reader, startLBA: cur) ?? s
                    var n2 = notes
                    n2.append(String(format: "Found DVD-R tail DVDV-TMPVMGI in disc image at LBA 0x%X", cur))
                    if let parsed = parseVmgiData(full, reader: reader, anchorLBA: nil, vmgiLBA: cur, notes: n2) {
                        return parsed
                    }
                }
                if cur < 16 { break }
                cur -= 16
            }
        }

        return nil
    }

    /// Reads up to 16 sectors (32,768 bytes — full DVD ECC block) for `DVDV-TMPVMGI`.
    private static func readVmgiBlock(reader: DiscSectorReader, startLBA: UInt32) -> Data? {
        if let block = try? reader.readSectors(lba: startLBA, count: 16), block.count >= 2048 {
            return block
        }
        // Fallback to single sector if disc image only has 1 sector written
        return try? reader.readSector(lba: startLBA)
    }

    /// Parses raw `DVDV-TMPVMGI` bytes (v1 `0x1x` or v2 `0x2x`) into virtual files.
    public static func parseVmgiData(
        _ data: Data,
        reader: DiscSectorReader? = nil,
        anchorLBA: UInt32? = nil,
        vmgiLBA: UInt32 = 0,
        notes: [String] = []
    ) -> TmpFSParseResult? {
        guard data.count >= 0x100, data.prefix(12) == magicVmgi else { return nil }

        let version = BinaryHelpers.be16(data, at: 0x20)
        let major = version & 0xFFF0
        var outNotes = notes
        var files: [VirtualDiscFile] = []

        if major == 0x0010 {
            // Version 1.x format (`sonypvt2.sys` 00019376 / 000194B9 / 00019807)
            let vtsCount = Int(data[data.startIndex + 0x22])
            guard vtsCount > 0 && vtsCount <= 99 else { return nil }
            let headerTz = BinaryHelpers.be16(data, at: 0x24)
            let tblOff = 0x100
            let strideSize = 0x100
            outNotes.append(String(format: "Parsed DVDV-TMPVMGI v1 (0x%04X): %d VTS entries", version, vtsCount))

            for i in 0..<vtsCount {
                let off = tblOff + i * strideSize
                guard off + 0x40 <= data.count else { break }

                let ifoLba = BinaryHelpers.be32(data, at: off + 0x00)
                let vobLba = BinaryHelpers.be32(data, at: off + 0x04)
                let bupLba = BinaryHelpers.be32(data, at: off + 0x08)
                let factorByte = UInt64(data[data.startIndex + off + 0x0D])
                let vobUnits = UInt64(BinaryHelpers.be32(data, at: off + 0x10))
                let unitMult = UInt64(BinaryHelpers.be16(data, at: off + 0x16))
                let vobSecs = vobUnits * max(1, unitMult) * max(1, factorByte)
                let ifoSecs = UInt64(BinaryHelpers.be16(data, at: off + 0x1A))

                let ifoDate = BinaryHelpers.decodeSonyV1Date7(data, at: off + 0x20, tzField: headerTz)
                let vobDate = BinaryHelpers.decodeSonyV1Date7(data, at: off + 0x28, tzField: headerTz)
                let num = String(format: "%02d", i + 1)

                if ifoLba > 0 && ifoSecs > 0 {
                    files.append(VirtualDiscFile(path: "VIDEO_TS/VTS_\(num)_0.IFO", startLBA: ifoLba, sizeBytes: ifoSecs * 2048, modifiedAt: ifoDate))
                }
                if bupLba > 0 && ifoSecs > 0 {
                    files.append(VirtualDiscFile(path: "VIDEO_TS/VTS_\(num)_0.BUP", startLBA: bupLba, sizeBytes: ifoSecs * 2048, modifiedAt: ifoDate))
                }
                if vobLba > 0 && vobSecs > 0 {
                    files.append(VirtualDiscFile(path: "VIDEO_TS/VTS_\(num)_1.VOB", startLBA: vobLba, sizeBytes: vobSecs * 2048, modifiedAt: vobDate ?? ifoDate))
                }
            }
        } else {
            // Version 2.x format (or default compatible layout; `sonypvt2.sys` 00019366 / 00019452 / 0001979F / 00019966)
            let vtsCount = Int(data[data.startIndex + 0x24])
            guard vtsCount > 0 && vtsCount <= 99 else { return nil }
            let tblOff = Int(BinaryHelpers.be32(data, at: 0x60))
            guard tblOff >= 0x80 && tblOff < data.count else { return nil }
            let strideSize = 0x80
            outNotes.append(String(format: "Parsed DVDV-TMPVMGI v2 (0x%04X): %d VTS entries at offset 0x%X", version, vtsCount, tblOff))

            for i in 0..<vtsCount {
                let off = tblOff + i * strideSize
                guard off + 0x40 <= data.count else { break }

                let ifoLba = BinaryHelpers.be32(data, at: off + 0x00)
                let bupLba = BinaryHelpers.be32(data, at: off + 0x04)
                let vobLba = BinaryHelpers.be32(data, at: off + 0x08)
                let vobSecs = UInt64(BinaryHelpers.be32(data, at: off + 0x0C))
                let hasMenuVob = data[data.startIndex + off + 0x10] == 1
                let ifoSecs = UInt64(BinaryHelpers.be16(data, at: off + 0x16))
                let menuVobLba = BinaryHelpers.be32(data, at: off + 0x18)
                let menuVobSecs = UInt64(BinaryHelpers.be32(data, at: off + 0x1C))
                let tz = BinaryHelpers.be16(data, at: off + 0x30)
                let ifoDate = BinaryHelpers.decodeSonyPackedDate5(data, at: off + 0x32, tzField: tz)
                let vobDate = BinaryHelpers.decodeSonyPackedDate5(data, at: off + 0x37, tzField: tz)
                let num = String(format: "%02d", i + 1)

                if ifoLba > 0 && ifoSecs > 0 {
                    files.append(VirtualDiscFile(path: "VIDEO_TS/VTS_\(num)_0.IFO", startLBA: ifoLba, sizeBytes: ifoSecs * 2048, modifiedAt: ifoDate))
                }
                if bupLba > 0 && ifoSecs > 0 {
                    files.append(VirtualDiscFile(path: "VIDEO_TS/VTS_\(num)_0.BUP", startLBA: bupLba, sizeBytes: ifoSecs * 2048, modifiedAt: ifoDate))
                }
                if vobLba > 0 && vobSecs > 0 {
                    files.append(VirtualDiscFile(path: "VIDEO_TS/VTS_\(num)_1.VOB", startLBA: vobLba, sizeBytes: vobSecs * 2048, modifiedAt: vobDate ?? ifoDate))
                }
                if hasMenuVob && menuVobLba > 0 && menuVobSecs > 0 {
                    files.append(VirtualDiscFile(path: "VIDEO_TS/VTS_\(num)_0.VOB", startLBA: menuVobLba, sizeBytes: menuVobSecs * 2048, modifiedAt: ifoDate))
                }
            }

            // Optional extended directory tree (`TMP-EXT-INFO` / `CAT-INF-0001` — still images on Handycam discs)
            if let rdr = reader, (data[data.startIndex + 0x30] & 0x01) != 0 {
                let extLBA = BinaryHelpers.be32(data, at: 0x40)
                if extLBA > 0 {
                    let extFiles = parseExtendedInfo(reader: rdr, extLBA: extLBA, expectedVersion: version)
                    if !extFiles.isEmpty {
                        outNotes.append("Found \(extFiles.count) extended still/data file(s) via TMP-EXT-INFO")
                        files.append(contentsOf: extFiles)
                    }
                }
            }
        }

        guard !files.isEmpty else { return nil }
        return TmpFSParseResult(
            version: version,
            anchorLBA: anchorLBA,
            vmgiLBA: vmgiLBA,
            files: files,
            notes: outNotes
        )
    }

    /// Parses Sony's `TMP-EXT-INFO` / `CAT-INF-0001` extended file catalog (`sonypvt2.sys!00019AF6` & `0001B4B9`).
    private static func parseExtendedInfo(reader: DiscSectorReader, extLBA: UInt32, expectedVersion: UInt16) -> [VirtualDiscFile] {
        guard let extBlock = try? reader.readSectors(lba: extLBA, count: 2),
              extBlock.count >= 2048,
              extBlock.prefix(12) == magicExt else {
            return []
        }
        let ver = BinaryHelpers.be16(extBlock, at: 0x0C)
        guard ver == expectedVersion else { return [] }
        let catCount = Int(extBlock[extBlock.startIndex + 0x10])
        guard catCount > 0 && catCount <= 64 else { return [] }

        var results: [VirtualDiscFile] = []
        for c in 0..<catCount {
            let descOff = 0x18 + c * 12
            guard descOff + 8 <= extBlock.count else { break }
            let catLBA = BinaryHelpers.be32(extBlock, at: descOff)
            let catSectors = BinaryHelpers.be32(extBlock, at: descOff + 4)
            guard catLBA > 0 && catSectors > 0 && catSectors <= 256 else { continue }
            guard let catSec = try? reader.readSector(lba: catLBA),
                  catSec.prefix(12) == magicCat else { continue }

            let dir1 = BinaryHelpers.ascii(catSec, at: 0x10, length: 8).trimmingCharacters(in: CharacterSet(charactersIn: "\0 "))
            let dir2 = BinaryHelpers.ascii(catSec, at: 0x18, length: 8).trimmingCharacters(in: CharacterSet(charactersIn: "\0 "))
            let entryCount = Int(BinaryHelpers.be16(catSec, at: 0x38))
            guard entryCount > 0 && entryCount <= 9999 else { continue }

            var prefix = dir1
            if !dir2.isEmpty { prefix = prefix.isEmpty ? dir2 : "\(prefix)/\(dir2)" }

            let totalBytes = 0x3C + entryCount * 0x1C
            let neededSecs = min(Int(catSectors), (totalBytes + 2047) / 2048)
            guard let catData = try? reader.readSectors(lba: catLBA, count: max(1, neededSecs)) else { continue }

            for e in 0..<entryCount {
                let eo = 0x3C + e * 0x1C
                guard eo + 0x1C <= catData.count else { break }
                if catData[catData.startIndex + eo] == 0 { continue }
                let fname = BinaryHelpers.ascii(catData, at: eo, length: 12).trimmingCharacters(in: CharacterSet(charactersIn: "\0 "))
                guard !fname.isEmpty else { continue }
                // 24-bit LBA at +0x0D..+0x0F, 32-bit byte size at +0x10..+0x13 (`sonypvt2.sys!0001B83D..0001B890`)
                let fLba = (UInt32(catData[catData.startIndex + eo + 0x0D]) << 16)
                    | (UInt32(catData[catData.startIndex + eo + 0x0E]) << 8)
                    | UInt32(catData[catData.startIndex + eo + 0x0F])
                let fSize = UInt64(BinaryHelpers.be32(catData, at: eo + 0x10))
                let tz = BinaryHelpers.be16(catData, at: eo + 0x14)
                let fDate = BinaryHelpers.decodeSonyPackedDate5(catData, at: eo + 0x16, tzField: tz)
                let fullPath = prefix.isEmpty ? fname : "\(prefix)/\(fname)"
                results.append(VirtualDiscFile(path: fullPath, startLBA: fLba, sizeBytes: fSize, modifiedAt: fDate))
            }
        }
        return results
    }
}
