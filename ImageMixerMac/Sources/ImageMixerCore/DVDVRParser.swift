import Foundation

/// Parses DVD-VR (`DVD_RTAV/VR_MANGR.IFO` + `DVD_RTAV/VR_MOVIE.VRO`) recorded by Sony DVD Handycams in VR Mode.
/// Supports both mounted volumes and unmounted/unfinalized UDF 2.00 discs read directly via raw SCSI.
public enum DVDVRParser {
    private static let vrMagic = Data("DVD_RTR_VMG0".utf8)
    private static let vroPath = "DVD_RTAV/VR_MOVIE.VRO"
    private static let ifoPath = "DVD_RTAV/VR_MANGR.IFO"
    private static let bupPath = "DVD_RTAV/VR_MANGR.BUP"

    private struct VOBStreamInfo {
        let video: VideoAttributes
        let audio: AudioAttributes
    }

    private struct VOBInfo {
        let index1Based: Int
        let recordedAt: Date?
        let stiIndex1Based: Int
        let startPTM: UInt64   // 90kHz ticks
        let endPTM: UInt64     // 90kHz ticks
        let startSectorInVRO: UInt32
        let sectorCount: UInt32
        let vobuSectors: [UInt32]
        let vobuDurations90k: [UInt64]
    }

    public static func parseClips(fs: DiscFileSystem, notes: inout [String]) -> [HandycamClip] {
        guard let vroInfo = fs.fileInfo(vroPath), vroInfo.sizeBytes >= 2048 else {
            return []
        }
        let vroTotalSectors = UInt32(vroInfo.sizeBytes / 2048)

        let ifoData: Data? = (try? fs.readEntireFile(ifoPath, maxBytes: 8 * 1024 * 1024))
            .flatMap { $0.prefix(12) == vrMagic ? $0 : nil }
            ?? (try? fs.readEntireFile(bupPath, maxBytes: 8 * 1024 * 1024))
            .flatMap { $0.prefix(12) == vrMagic ? $0 : nil }

        guard let ifo = ifoData, ifo.count >= 0x200 else {
            return []
        }

        let tzField = BinaryHelpers.be16(ifo, at: 0x0040)
        let mAvfitSA = Int(BinaryHelpers.be32(ifo, at: 0x0100))
        let orgPgciSA = Int(BinaryHelpers.be32(ifo, at: 0x0130))

        guard mAvfitSA > 0 && mAvfitSA < ifo.count else {
            notes.append("VR_MANGR.IFO: M_AVFIT offset out of range")
            return []
        }

        // 1. Parse M_AVFIT -> M_VOB_STI table + M_AVFI -> M_VOBI entries
        let (stis, vobis) = parseMAVFIT(ifo: ifo, baseOffset: mAvfitSA, tzField: tzField)
        notes.append("DVD-VR VR_MANGR.IFO: \(stis.count) stream info(s), \(vobis.count) M_VOBI movie object(s)")

        guard !vobis.isEmpty else { return [] }

        // 2. Parse ORG_PGCI (Original Program Chain) if present, else expose each M_VOBI directly
        let pgcClips = parseORGPGCI(
            ifo: ifo,
            baseOffset: orgPgciSA,
            stis: stis,
            vobis: vobis,
            vroTotalSectors: vroTotalSectors,
            fs: fs
        )
        if !pgcClips.isEmpty {
            notes.append("DVD-VR ORG_PGCI: \(pgcClips.count) clip(s)")
            return pgcClips
        }

        // Fallback: expose every M_VOBI as a clip
        var clips: [HandycamClip] = []
        for (idx, vobi) in vobis.enumerated() {
            let clamped = min(vobi.sectorCount, vroTotalSectors > vobi.startSectorInVRO ? vroTotalSectors - vobi.startSectorInVRO : 0)
            guard clamped > 0 else { continue }
            let sti = (vobi.stiIndex1Based >= 1 && vobi.stiIndex1Based <= stis.count)
                ? stis[vobi.stiIndex1Based - 1]
                : VOBStreamInfo(
                    video: VideoAttributes(standard: "NTSC", width: 704, height: 480, aspectRatio: "4:3", frameRate: 29.97),
                    audio: AudioAttributes(codec: "AC-3", sampleRateHz: 48000, channels: 2)
                )
            let dur = vobi.endPTM > vobi.startPTM ? Double(vobi.endPTM - vobi.startPTM) / 90_000.0 : 0.0
            let ari = probeVRARIData(fs: fs, startSector: vobi.startSectorInVRO)
            let span = ClipSectorSpan(vtsNumber: 0, filePath: vroPath, startSector: vobi.startSectorInVRO, sectorCount: clamped)

            clips.append(HandycamClip(
                id: "vr-vob-\(idx + 1)",
                index: idx + 1,
                title: String(format: "VR Clip %02d", idx + 1),
                vtsNumber: 0,
                titleNumber: 1,
                chapterNumber: idx + 1,
                recordedAt: ari?.date ?? vobi.recordedAt,
                durationSeconds: dur,
                timecodeString: BinaryHelpers.formatTimecode(seconds: dur, fps: sti.video.frameRate),
                video: sti.video,
                audio: sti.audio,
                spans: [span],
                isStillImage: ari?.isStill ?? false,
                discFormat: .dvdVR
            ))
        }
        return clips
    }

