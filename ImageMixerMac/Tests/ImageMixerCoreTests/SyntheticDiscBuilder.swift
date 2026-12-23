import Foundation
@testable import ImageMixerCore

/// In-memory sector reader that can also simulate SCSI `READ DISC INFORMATION` + `READ TRACK INFORMATION`
/// (e.g. for unfinalized incremental DVD-R discs!).
final class MockSCSIDiscReader: DiscSectorReader, @unchecked Sendable {
    let sourceName: String
    private var sectors: [UInt32: Data]
    private let maxSectorCount: UInt32
    private let mockMediaStatus: DiscMediaStatus?
    private let mockTracks: [DiscTrackInfo]
    private let mockInquiry: (vendor: String, product: String, revision: String)?

    var totalSectors: UInt32? { maxSectorCount }

    init(
        sourceName: String = "Mock SONY DVD HANDYCAM",
        imageData: Data,
        mediaStatus: DiscMediaStatus? = nil,
        tracks: [DiscTrackInfo] = [],
        inquiry: (vendor: String, product: String, revision: String)? = ("SONY", "DVD HANDYCAM DDX", "1.00")
    ) {
        self.sourceName = sourceName
        self.maxSectorCount = UInt32(imageData.count / 2048)
        self.mockMediaStatus = mediaStatus
        self.mockTracks = tracks
        self.mockInquiry = inquiry
        var map: [UInt32: Data] = [:]
        for lba in 0..<self.maxSectorCount {
            let off = Int(lba) * 2048
            let slice = imageData.subdata(in: off..<(off + 2048))
            if slice.contains(where: { $0 != 0 }) {
                map[lba] = slice
            }
        }
        self.sectors = map
    }

    func readSectors(lba: UInt32, count: Int) throws -> Data {
        guard UInt64(lba) + UInt64(count) <= UInt64(maxSectorCount) else {
            throw ImageMixerError.sectorReadFailed(lba: lba, count: count, detail: "Out of mock disc bounds")
        }
        var out = Data(capacity: count * 2048)
        let zero = Data(count: 2048)
        for i in 0..<count {
            let sec = sectors[lba &+ UInt32(i)] ?? zero
            out.append(sec)
        }
        return out
    }

    func readDiscInformation() -> DiscMediaStatus? { mockMediaStatus }
    func readTrackInformation(track: Int) -> DiscTrackInfo? { mockTracks.first(where: { $0.trackNumber == track }) }
    func inquiryStrings() -> (vendor: String, product: String, revision: String)? { mockInquiry }
}

/// Generates binary-authentic Sony DVD Handycam disc images (Unfinalized TmpFS v1/v2/DVD-R,
/// Finalized ISO-9660 DVD-Video, UDF 2.00 DVD-VR, and Raw MPEG-2) embedding real MPEG-2 + AC-3 clips.
enum SyntheticDiscBuilder {