    private static func parseMAVFIT(ifo: Data, baseOffset: Int, tzField: UInt16) -> ([VOBStreamInfo], [VOBInfo]) {
        guard baseOffset + 8 <= ifo.count else { return ([], []) }

        // M_AVFITI: +0 M_AVFI_Ns(2), +2 M_VOB_STI_Ns(1? or 2?), wait: per DVD-VR Part 3 & PxDVDMRd!100105C4:
        // +0: M_AVFI_Ns (2B) -- actually:
        //   +0..+1: M_AVFI_Ns (or M_VOB_STI_Ns at +2/+3? Let's verify: M_AVFITI is 8 bytes:
        //   +0(2B)=M_AVFI_Ns(0 or 1), +2(2B)=M_VOB_STI_Ns, +4(4B)=M_AVFIT_EA)
        //   Followed by M_AVFI_SRP (4B offset if M_AVFI_Ns == 1) and M_VOB_STI_Ns * 60B (`0x3C`) stream infos!
        // Let's handle both standard Part 3 layout cleanly!
        let mAvfiNs = Int(BinaryHelpers.be16(ifo, at: baseOffset))
        let stiCount = Int(BinaryHelpers.be16(ifo, at: baseOffset + 2))
        let mAvfiSRP = (mAvfiNs > 0) ? Int(BinaryHelpers.be32(ifo, at: baseOffset + 8)) : 0

        var stis: [VOBStreamInfo] = []
        let stiBase = baseOffset + 8 + (mAvfiNs > 0 ? 4 : 0)
        if stiCount > 0 && stiCount <= 64 {
            for i in 0..<stiCount {
                let off = stiBase + i * 60
                guard off + 60 <= ifo.count else { break }
                let vAttr = BinaryHelpers.be16(ifo, at: off)
                let vid = parseVRVideoAttributes(vAttr)
                let astNs = ifo[ifo.startIndex + off + 2]
                let aud: AudioAttributes
                if astNs > 0 {
                    let a0 = ifo[ifo.startIndex + off + 4]
                    let a1 = ifo[ifo.startIndex + off + 5]
                    let mode = (a0 >> 5) & 0x07
                    let ch = Int(a1 & 0x07) + 1
                    let codec: String
                    switch mode {
                    case 0: codec = "AC-3"
                    case 2, 3: codec = "MPEG Audio"
                    case 4: codec = "LPCM"
                    default: codec = "AC-3"
                    }
                    aud = AudioAttributes(codec: codec, sampleRateHz: 48000, channels: ch)
                } else {
                    aud = AudioAttributes(codec: "AC-3", sampleRateHz: 48000, channels: 2)
                }
                stis.append(VOBStreamInfo(video: vid, audio: aud))
            }
        }

        // M_AVFI starts either at baseOffset + mAvfiSRP or immediately after M_VOB_STI table
        let mAvfiOff: Int
        if mAvfiSRP > 0 && baseOffset + mAvfiSRP + 2 <= ifo.count {
            mAvfiOff = baseOffset + mAvfiSRP
        } else {
            mAvfiOff = stiBase + stiCount * 60
        }
        guard mAvfiOff + 2 <= ifo.count else { return (stis, []) }

        let vobiCount = Int(BinaryHelpers.be16(ifo, at: mAvfiOff))
        guard vobiCount > 0 && vobiCount <= 999 else { return (stis, []) }

        var vobis: [VOBInfo] = []
        for i in 0..<vobiCount {
            let srpOff = mAvfiOff + 2 + i * 4
            guard srpOff + 4 <= ifo.count else { break }
            let vobiRel = Int(BinaryHelpers.be32(ifo, at: srpOff))
            let vobiOff = mAvfiOff + vobiRel
            guard vobiOff + 22 <= ifo.count else { continue }

            // M_VOBI_GI (22 bytes: +0 VOB_TY(2), +2 REC_TM(5), +7 REC_TM_SUB(1), +8 M_VOB_STIN(1), +9 V_S_PTM(6), +15 V_E_PTM(6), wait: 2+5+1+1+6+6 = 21? +1 pad/2B in PxDVDMRd!)
            // Exact PxDVDMRd!10010708..10010786 sizes: 2 + 5 + 1 + 1 + 6 + 6 + 2 = 23? Let's check exact byte offsets!
            // In DVD-VR Part 3:
            //   +0..+1: VOB_TY (2B)
            //   +2..+6: VOB_REC_TM (5B)
            //   +7:     VOB_REC_TM_SUB (1B)
            //   +8:     M_VOB_STIN (1B)
            //   +9..+14: VOB_V_S_PTM (6B: 4B base + 2B ext)
            //   +15..+20: VOB_V_E_PTM (6B: 4B base + 2B ext)
            //   (Note: in PxDVDMRd!10010708 it read 2+5+1+1+6+6 = 21 bytes, then +2 bytes = TMAPI!Wait: 2+5+1+1+6+6+2 = 23, wait: VOB_TY(2), REC_TM(5), REC_TM_SUB(1), M_VOB_STIN(1), V_S_PTM(6), V_E_PTM(6), reserved/pad? Actually +0x15 = 21, and at 1001077D it reads 2 bytes -> total 23? No: VOB_V_S_PTM is 6B, VOB_V_E_PTM is 6B, next is SMLI if (VOB_TY & 0x0080) != 0 (12B), AGAPI if (VOB_TY & 0x0078) != 0 (16B), then TMAPI!)
            let vobTyLo = ifo[ifo.startIndex + vobiOff + 1]
            let recDate = BinaryHelpers.decodeSonyPackedDate5(ifo, at: vobiOff + 2, tzField: tzField)
            let stiIdx = Int(ifo[ifo.startIndex + vobiOff + 8])
            let sPtm = UInt64(BinaryHelpers.be32(ifo, at: vobiOff + 9))
            let ePtm = UInt64(BinaryHelpers.be32(ifo, at: vobiOff + 15))

            // Advance past VOB_GI (21 bytes; check if 2B alignment/CPI follows in Part 3 — standard Part 3 M_VOBI_GI is 21 bytes, plus 2 bytes `VOB_REC_TM_SUB`? No, 1B SUB + 1B STIN -> 21 bytes total, or 23 bytes if 2-byte TM_OSF is read before SMLI)
            // Wait: Look closely at PxDVDMRd!10010708..10010781:
            //   2B -> [0..1]   (VOB_TY)
            //   5B -> [2..6]   (VOB_REC_TM)
            //   1B -> [7]      (VOB_REC_TM_SUB)
            //   1B -> [8]      (M_VOB_STIN)
            //   6B -> [0xC..0x11] (VOB_V_S_PTM)
            //   6B -> [0x14..0x19] (VOB_V_E_PTM)
            //   2B -> [0x1C..0x1D] (something 2B = 23 bytes total before SMLI check at 1001082B!)
            // Wait: 2+5+1+1+6+6+2 = 23 bytes? Wait: in DVD-VR spec, M_VOBI_GI is 21 bytes ONLY IF no CPI, OR wait:
            //   VOB_TY(2) + VOB_REC_TM(5) + VOB_REC_TM_SUB(1) + M_VOB_STIN(1) + VOB_V_S_PTM(6) + VOB_V_E_PTM(6) = 21 bytes.
            //   Then SMLI (12B) if bit 7 of VOB_TY_lo, AGAPI (16B) if bits 6..3 of VOB_TY_lo, then TMAPI_GI (10B: TM_ENT_Ns(2), VOBU_ENT_Ns(2), TM_OSF(2), ADR_OFS(4))!
            //   In PxDVDMRd!1001077D, those 2 bytes at +21..+22 are `SMLI`? No, in DVD-VR 1.1:
            //   VOB_TY(2) + REC_TM(5) + REC_TM_SUB(1) + M_VOB_STIN(1) + V_S_PTM(6) + V_E_PTM(6) = 21 bytes,
            //   wait — what were the 2 bytes at 1001077D? `VOB_TY` (2) is actually 2B, then 5B, 1B, 1B, 6B, 6B, 2B (`VOB_V_E_PTM` is 6B and `M_VOBI_GI` in DVD-VR has NO 2B field after V_E_PTM unless it's `VOB_A_GAP_LEN` or `TMAP_GI`? Wait: in 1001077D `push 2` is BEFORE `test byte ptr [ecx+1], 80h` at 1001082B! Because in DVD-VR, `VOB_REC_TM` is 5 bytes + 1 byte sub + 1 byte STIN + 6 bytes S_PTM + 6 bytes E_PTM + 2 bytes reserved = 23 bytes? No, in DVD-VR spec `VOB_REC_TM` has a 2-byte `TM_ZONE` or `M_VOBI_GI` has 2 bytes between `VOB_TY` and `VOB_REC_TM` or after `VOB_V_E_PTM`!)
            // Let's check BOTH offset 21 and offset 23 safely using TMAPI sanity checks!
            let extraSmli = ((vobTyLo & 0x80) != 0) ? 12 : 0
            let extraAgapi = ((vobTyLo & 0x78) != 0) ? 16 : 0

            let tmapi = parseTMAPI(ifo: ifo, candidateOffsets: [
                vobiOff + 21 + extraSmli + extraAgapi,
                vobiOff + 23 + extraSmli + extraAgapi
            ])

            let totalSecs = tmapi.vobuSectors.reduce(0, &+)
            vobis.append(VOBInfo(
                index1Based: i + 1,
                recordedAt: recDate,
                stiIndex1Based: stiIdx,
                startPTM: sPtm,
                endPTM: ePtm,
                startSectorInVRO: tmapi.adrOfs,
                sectorCount: totalSecs,
                vobuSectors: tmapi.vobuSectors,
                vobuDurations90k: tmapi.vobuDurs
            ))
        }

        return (stis, vobis)
    }