    /// Locates the bundled real Sony DVD Handycam MPEG-2+AC-3 samples in the repository.
    static func repoSampleURL(pal: Bool = false) -> URL {
        // Tests run from ImageMixerMac/ or via SPM; locate repo root cleanly from #filePath
        let thisFile = URL(fileURLWithPath: #filePath)
        let repoRoot = thisFile
            .deletingLastPathComponent() // ImageMixerCoreTests
            .deletingLastPathComponent() // Tests
            .deletingLastPathComponent() // ImageMixerMac
            .deletingLastPathComponent() // DVD-Handycam-ImageMixer-REA
        let name = pal ? "Opening_pal.mpg" : "Opening_ntsc.mpg"
        return repoRoot.appendingPathComponent("ImageMixerWin11/app/Opening/dvd/\(name)")
    }

    /// Loads a real MPEG-2 sample padded to 2048-byte DVD sectors, optionally prepending a Sony VOBU
    /// carrying authentic `ARI_DATA` + `USRTYPE1` recording date/time metadata.
    static func makeClipVOB(
        from sampleURL: URL,
        maxSectors: Int = 256,
        recordedAt: (year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int)? = nil,
        isStill: Bool = false,
        isDVDVR: Bool = false
    ) throws -> Data {
        let raw = try Data(contentsOf: sampleURL)
        let takeBytes = min(raw.count, maxSectors * 2048)
        let alignedLen = (takeBytes / 2048) * 2048
        let videoPayload = raw.prefix(alignedLen)

        guard let rec = recordedAt else {
            return Data(videoPayload)
        }

        if isDVDVR {
            // Prepend 1-sector DVD-VR RDI_PCK (`00 00 01 BA` + `00 00 01 BB` + `00 00 01 BF` with ARI_DATA at +0x68)
            var rdi = makeEmptyPackWithPrivate2(ariOffset: 0x68, recordedAt: rec, isStill: isStill)
            rdi.append(videoPayload)
            return rdi
        } else {
            // Prepend 2-sector DVD-Video VOBU header:
            //   Sector 0: DVD NAV pack (00 00 01 BA ... 00 00 01 BB ... 00 00 01 BF PCI + DSI)
            //   Sector 1: Padding pack (00 00 01 BA ... 00 00 01 BE) with Sony ARI_DATA at +0x18 (= +0x818 from VOBU start!)
            var lead = makeDVDNavPack(lba: 0)
            lead.append(makeSonyARIPaddingPack(recordedAt: rec, isStill: isStill))
            lead.append(videoPayload)
            return lead
        }
    }

    static func makeDVDNavPack(lba: UInt32) -> Data {
        var sec = [UInt8](repeating: 0, count: 2048)
        // MPEG-2 Pack header (14 bytes)
        sec[0] = 0x00; sec[1] = 0x00; sec[2] = 0x01; sec[3] = 0xBA
        MPEG2Rebaser.encodeSCR(base: 0, ext: 0, into: &sec, at: 4)
        sec[10] = 0x01; sec[11] = 0x89; sec[12] = 0xC3; sec[13] = 0xF8
        // System header (24 bytes: 0x0E..0x25)
        sec[0x0E] = 0x00; sec[0x0F] = 0x00; sec[0x10] = 0x01; sec[0x11] = 0xBB
        sec[0x12] = 0x00; sec[0x13] = 0x12 // len = 18
        // Private Stream 2 PCI (0x26..0x406: 6 + 980 = 986 bytes)
        sec[0x26] = 0x00; sec[0x27] = 0x00; sec[0x28] = 0x01; sec[0x29] = 0xBF
        sec[0x2A] = 0x03; sec[0x2B] = 0xD4 // 980 bytes
        sec[0x2C] = 0x00 // substream PCI
        writeBE32(&sec, at: 0x2D, lba)
        // Private Stream 2 DSI (0x400..0x7FF)
        let dsiPos = 0x26 + 6 + 980 // 0x400
        sec[dsiPos] = 0x00; sec[dsiPos + 1] = 0x00; sec[dsiPos + 2] = 0x01; sec[dsiPos + 3] = 0xBF
        sec[dsiPos + 4] = 0x03; sec[dsiPos + 5] = 0xFA // 1018 bytes
        sec[dsiPos + 6] = 0x01 // substream DSI
        return Data(sec)
    }

    private static func makeSonyARIPaddingPack(
        recordedAt: (year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int),
        isStill: Bool
    ) -> Data {
        var sec = [UInt8](repeating: 0, count: 2048)
        // MPEG-2 Pack header (14 bytes)
        sec[0] = 0x00; sec[1] = 0x00; sec[2] = 0x01; sec[3] = 0xBA
        MPEG2Rebaser.encodeSCR(base: 0, ext: 0, into: &sec, at: 4)
        sec[10] = 0x01; sec[11] = 0x89; sec[12] = 0xC3; sec[13] = 0xF8
        // Padding stream PES (00 00 01 BE), length = 2048 - 20 = 2028 (0x07EC)
        sec[0x0E] = 0x00; sec[0x0F] = 0x00; sec[0x10] = 0x01; sec[0x11] = 0xBE
        sec[0x12] = 0x07; sec[0x13] = 0xEC
        writeSonyARIData(&sec, at: 0x18, recordedAt: recordedAt, isStill: isStill)
        return Data(sec)
    }

    private static func makeEmptyPackWithPrivate2(
        ariOffset: Int,
        recordedAt: (year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int),
        isStill: Bool
    ) -> Data {
        var sec = [UInt8](repeating: 0, count: 2048)
        sec[0] = 0x00; sec[1] = 0x00; sec[2] = 0x01; sec[3] = 0xBA
        MPEG2Rebaser.encodeSCR(base: 0, ext: 0, into: &sec, at: 4)
        sec[10] = 0x01; sec[11] = 0x89; sec[12] = 0xC3; sec[13] = 0xF8
        sec[0x0E] = 0x00; sec[0x0F] = 0x00; sec[0x10] = 0x01; sec[0x11] = 0xBF
        sec[0x12] = 0x07; sec[0x13] = 0xEC
        writeSonyARIData(&sec, at: ariOffset, recordedAt: recordedAt, isStill: isStill)
        return Data(sec)
    }

    static func writeSonyARIData(
        _ buf: inout [UInt8],
        at off: Int,
        recordedAt: (year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int),
        isStill: Bool
    ) {
        writeASCII(&buf, at: off, "ARI_DATA")
        writeBE16(&buf, at: off + 8, 0x0100)
        buf[off + 0x0A] = 0xFF
        buf[off + 0x0B] = 0xFF
        writeASCII(&buf, at: off + 0x1E, "USRTYPE1")
        // TLV at +0x26: tag 'ST' (0x5354), len 1, val = isStill ? 1 : 0
        writeBE16(&buf, at: off + 0x26, 0x5354)
        buf[off + 0x28] = 1
        buf[off + 0x29] = isStill ? 1 : 0
        buf[off + 0x9E] = 0xFF
        buf[off + 0x9F] = 0xFF
        let packed = encodeSonyPackedDate5(
            year: recordedAt.year, month: recordedAt.month, day: recordedAt.day,
            hour: recordedAt.hour, minute: recordedAt.minute, second: recordedAt.second
        )
        for i in 0..<5 { buf[off + 0xA2 + i] = packed[i] }
        buf[off + 0xA7] = 0xFF
    }

    static func encodeSonyPackedDate5(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int) -> [UInt8] {
        var v: UInt64 = 0
        v |= UInt64(year & 0x3FFF) << 26
        v |= UInt64(month & 0x0F) << 22
        v |= UInt64(day & 0x1F) << 17
        v |= UInt64(hour & 0x1F) << 12
        v |= UInt64(minute & 0x3F) << 6
        v |= UInt64(second & 0x3F)
        return [
            UInt8((v >> 32) & 0xFF),
            UInt8((v >> 24) & 0xFF),
            UInt8((v >> 16) & 0xFF),
            UInt8((v >> 8) & 0xFF),
            UInt8(v & 0xFF),
        ]
    }

    // MARK: - Build Valid DVD-Video VTS_XX_0.IFO

    struct ChapterSpec {
        let startSector: UInt32
        let sectorCount: UInt32
        let durationSeconds: Int
    }

    static func makeVTSIFO(isPAL: Bool, aspect16x9: Bool = false, chapters: [ChapterSpec]) -> Data {
        // 3 sectors (6144 bytes): Sector 0 = VTSI, Sector 1 = VTS_PTT_SRPT, Sector 2 = VTS_PGCIT
        var ifo = [UInt8](repeating: 0, count: 3 * 2048)
        writeASCII(&ifo, at: 0x00, "DVDVIDEO-VTS")
        writeBE32(&ifo, at: 0x0C, 2) // last sector of VTS
        writeBE32(&ifo, at: 0x1C, 2) // last sector of VTSI
        writeBE16(&ifo, at: 0x20, 0x0011) // DVD spec 1.1
        writeBE32(&ifo, at: 0xC8, 1) // VTS_PTT_SRPT at sector 1
        writeBE32(&ifo, at: 0xCC, 2) // VTS_PGCIT at sector 2

        // VTS_V_ATR (0x200): bits 15-14=01(MPEG-2), 13-12=00(NTSC)/01(PAL), 11-10=00(4:3)/11(16:9), 4-3=00(720)
        var vAtr: UInt16 = 0x4000
        if isPAL { vAtr |= (1 << 12) }
        if aspect16x9 { vAtr |= (3 << 10) }
        writeBE16(&ifo, at: 0x200, vAtr)

        // Audio: 1 stream, AC-3 48kHz Stereo
        writeBE16(&ifo, at: 0x202, 1)
        ifo[0x204] = 0x00 // AC-3 (coding mode 0)
        ifo[0x205] = 0x01 // 48kHz (0), 2 channels (1+1)

        // Sector 1: VTS_PTT_SRPT (1 title containing N chapters -> PGC 1, Program 1..N)
        let pttBase = 2048
        writeBE16(&ifo, at: pttBase + 0, 1) // 1 title
        let pttTableLen = 8 + 4 + chapters.count * 4
        writeBE32(&ifo, at: pttBase + 4, UInt32(pttTableLen - 1))
        writeBE32(&ifo, at: pttBase + 8, 12) // title 1 offset = 12
        for i in 0..<chapters.count {
            writeBE16(&ifo, at: pttBase + 12 + i * 4, 1)           // PGCN = 1
            writeBE16(&ifo, at: pttBase + 12 + i * 4 + 2, UInt16(i + 1)) // PGN = i+1
        }

        // Sector 2: VTS_PGCIT (1 PGC with N programs & N cells)
        let pgcitBase = 2 * 2048
        writeBE16(&ifo, at: pgcitBase + 0, 1) // 1 PGC
        writeBE32(&ifo, at: pgcitBase + 4, 1023)
        // SRP[0] at +8: rel offset = 16
        ifo[pgcitBase + 8] = 0x81 // Title 1 entry PGC
        writeBE32(&ifo, at: pgcitBase + 12, 16)

        let pgcOff = pgcitBase + 16
        ifo[pgcOff + 2] = UInt8(chapters.count) // nr_of_programs
        ifo[pgcOff + 3] = UInt8(chapters.count) // nr_of_cells
        let totalSecs = chapters.reduce(0) { $0 + $1.durationSeconds }
        writeDVDBCDTime(&ifo, at: pgcOff + 4, seconds: totalSecs, isPAL: isPAL)

        let pgMapRel = 0xEC
        let cellPbRel = pgMapRel + ((chapters.count + 3) / 4) * 4
        writeBE16(&ifo, at: pgcOff + 0xE6, UInt16(pgMapRel))
        writeBE16(&ifo, at: pgcOff + 0xE8, UInt16(cellPbRel))

        for (i, ch) in chapters.enumerated() {
            ifo[pgcOff + pgMapRel + i] = UInt8(i + 1) // Program i+1 starts at Cell i+1
            let co = pgcOff + cellPbRel + i * 24
            writeDVDBCDTime(&ifo, at: co + 4, seconds: ch.durationSeconds, isPAL: isPAL)
            writeBE32(&ifo, at: co + 8, ch.startSector)
            writeBE32(&ifo, at: co + 20, ch.startSector + ch.sectorCount - 1)
        }

        return Data(ifo)
    }

    // MARK: - 1. Unfinalized Sony DVD-RW Video Mode (TmpFS v2 `0x0020` + TMPVMGI-ANCP)

    static func buildUnfinalizedTmpFSV2Image(corruptAnchor: Bool = false) throws -> Data {
        let ntsc1 = try makeClipVOB(from: repoSampleURL(pal: false), maxSectors: 160,
                                    recordedAt: (2006, 7, 4, 15, 30, 12))
        let ntsc2 = try makeClipVOB(from: repoSampleURL(pal: false), maxSectors: 120,
                                    recordedAt: (2006, 7, 4, 16, 45, 50))
        let pal1  = try makeClipVOB(from: repoSampleURL(pal: true), maxSectors: 140,
                                    recordedAt: (2006, 8, 19, 10, 5, 33))

        var vts1Vob = Data()
        vts1Vob.append(ntsc1)
        vts1Vob.append(ntsc2)

        let s1 = UInt32(ntsc1.count / 2048)
        let s2 = UInt32(ntsc2.count / 2048)
        let s3 = UInt32(pal1.count / 2048)

        let ifo1 = makeVTSIFO(isPAL: false, chapters: [
            ChapterSpec(startSector: 0, sectorCount: s1, durationSeconds: 5),
            ChapterSpec(startSector: s1, sectorCount: s2, durationSeconds: 4),
        ])
        let ifo2 = makeVTSIFO(isPAL: true, aspect16x9: true, chapters: [
            ChapterSpec(startSector: 0, sectorCount: s3, durationSeconds: 6),
        ])

        // Layout on disc:
        //   0x2C0 / 0x2E0: TMPVMGI-ANCP (pointing to pri=0x320, bak=0x520)
        //   0x320 & 0x520: 16-sector DVDV-TMPVMGI v2 (0x0020)
        //   0x700: VTS_01_0.IFO (3 secs), 0x710: VTS_01_1.VOB, ...
        let vmgiPri: UInt32 = 0x320
        let vmgiBak: UInt32 = 0x520
        let ifo1Lba: UInt32 = 0x700
        let vob1Lba: UInt32 = 0x710
        let bup1Lba: UInt32 = vob1Lba + s1 + s2
        let ifo2Lba: UInt32 = bup1Lba + 16
        let vob2Lba: UInt32 = ifo2Lba + 16
        let bup2Lba: UInt32 = vob2Lba + s3
        let totalSecs = Int(bup2Lba + 32)

        var disc = [UInt8](repeating: 0, count: totalSecs * 2048)

        if !corruptAnchor {
            var ancp = [UInt8](repeating: 0, count: 2048)
            writeASCII(&ancp, at: 0, "TMPVMGI-ANCP")
            writeBE32(&ancp, at: 0x10, vmgiPri)
            writeBE32(&ancp, at: 0x14, vmgiBak)
            placeBytes(ancp, into: &disc, atLBA: 0x2C0)
            placeBytes(ancp, into: &disc, atLBA: 0x2E0)
        }

        // Build 16-sector DVDV-TMPVMGI v2
        var vmgi = [UInt8](repeating: 0, count: 16 * 2048)
        writeASCII(&vmgi, at: 0, "DVDV-TMPVMGI")
        writeBE16(&vmgi, at: 0x20, 0x0020) // v2.0
        vmgi[0x24] = 2                     // 2 VTSes
        writeBE32(&vmgi, at: 0x60, 0x0200) // table offset 0x200

        // VTS 1 entry at 0x200 (stride 0x80)
        writeTmpFSV2Entry(&vmgi, at: 0x200, ifoLba: ifo1Lba, bupLba: bup1Lba, vobLba: vob1Lba,
                          vobSecs: s1 + s2, ifoSecs: 3, date: (2006, 7, 4, 15, 30, 12))
        // VTS 2 entry at 0x280
        writeTmpFSV2Entry(&vmgi, at: 0x280, ifoLba: ifo2Lba, bupLba: bup2Lba, vobLba: vob2Lba,
                          vobSecs: s3, ifoSecs: 3, date: (2006, 8, 19, 10, 5, 33))

        placeBytes(vmgi, into: &disc, atLBA: vmgiPri)
        placeBytes(vmgi, into: &disc, atLBA: vmgiBak)
        placeData(ifo1, into: &disc, atLBA: ifo1Lba)
        placeData(vts1Vob, into: &disc, atLBA: vob1Lba)
        placeData(ifo1, into: &disc, atLBA: bup1Lba)
        placeData(ifo2, into: &disc, atLBA: ifo2Lba)
        placeData(pal1, into: &disc, atLBA: vob2Lba)
        placeData(ifo2, into: &disc, atLBA: bup2Lba)

        return Data(disc)
    }

    // MARK: - 2. Unfinalized Sony DVD+RW (TmpFS v1 `0x0010` direct at 0x2C0)

    static func buildUnfinalizedTmpFSV1Image() throws -> Data {
        let clip = try makeClipVOB(from: repoSampleURL(pal: false), maxSectors: 128,
                                   recordedAt: (2005, 12, 25, 9, 15, 0))
        let secs = UInt32(clip.count / 2048)
        let ifo = makeVTSIFO(isPAL: false, chapters: [
            ChapterSpec(startSector: 0, sectorCount: secs, durationSeconds: 4)
        ])

        let ifoLba: UInt32 = 0x340
        let vobLba: UInt32 = 0x350
        let bupLba: UInt32 = vobLba + secs
        let totalSecs = Int(bupLba + 32)
        var disc = [UInt8](repeating: 0, count: totalSecs * 2048)

        var vmgi = [UInt8](repeating: 0, count: 16 * 2048)
        writeASCII(&vmgi, at: 0, "DVDV-TMPVMGI")
        writeBE16(&vmgi, at: 0x20, 0x0010) // v1.0
        vmgi[0x22] = 1                     // 1 VTS
        writeBE16(&vmgi, at: 0x24, 0x0000)

        // Entry 0 at 0x100 (stride 0x100)
        writeBE32(&vmgi, at: 0x100 + 0x00, ifoLba)
        writeBE32(&vmgi, at: 0x100 + 0x04, vobLba)
        writeBE32(&vmgi, at: 0x100 + 0x08, bupLba)
        vmgi[0x100 + 0x0D] = 1             // factorByte
        writeBE32(&vmgi, at: 0x100 + 0x10, secs)
        writeBE16(&vmgi, at: 0x100 + 0x16, 1) // unitMult
        writeBE16(&vmgi, at: 0x100 + 0x1A, 3) // ifoSecs

        // 7-byte v1 date at +0x20: year(BE16), month, day, hour, min, sec
        writeBE16(&vmgi, at: 0x100 + 0x20, 2005)
        vmgi[0x100 + 0x22] = 12; vmgi[0x100 + 0x23] = 25
        vmgi[0x100 + 0x24] = 9;  vmgi[0x100 + 0x25] = 15; vmgi[0x100 + 0x26] = 0

        placeBytes(vmgi, into: &disc, atLBA: 0x2C0)
        placeData(ifo, into: &disc, atLBA: ifoLba)
        placeData(clip, into: &disc, atLBA: vobLba)
        placeData(ifo, into: &disc, atLBA: bupLba)
        return Data(disc)
    }

    // MARK: - 3. Unfinalized Incremental DVD-R (Multi-track SCSI LRA -> ECC-aligned DVDV-TMPVMGI)

    static func buildUnfinalizedDVDRMockReader() throws -> MockSCSIDiscReader {
        let clip = try makeClipVOB(from: repoSampleURL(pal: false), maxSectors: 128,
                                   recordedAt: (2007, 3, 10, 14, 22, 8))
        let secs = UInt32(clip.count / 2048)
        let ifo = makeVTSIFO(isPAL: false, chapters: [
            ChapterSpec(startSector: 0, sectorCount: secs, durationSeconds: 4)
        ])

        // No 0x2C0 anchor! Instead, track 2 ends with a 16-sector ECC-aligned DVDV-TMPVMGI at LBA 0x900
        let ifoLba: UInt32 = 0x700
        let vobLba: UInt32 = 0x710
        let bupLba: UInt32 = vobLba + secs
        let vmgiLba: UInt32 = 0x900
        let totalSecs = Int(vmgiLba + 32)
        var disc = [UInt8](repeating: 0, count: totalSecs * 2048)

        var vmgi = [UInt8](repeating: 0, count: 16 * 2048)
        writeASCII(&vmgi, at: 0, "DVDV-TMPVMGI")
        writeBE16(&vmgi, at: 0x20, 0x0021)
        vmgi[0x24] = 1
        writeBE32(&vmgi, at: 0x60, 0x0200)
        writeTmpFSV2Entry(&vmgi, at: 0x200, ifoLba: ifoLba, bupLba: bupLba, vobLba: vobLba,
                          vobSecs: secs, ifoSecs: 3, date: (2007, 3, 10, 14, 22, 8))

        placeData(ifo, into: &disc, atLBA: ifoLba)
        placeData(clip, into: &disc, atLBA: vobLba)
        placeData(ifo, into: &disc, atLBA: bupLba)
        placeBytes(vmgi, into: &disc, atLBA: vmgiLba)

        let mediaStatus = DiscMediaStatus(
            discStatusCode: 1, // Incomplete / Unfinalized
            lastSessionState: 1,
            erasable: false,
            firstTrack: 1,
            lastTrack: 2,
            totalSectors: UInt32(totalSecs)
        )
        let tracks = [
            DiscTrackInfo(trackNumber: 1, sessionNumber: 1, trackStartAddress: 0, nextWritableAddress: 0,
                          freeBlocks: 0, trackSize: 0x700, lastRecordedAddress: 0x6FF, lraValid: true, nwaValid: false, isBlank: false, isDamaged: false),
            DiscTrackInfo(trackNumber: 2, sessionNumber: 1, trackStartAddress: 0x700, nextWritableAddress: vmgiLba + 16,
                          freeBlocks: 100000, trackSize: 0x210, lastRecordedAddress: vmgiLba + 15, lraValid: true, nwaValid: true, isBlank: false, isDamaged: false),
        ]
        return MockSCSIDiscReader(sourceName: "SONY DVD-R Unfinalized", imageData: Data(disc), mediaStatus: mediaStatus, tracks: tracks)
    }

    // MARK: - 4. Finalized ISO-9660 DVD-Video Image

    static func buildFinalizedISO9660Image() throws -> Data {
        let clip = try makeClipVOB(from: repoSampleURL(pal: false), maxSectors: 120,
                                   recordedAt: (2008, 5, 1, 12, 0, 0))
        let secs = UInt32(clip.count / 2048)
        let ifo = makeVTSIFO(isPAL: false, chapters: [
            ChapterSpec(startSector: 0, sectorCount: secs, durationSeconds: 4)
        ])

        let rootDirLba: UInt32 = 20
        let vtsDirLba: UInt32 = 21
        let ifoLba: UInt32 = 30
        let vobLba: UInt32 = 40
        let totalSecs = Int(vobLba + secs + 16)
        var disc = [UInt8](repeating: 0, count: totalSecs * 2048)

        // LBA 16: ISO-9660 Primary Volume Descriptor
        var pvd = [UInt8](repeating: 0, count: 2048)
        pvd[0] = 1
        writeASCII(&pvd, at: 1, "CD001")
        pvd[6] = 1
        // Root directory record at offset 156
        pvd[156] = 34
        writeLE32(&pvd, at: 156 + 2, rootDirLba)
        writeLE32(&pvd, at: 156 + 10, 2048)
        pvd[156 + 25] = 0x02 // Directory
        pvd[156 + 32] = 1
        pvd[156 + 33] = 0x00
        placeBytes(pvd, into: &disc, atLBA: 16)

        // Root directory at LBA 20 containing VIDEO_TS
        var rootDir = [UInt8](repeating: 0, count: 2048)
        var p = 0
        p += writeISODirRecord(&rootDir, at: p, name: "\u{00}", lba: rootDirLba, len: 2048, isDir: true)
        p += writeISODirRecord(&rootDir, at: p, name: "\u{01}", lba: rootDirLba, len: 2048, isDir: true)
        p += writeISODirRecord(&rootDir, at: p, name: "VIDEO_TS", lba: vtsDirLba, len: 2048, isDir: true)
        placeBytes(rootDir, into: &disc, atLBA: rootDirLba)

        // VIDEO_TS directory at LBA 21
        var vtsDir = [UInt8](repeating: 0, count: 2048)
        p = 0
        p += writeISODirRecord(&vtsDir, at: p, name: "\u{00}", lba: vtsDirLba, len: 2048, isDir: true)
        p += writeISODirRecord(&vtsDir, at: p, name: "\u{01}", lba: rootDirLba, len: 2048, isDir: true)
        p += writeISODirRecord(&vtsDir, at: p, name: "VTS_01_0.IFO;1", lba: ifoLba, len: UInt32(ifo.count), isDir: false)
        p += writeISODirRecord(&vtsDir, at: p, name: "VTS_01_1.VOB;1", lba: vobLba, len: UInt32(clip.count), isDir: false)
        placeBytes(vtsDir, into: &disc, atLBA: vtsDirLba)

        placeData(ifo, into: &disc, atLBA: ifoLba)
        placeData(clip, into: &disc, atLBA: vobLba)
        return Data(disc)
    }

    // MARK: - 5. UDF 2.00 DVD-VR (`DVD_RTAV/VR_MANGR.IFO` + `VR_MOVIE.VRO`)

    static func buildUDFDVDVRImage() throws -> Data {
        let clip = try makeClipVOB(from: repoSampleURL(pal: false), maxSectors: 120,
                                   recordedAt: (2006, 11, 23, 18, 5, 44), isDVDVR: true)
        let vroSecs = UInt32(clip.count / 2048)
        let vrIfo = makeVRManagerIFO(vroSectors: vroSecs, durationSeconds: 4)

        // Minimal valid ECMA-167 UDF 2.00 layout:
        //   LBA 256: AVDP (tag 2) -> MVDS at LBA 32 (4 sectors)
        //   LBA 32:  Partition Descriptor (tag 5, part 0, start = 260, len = 1000)
        //   LBA 33:  Logical Volume Descriptor (tag 6, FSD at block 0 part 0)
        //   LBA 34:  Terminating Descriptor (tag 8)
        //   Partition blocks (partStart = 260):
        //     blk 0 (LBA 260): FSD (tag 256) -> Root ICB block 1
        //     blk 1 (LBA 261): Root Dir FE (tag 261, alloc=short AD -> blk 2)
        //     blk 2 (LBA 262): Root Dir FIDs -> "DVD_RTAV" (ICB blk 3)
        //     blk 3 (LBA 263): DVD_RTAV Dir FE (tag 261 -> blk 4)
        //     blk 4 (LBA 264): DVD_RTAV FIDs -> "VR_MANGR.IFO" (ICB blk 5), "VR_MOVIE.VRO" (ICB blk 6)
        //     blk 5 (LBA 265): VR_MANGR.IFO FE -> blk 10
        //     blk 6 (LBA 266): VR_MOVIE.VRO FE -> blk 20
        //     blk 10 (LBA 270): VR_MANGR.IFO data
        //     blk 20 (LBA 280): VR_MOVIE.VRO data
        let partStart: UInt32 = 260
        let totalSecs = Int(partStart + 20 + vroSecs + 16)
        var disc = [UInt8](repeating: 0, count: totalSecs * 2048)

        // AVDP at 256
        var avdp = [UInt8](repeating: 0, count: 2048)
        writeLE32(&avdp, at: 16, 4 * 2048)
        writeLE32(&avdp, at: 20, 32)
        finalizeUDFTag(&avdp, tagID: 2, location: 256)
        placeBytes(avdp, into: &disc, atLBA: 256)

        // Partition Descriptor at 32
        var pd = [UInt8](repeating: 0, count: 2048)
        writeLE16(&pd, at: 22, 0) // partNum 0
        writeLE32(&pd, at: 188, partStart)
        writeLE32(&pd, at: 192, UInt32(totalSecs) - partStart)
        finalizeUDFTag(&pd, tagID: 5, location: 32)
        placeBytes(pd, into: &disc, atLBA: 32)

        // LVD at 33
        var lvd = [UInt8](repeating: 0, count: 2048)
        writeLE32(&lvd, at: 248, 2048) // FSD len
        writeLE32(&lvd, at: 252, 0)    // FSD block 0
        writeLE16(&lvd, at: 256, 0)    // part 0
        finalizeUDFTag(&lvd, tagID: 6, location: 33)
        placeBytes(lvd, into: &disc, atLBA: 33)

        // Terminating Descriptor at 34
        var td = [UInt8](repeating: 0, count: 2048)
        finalizeUDFTag(&td, tagID: 8, location: 34)
        placeBytes(td, into: &disc, atLBA: 34)

        // FSD at block 0
        var fsd = [UInt8](repeating: 0, count: 2048)
        writeLE32(&fsd, at: 400, 2048)
        writeLE32(&fsd, at: 404, 1) // Root ICB block 1
        writeLE16(&fsd, at: 408, 0)
        finalizeUDFTag(&fsd, tagID: 256, location: 0)
        placeBytes(fsd, into: &disc, atLBA: partStart + 0)

        // Root Dir FID block (block 2)
        var rootFids = Data()
        rootFids.append(makeUDFFID(name: "DVD_RTAV", icbBlock: 3, isDir: true))
        let rootDirFE = makeUDFFE(blockLoc: 1, fileType: 4, infoLen: UInt64(rootFids.count), extBlock: 2, extLen: UInt32(rootFids.count))
        placeBytes(rootDirFE, into: &disc, atLBA: partStart + 1)
        placeData(rootFids, into: &disc, atLBA: partStart + 2)

        // DVD_RTAV Dir FID block (block 4)
        var vrFids = Data()
        vrFids.append(makeUDFFID(name: "VR_MANGR.IFO", icbBlock: 5, isDir: false))
        vrFids.append(makeUDFFID(name: "VR_MOVIE.VRO", icbBlock: 6, isDir: false))
        let vrDirFE = makeUDFFE(blockLoc: 3, fileType: 4, infoLen: UInt64(vrFids.count), extBlock: 4, extLen: UInt32(vrFids.count))
        placeBytes(vrDirFE, into: &disc, atLBA: partStart + 3)
        placeData(vrFids, into: &disc, atLBA: partStart + 4)

        // File FEs (blocks 5 & 6)
        let ifoFE = makeUDFFE(blockLoc: 5, fileType: 5, infoLen: UInt64(vrIfo.count), extBlock: 10, extLen: UInt32(vrIfo.count))
        let vroFE = makeUDFFE(blockLoc: 6, fileType: 5, infoLen: UInt64(clip.count), extBlock: 20, extLen: UInt32(clip.count))
        placeBytes(ifoFE, into: &disc, atLBA: partStart + 5)
        placeBytes(vroFE, into: &disc, atLBA: partStart + 6)

        // File data (blocks 10 & 20)
        placeData(vrIfo, into: &disc, atLBA: partStart + 10)
        placeData(clip, into: &disc, atLBA: partStart + 20)

        return Data(disc)
    }

    private static func makeVRManagerIFO(vroSectors: UInt32, durationSeconds: Int) -> Data {
        var ifo = [UInt8](repeating: 0, count: 4 * 2048)
        writeASCII(&ifo, at: 0, "DVD_RTR_VMG0")
        writeBE32(&ifo, at: 0x0100, 0x0800) // M_AVFIT at 0x800
        writeBE32(&ifo, at: 0x0130, 0x1000) // ORG_PGCI at 0x1000

        // M_AVFIT at 0x800
        let avfit = 0x0800
        writeBE16(&ifo, at: avfit + 0, 1) // M_AVFI_Ns = 1
        writeBE16(&ifo, at: avfit + 2, 1) // M_VOB_STI_Ns = 1
        writeBE32(&ifo, at: avfit + 8, 8 + 4 + 60) // M_AVFI_SRP relative offset = 72
        // M_VOB_STI[0] at avfit + 12 (60 bytes)
        let stiOff = avfit + 12
        writeBE16(&ifo, at: stiOff, 0x4008) // MPEG-2, NTSC, 4:3, 704x480
        ifo[stiOff + 2] = 1                 // 1 audio stream
        ifo[stiOff + 4] = 0x00              // AC-3
        ifo[stiOff + 5] = 0x01              // 2ch

        // M_AVFI at avfit + 72
        let avfi = avfit + 72
        writeBE16(&ifo, at: avfi + 0, 1) // 1 M_VOBI
        writeBE32(&ifo, at: avfi + 2, 6) // M_VOBI[0] relative offset = 6

        let vobi = avfi + 6
        ifo[vobi + 0] = 0x00; ifo[vobi + 1] = 0x00 // normal VOB, no SMLI/AGAPI
        let rec5 = encodeSonyPackedDate5(year: 2006, month: 11, day: 23, hour: 18, minute: 5, second: 44)
        for i in 0..<5 { ifo[vobi + 2 + i] = rec5[i] }
        ifo[vobi + 8] = 1 // M_VOB_STIN = 1
        writeBE32(&ifo, at: vobi + 9, 90_000)                              // V_S_PTM = 1s
        writeBE32(&ifo, at: vobi + 15, UInt32(90_000 + durationSeconds * 90_000)) // V_E_PTM

        // TMAPI at vobi + 21
        let tmap = vobi + 21
        writeBE16(&ifo, at: tmap + 0, 0) // 0 TM_ENT
        writeBE16(&ifo, at: tmap + 2, 1) // 1 VOBU_ENT covering entire clip
        writeBE32(&ifo, at: tmap + 6, 0) // ADR_OFS = sector 0 in VR_MOVIE.VRO
        // VOBU_ENT[0] (3 bytes): 15 fields | vroSectors (10 bits)
        let packedVobu: UInt32 = (UInt32(30) << 10) | (vroSectors & 0x03FF)
        ifo[tmap + 10] = UInt8((packedVobu >> 16) & 0xFF)
        ifo[tmap + 11] = UInt8((packedVobu >> 8) & 0xFF)
        ifo[tmap + 12] = UInt8(packedVobu & 0xFF)

        // ORG_PGCI at 0x1000
        let pgci = 0x1000
        ifo[pgci + 1] = 1 // 1 Program
        writeBE16(&ifo, at: pgci + 2, 1) // 1 Cell
        // PGI[0] at pgci + 4 (144 bytes)
        ifo[pgci + 4 + 1] = 1 // 1 cell in program 1
        writeASCII(&ifo, at: pgci + 4 + 2, "Family Holiday VR")
        // CI_SRP[0] at pgci + 4 + 144 = pgci + 148
        let ciSrp = pgci + 148
        writeBE32(&ifo, at: ciSrp, 152) // Cell at pgci + 152
        let cellOff = pgci + 152
        ifo[cellOff + 0] = 0x00 // Movie cell
        writeBE16(&ifo, at: cellOff + 2, 1) // VOB index 1
        writeBE32(&ifo, at: cellOff + 6, 90_000)
        writeBE32(&ifo, at: cellOff + 12, UInt32(90_000 + durationSeconds * 90_000))

        return Data(ifo)
    }

    // MARK: - 6. Raw Damaged Disc (No TmpFS/UDF/ISO, Only Raw MPEG-2 + NAV packs)

    static func buildRawRecoveryOnlyImage() throws -> Data {
        let clip = try makeClipVOB(from: repoSampleURL(pal: false), maxSectors: 100,
                                   recordedAt: (2009, 2, 14, 20, 10, 5))
        let startLba: UInt32 = 128
        let totalSecs = Int(startLba) + (clip.count / 2048) + 64
        var disc = [UInt8](repeating: 0, count: totalSecs * 2048)
        placeData(clip, into: &disc, atLBA: startLba)
        return Data(disc)
    }

    // MARK: - Low-Level Byte Writers

    private static func writeTmpFSV2Entry(
        _ vmgi: inout [UInt8],
        at off: Int,
        ifoLba: UInt32,
        bupLba: UInt32,
        vobLba: UInt32,
        vobSecs: UInt32,
        ifoSecs: UInt16,
        date: (Int, Int, Int, Int, Int, Int)
    ) {
        writeBE32(&vmgi, at: off + 0x00, ifoLba)
        writeBE32(&vmgi, at: off + 0x04, bupLba)
        writeBE32(&vmgi, at: off + 0x08, vobLba)
        writeBE32(&vmgi, at: off + 0x0C, vobSecs)
        writeBE16(&vmgi, at: off + 0x16, ifoSecs)
        writeBE16(&vmgi, at: off + 0x30, 0x0000)
        let d5 = encodeSonyPackedDate5(year: date.0, month: date.1, day: date.2, hour: date.3, minute: date.4, second: date.5)
        for i in 0..<5 {
            vmgi[off + 0x32 + i] = d5[i]
            vmgi[off + 0x37 + i] = d5[i]
        }
    }

    private static func writeDVDBCDTime(_ buf: inout [UInt8], at off: Int, seconds: Int, isPAL: Bool) {
        let h = seconds / 3600
        let m = (seconds % 3600) / 60
        let s = seconds % 60
        buf[off + 0] = toBCD(h)
        buf[off + 1] = toBCD(m)
        buf[off + 2] = toBCD(s)
        buf[off + 3] = (isPAL ? 0x40 : 0xC0) | 0x00
    }

    private static func toBCD(_ v: Int) -> UInt8 {
        UInt8(((v / 10) << 4) | (v % 10))
    }

    private static func writeISODirRecord(_ buf: inout [UInt8], at off: Int, name: String, lba: UInt32, len: UInt32, isDir: Bool) -> Int {
        let nameBytes = Array(name.utf8)
        var recLen = 33 + nameBytes.count
        if recLen % 2 != 0 { recLen += 1 }
        buf[off] = UInt8(recLen)
        writeLE32(&buf, at: off + 2, lba)
        writeBE32(&buf, at: off + 6, lba)
        writeLE32(&buf, at: off + 10, len)
        writeBE32(&buf, at: off + 14, len)
        buf[off + 18] = 108; buf[off + 19] = 5; buf[off + 20] = 1 // 2008-05-01
        buf[off + 25] = isDir ? 0x02 : 0x00
        buf[off + 32] = UInt8(nameBytes.count)
        for (i, b) in nameBytes.enumerated() { buf[off + 33 + i] = b }
        return recLen
    }

    private static func finalizeUDFTag(_ buf: inout [UInt8], tagID: UInt16, location: UInt32) {
        writeLE16(&buf, at: 0, tagID)
        writeLE16(&buf, at: 2, 2) // descriptor version 2
        writeLE32(&buf, at: 12, location)
        var sum: UInt8 = 0
        for i in 0..<16 where i != 4 { sum &+= buf[i] }
        buf[4] = sum
    }

    private static func makeUDFFE(blockLoc: UInt32, fileType: UInt8, infoLen: UInt64, extBlock: UInt32, extLen: UInt32) -> [UInt8] {
        var fe = [UInt8](repeating: 0, count: 2048)
        fe[16 + 11] = fileType // 4=Dir, 5=File
        writeLE16(&fe, at: 16 + 18, 0) // allocType 0 = Short AD
        writeLE64(&fe, at: 56, infoLen)
        writeLE32(&fe, at: 168, 0) // EA len
        writeLE32(&fe, at: 172, 8) // AD len (1 short AD = 8B)
        // Short AD at 176
        writeLE32(&fe, at: 176, extLen & 0x3FFF_FFFF)
        writeLE32(&fe, at: 180, extBlock)
        finalizeUDFTag(&fe, tagID: 261, location: blockLoc)
        return fe
    }

    private static func makeUDFFID(name: String, icbBlock: UInt32, isDir: Bool) -> Data {
        let nameBytes = [UInt8(8)] + Array(name.utf8) // dstring compression ID 8
        let paddedLen = ((38 + nameBytes.count + 3) / 4) * 4
        var fid = [UInt8](repeating: 0, count: paddedLen)
        fid[18] = isDir ? 0x02 : 0x00
        fid[19] = UInt8(nameBytes.count)
        writeLE32(&fid, at: 20, 2048)
        writeLE32(&fid, at: 24, icbBlock)
        writeLE16(&fid, at: 28, 0)
        writeLE16(&fid, at: 36, 0)
        for (i, b) in nameBytes.enumerated() { fid[38 + i] = b }
        finalizeUDFTag(&fid, tagID: 257, location: 0)
        return Data(fid)
    }

    private static func placeBytes(_ bytes: [UInt8], into disc: inout [UInt8], atLBA lba: UInt32) {
        let start = Int(lba) * 2048
        for i in 0..<bytes.count { disc[start + i] = bytes[i] }
    }

    private static func placeData(_ data: Data, into disc: inout [UInt8], atLBA lba: UInt32) {
        let start = Int(lba) * 2048
        data.copyBytes(to: &disc[start], count: data.count)
    }

    private static func writeASCII(_ buf: inout [UInt8], at off: Int, _ s: String) {
        for (i, b) in s.utf8.enumerated() { buf[off + i] = b }
    }

    private static func writeBE16(_ buf: inout [UInt8], at off: Int, _ v: UInt16) {
        buf[off] = UInt8((v >> 8) & 0xFF)
        buf[off + 1] = UInt8(v & 0xFF)
    }

    private static func writeBE32(_ buf: inout [UInt8], at off: Int, _ v: UInt32) {
        buf[off]     = UInt8((v >> 24) & 0xFF)
        buf[off + 1] = UInt8((v >> 16) & 0xFF)
        buf[off + 2] = UInt8((v >> 8) & 0xFF)
        buf[off + 3] = UInt8(v & 0xFF)
    }

    private static func writeLE16(_ buf: inout [UInt8], at off: Int, _ v: UInt16) {
        buf[off] = UInt8(v & 0xFF)
        buf[off + 1] = UInt8((v >> 8) & 0xFF)
    }

    private static func writeLE32(_ buf: inout [UInt8], at off: Int, _ v: UInt32) {
        buf[off]     = UInt8(v & 0xFF)
        buf[off + 1] = UInt8((v >> 8) & 0xFF)
        buf[off + 2] = UInt8((v >> 16) & 0xFF)
        buf[off + 3] = UInt8((v >> 24) & 0xFF)
    }

    private static func writeLE64(_ buf: inout [UInt8], at off: Int, _ v: UInt64) {
        for i in 0..<8 { buf[off + i] = UInt8((v >> (i * 8)) & 0xFF) }
    }
}