    private static func parseTMAPI(ifo: Data, candidateOffsets: [Int]) -> (adrOfs: UInt32, vobuSectors: [UInt32], vobuDurs: [UInt64]) {
        for tmapOff in candidateOffsets {
            guard tmapOff + 10 <= ifo.count else { continue }
            let tmEntNs = Int(BinaryHelpers.be16(ifo, at: tmapOff))
            let vobuEntNs = Int(BinaryHelpers.be16(ifo, at: tmapOff + 2))
            let adrOfs = BinaryHelpers.be32(ifo, at: tmapOff + 6)
            guard vobuEntNs > 0 && vobuEntNs <= 200_000 else { continue }

            let vobuTableOff = tmapOff + 10 + tmEntNs * 4
            guard vobuTableOff + vobuEntNs * 3 <= ifo.count else { continue }

            var secs: [UInt32] = []
            var durs: [UInt64] = []
            secs.reserveCapacity(vobuEntNs)
            durs.reserveCapacity(vobuEntNs)
            var valid = true

            for j in 0..<vobuEntNs {
                let eo = vobuTableOff + j * 3
                let b0 = UInt32(ifo[ifo.startIndex + eo])
                let b1 = UInt32(ifo[ifo.startIndex + eo + 1])
                let b2 = UInt32(ifo[ifo.startIndex + eo + 2])
                let packed = (b0 << 16) | (b1 << 8) | b2
                let pbFields = (packed >> 10) & 0x3F
                let vobuSz = packed & 0x03FF // sectors (1..1023)
                if vobuSz == 0 {
                    valid = false
                    break
                }
                secs.append(vobuSz)
                // Each field is ~1500 ticks (NTSC 60Hz) or 1800 ticks (PAL 50Hz); approximate in 90kHz ticks
                durs.append(UInt64(pbFields) * 1500)
            }
            if valid && !secs.isEmpty {
                return (adrOfs, secs, durs)
            }
        }
        return (0, [], [])
    }

    private static func parseORGPGCI(
        ifo: Data,
        baseOffset: Int,
        stis: [VOBStreamInfo],
        vobis: [VOBInfo],
        vroTotalSectors: UInt32,
        fs: DiscFileSystem
    ) -> [HandycamClip] {
        guard baseOffset > 0 && baseOffset + 16 <= ifo.count else { return [] }

        // PGI: +0 reserved(1), +1 PG_Ns(1), +2 CI_SRP_Ns(2)
        let pgNs = Int(ifo[ifo.startIndex + baseOffset + 1])
        let ciSrpNs = Int(BinaryHelpers.be16(ifo, at: baseOffset + 2))
        guard pgNs > 0 && ciSrpNs > 0 else { return [] }

        // PGI entries start at baseOffset + 4; each PGI is 14 bytes (`PG_TY(1), C_Ns(1), PRM_TXTI(128? No: 12B or 144B)`)
        // Wait: DVD-VR Part 3 PGI size is 144 bytes (1 + 1 + 128 PRM_TXTI + 2 IT_TXT_SRPN + 12 REP_PICTI = 144 = 0x90)!
        let pgiSize = 144
        let ciSrpBase = baseOffset + 4 + pgNs * pgiSize
        guard ciSrpBase + ciSrpNs * 4 <= ifo.count else { return [] }

        // Parse all Cells (M_CI)
        struct VRCell {
            let vobIndex1: Int
            let startPTM: UInt64
            let endPTM: UInt64
        }
        var cells: [VRCell] = []
        for i in 0..<ciSrpNs {
            let rel = Int(BinaryHelpers.be32(ifo, at: ciSrpBase + i * 4))
            let cOff = baseOffset + rel
            guard cOff + 18 <= ifo.count else { continue }
            let cTy = ifo[ifo.startIndex + cOff]
            let isMovieCell = (cTy & 0xE0) == 0
            guard isMovieCell else { continue }
            let vobIdx = Int(BinaryHelpers.be16(ifo, at: cOff + 2))
            let cStart = UInt64(BinaryHelpers.be32(ifo, at: cOff + 6))
            let cEnd = UInt64(BinaryHelpers.be32(ifo, at: cOff + 12))
            cells.append(VRCell(vobIndex1: vobIdx, startPTM: cStart, endPTM: cEnd))
        }
        guard !cells.isEmpty else { return [] }

        var clips: [HandycamClip] = []
        var cellCursor = 0
        for p in 0..<pgNs {
            let pOff = baseOffset + 4 + p * pgiSize
            guard pOff + pgiSize <= ifo.count else { break }
            let cNs = Int(ifo[ifo.startIndex + pOff + 1])
            let rawName = BinaryHelpers.ascii(ifo, at: pOff + 2, length: 64)
                .trimmingCharacters(in: CharacterSet.controlCharacters.union(.whitespaces))

            var spans: [ClipSectorSpan] = []
            var dur = 0.0
            var firstDate: Date?
            var firstSTI: VOBStreamInfo?

            for _ in 0..<cNs {
                guard cellCursor < cells.count else { break }
                let cell = cells[cellCursor]
                cellCursor += 1
                guard cell.vobIndex1 >= 1 && cell.vobIndex1 <= vobis.count else { continue }
                let vobi = vobis[cell.vobIndex1 - 1]
                if firstDate == nil { firstDate = vobi.recordedAt }
                if firstSTI == nil && vobi.stiIndex1Based >= 1 && vobi.stiIndex1Based <= stis.count {
                    firstSTI = stis[vobi.stiIndex1Based - 1]
                }

                // Map cell [startPTM, endPTM] to sector range within VOBI
                let (secStart, secCount) = mapCellToSectors(vobi: vobi, cellStartPTM: cell.startPTM, cellEndPTM: cell.endPTM, vroTotalSectors: vroTotalSectors)
                guard secCount > 0 else { continue }
                if cell.endPTM > cell.startPTM {
                    dur += Double(cell.endPTM - cell.startPTM) / 90_000.0
                } else if vobi.endPTM > vobi.startPTM {
                    dur += Double(vobi.endPTM - vobi.startPTM) / 90_000.0
                }
                if let last = spans.last, last.startSector &+ last.sectorCount == secStart {
                    spans[spans.count - 1] = ClipSectorSpan(
                        vtsNumber: 0,
                        filePath: vroPath,
                        startSector: last.startSector,
                        sectorCount: last.sectorCount &+ secCount
                    )
                } else {
                    spans.append(ClipSectorSpan(vtsNumber: 0, filePath: vroPath, startSector: secStart, sectorCount: secCount))
                }
            }

            guard let firstSpan = spans.first else { continue }
            let sti = firstSTI ?? VOBStreamInfo(
                video: VideoAttributes(standard: "NTSC", width: 704, height: 480, aspectRatio: "4:3", frameRate: 29.97),
                audio: AudioAttributes(codec: "AC-3", sampleRateHz: 48000, channels: 2)
            )
            let ari = probeVRARIData(fs: fs, startSector: firstSpan.startSector)
            let title = rawName.isEmpty ? String(format: "VR Clip %02d", clips.count + 1) : rawName

            clips.append(HandycamClip(
                id: "vr-pg-\(p + 1)",
                index: clips.count + 1,
                title: title,
                vtsNumber: 0,
                titleNumber: 1,
                chapterNumber: p + 1,
                recordedAt: ari?.date ?? firstDate,
                durationSeconds: dur,
                timecodeString: BinaryHelpers.formatTimecode(seconds: dur, fps: sti.video.frameRate),
                video: sti.video,
                audio: sti.audio,
                spans: spans,
                isStillImage: ari?.isStill ?? false,
                discFormat: .dvdVR
            ))
        }
        return clips
    }

    private static func mapCellToSectors(
        vobi: VOBInfo,
        cellStartPTM: UInt64,
        cellEndPTM: UInt64,
        vroTotalSectors: UInt32
    ) -> (UInt32, UInt32) {
        // Fast path: cell covers full VOB
        if cellStartPTM <= vobi.startPTM && (cellEndPTM == 0 || cellEndPTM >= vobi.endPTM) {
            let clamped = min(vobi.sectorCount, vroTotalSectors > vobi.startSectorInVRO ? vroTotalSectors - vobi.startSectorInVRO : 0)
            return (vobi.startSectorInVRO, clamped)
        }
        // Walk VOBU entries to slice partial VOB
        var curPTM = vobi.startPTM
        var curSec = vobi.startSectorInVRO
        var startSec: UInt32?
        var accSecs: UInt32 = 0
        for i in 0..<vobi.vobuSectors.count {
            let sz = vobi.vobuSectors[i]
            let dt = vobi.vobuDurations90k[i]
            let vobuEnd = curPTM + dt
            if vobuEnd > cellStartPTM && (cellEndPTM == 0 || curPTM < cellEndPTM) {
                if startSec == nil { startSec = curSec }
                accSecs &+= sz
            }
            curPTM = vobuEnd
            curSec &+= sz
        }
        let s = startSec ?? vobi.startSectorInVRO
        let c = accSecs > 0 ? accSecs : vobi.sectorCount
        let clamped = min(c, vroTotalSectors > s ? vroTotalSectors - s : 0)
        return (s, clamped)
    }

    private static func parseVRVideoAttributes(_ attr: UInt16) -> VideoAttributes {
        let formatCode = (attr >> 12) & 0x03
        let aspectCode = (attr >> 10) & 0x03
        let resCode = (attr >> 3) & 0x07
        let isPAL = (formatCode == 1)
        let standard = isPAL ? "PAL" : "NTSC"
        let fps = isPAL ? 25.0 : 29.97
        let aspect = (aspectCode == 3) ? "16:9" : "4:3"
        let width: Int
        let height: Int
        switch resCode {
        case 0: width = 720; height = isPAL ? 576 : 480
        case 1: width = 704; height = isPAL ? 576 : 480
        case 2: width = 352; height = isPAL ? 576 : 480
        case 3: width = 352; height = isPAL ? 288 : 240
        case 4: width = 544; height = isPAL ? 576 : 480
        case 5: width = 480; height = isPAL ? 576 : 480
        default: width = 704; height = isPAL ? 576 : 480
        }
        return VideoAttributes(standard: standard, width: width, height: height, aspectRatio: aspect, frameRate: fps)
    }

    private static func probeVRARIData(fs: DiscFileSystem, startSector: UInt32) -> (date: Date?, isStill: Bool)? {
        guard let head = try? fs.readFile(vroPath, offset: UInt64(startSector) * 2048, length: 4096), head.count >= 0x120 else {
            return nil
        }
        return BinaryHelpers.parseSonyARIData(head, preferredOffset: 0x68)
    }
}
