import Foundation

/// Parses DVD-Video `VTS_XX_0.IFO` (and `VTS_XX_0.BUP` fallback) for both Unfinalized (`TmpFS`)
/// and Finalized (`VIDEO_TS`) discs, matching `PxDVDMRd.dll` clip enumeration and metadata extraction.
public enum DVDVideoParser {
    private static let vtsMagic = Data("DVDVIDEO-VTS".utf8)

    public static func parseClips(
        fs: DiscFileSystem,
        format: DiscFormat,
        notes: inout [String]
    ) -> [HandycamClip] {
        // Discover all available VTS numbers (1..99)
        var vtsNumbers: [Int] = []
        for n in 1...99 {
            let s = String(format: "%02d", n)
            if fs.fileExists("VIDEO_TS/VTS_\(s)_0.IFO") || fs.fileExists("VIDEO_TS/VTS_\(s)_0.BUP") {
                vtsNumbers.append(n)
            }
        }
        if vtsNumbers.isEmpty {
            // Fallback: check if VOBs exist even without IFOs
            for n in 1...99 {
                let s = String(format: "%02d", n)
                if fs.fileExists("VIDEO_TS/VTS_\(s)_1.VOB") {
                    vtsNumbers.append(n)
                }
            }
        }

        var clips: [HandycamClip] = []
        var clipCounter = 1

        for vtsNum in vtsNumbers {
            let vtsStr = String(format: "%02d", vtsNum)
            let ifoPath = "VIDEO_TS/VTS_\(vtsStr)_0.IFO"
            let bupPath = "VIDEO_TS/VTS_\(vtsStr)_0.BUP"
            let vob1Path = "VIDEO_TS/VTS_\(vtsStr)_1.VOB"

            let vobReader = VTSVOBSpanReader(fs: fs, vtsNumber: vtsNum)
            guard vobReader.totalSectors > 0 else {
                notes.append("VTS_\(vtsStr): no VOB data found, skipping")
                continue
            }

            let vtsFallbackDate = fs.fileInfo(vob1Path)?.modifiedAt ?? fs.fileInfo(ifoPath)?.modifiedAt

            let ifoData: Data? = (try? fs.readEntireFile(ifoPath, maxBytes: 4 * 1024 * 1024))
                .flatMap { $0.prefix(12) == vtsMagic ? $0 : nil }
                ?? (try? fs.readEntireFile(bupPath, maxBytes: 4 * 1024 * 1024))
                .flatMap { $0.prefix(12) == vtsMagic ? $0 : nil }

            if let ifo = ifoData {
                let parsed = parseSingleVTS(
                    vtsNumber: vtsNum,
                    ifo: ifo,
                    vobReader: vobReader,
                    fallbackDate: vtsFallbackDate,
                    format: format,
                    startingIndex: clipCounter,
                    notes: &notes
                )
                clips.append(contentsOf: parsed)
                clipCounter += parsed.count
            } else {
                // No valid IFO; expose whole VTS VOB as a single clip
                let ari = probeARIData(vobReader: vobReader, startSector: 0)
                let vid = VideoAttributes(standard: "NTSC", width: 720, height: 480, aspectRatio: "4:3", frameRate: 29.97)
                let aud = AudioAttributes(codec: "AC-3", sampleRateHz: 48000, channels: 2)
                let span = ClipSectorSpan(vtsNumber: vtsNum, startSector: 0, sectorCount: vobReader.totalSectors)
                clips.append(HandycamClip(
                    id: "vts-\(vtsNum)-raw",
                    index: clipCounter,
                    title: String(format: "Clip %02d (VTS %02d)", clipCounter, vtsNum),
                    vtsNumber: vtsNum,
                    titleNumber: 1,
                    chapterNumber: 1,
                    recordedAt: ari?.date ?? vtsFallbackDate,
                    durationSeconds: 0,
                    timecodeString: "00:00:00:00",
                    video: vid,
                    audio: aud,
                    spans: [span],
                    isStillImage: ari?.isStill ?? false,
                    discFormat: format
                ))
                clipCounter += 1
            }
        }

        return clips
    }

    // MARK: - Single VTS IFO Parser

    private struct PGCCell {
        let firstSector: UInt32
        let lastSector: UInt32
        let durationSeconds: Double
        let fps: Double
    }

    private struct ParsedPGC {
        let pgcNumber: Int
        let programMap: [Int] // 1-based starting cell index for each program (index 0 = program 1)
        let cells: [PGCCell]  // 0-based array (index 0 = cell 1)
        let totalDurationSeconds: Double
        let fps: Double
    }

    private static func parseSingleVTS(
        vtsNumber: Int,
        ifo: Data,
        vobReader: VTSVOBSpanReader,
        fallbackDate: Date?,
        format: DiscFormat,
        startingIndex: Int,
        notes: inout [String]
    ) -> [HandycamClip] {
        guard ifo.count >= 0x400 else { return [] }

        let videoAttr = parseVideoAttributes(BinaryHelpers.be16(ifo, at: 0x0200))
        let audioAttr = parseAudioAttributes(ifo)

        // Parse VTS_PGCIT (Program Chain Information Table)
        let pgcitSector = Int(BinaryHelpers.be32(ifo, at: 0x00CC))
        let pgcs = parsePGCIT(ifo: ifo, tableByteOffset: pgcitSector * 2048)

        // Parse VTS_PTT_SRPT (Part-of-Title / Chapter Search Pointer Table) — matches PxDVDMRd!10007120
        let pttSector = Int(BinaryHelpers.be32(ifo, at: 0x00C8))
        let pttEntries = parsePTTSRPT(ifo: ifo, tableByteOffset: pttSector * 2048)

        var clips: [HandycamClip] = []
        var nextIdx = startingIndex

        if !pttEntries.isEmpty && !pgcs.isEmpty {
            for entry in pttEntries {
                guard entry.pgcn >= 1 && entry.pgcn <= pgcs.count else { continue }
                let pgc = pgcs[entry.pgcn - 1]
                guard entry.pgn >= 1 && entry.pgn <= pgc.programMap.count else { continue }

                let startCell1 = pgc.programMap[entry.pgn - 1]
                let endCell1: Int
                if entry.pgn < pgc.programMap.count {
                    endCell1 = pgc.programMap[entry.pgn] - 1
                } else {
                    endCell1 = pgc.cells.count
                }
                guard startCell1 >= 1 && endCell1 >= startCell1 && endCell1 <= pgc.cells.count else { continue }

                var spans: [ClipSectorSpan] = []
                var totalDur = 0.0
                var clipFps = videoAttr.frameRate

                for cIdx in (startCell1 - 1)..<endCell1 {
                    let cell = pgc.cells[cIdx]
                    guard cell.lastSector >= cell.firstSector else { continue }
                    let secCount = cell.lastSector - cell.firstSector + 1
                    let clampedCount = min(secCount, vobReader.totalSectors > cell.firstSector ? vobReader.totalSectors - cell.firstSector : 0)
                    guard clampedCount > 0 else { continue }
                    totalDur += cell.durationSeconds
                    clipFps = cell.fps

                    // Merge contiguous cell spans into a single span for faster streaming
                    if let last = spans.last, last.startSector &+ last.sectorCount == cell.firstSector {
                        spans[spans.count - 1] = ClipSectorSpan(
                            vtsNumber: vtsNumber,
                            startSector: last.startSector,
                            sectorCount: last.sectorCount &+ clampedCount
                        )
                    } else {
                        spans.append(ClipSectorSpan(
                            vtsNumber: vtsNumber,
                            startSector: cell.firstSector,
                            sectorCount: clampedCount
                        ))
                    }
                }

                guard let firstSpan = spans.first, !spans.isEmpty else { continue }
                let ari = probeARIData(vobReader: vobReader, startSector: firstSpan.startSector)

                let clip = HandycamClip(
                    id: "vts\(vtsNumber)-t\(entry.titleNum)-ch\(entry.pttNum)-idx\(nextIdx)",
                    index: nextIdx,
                    title: String(format: "Clip %02d", nextIdx),
                    vtsNumber: vtsNumber,
                    titleNumber: entry.titleNum,
                    chapterNumber: entry.pttNum,
                    recordedAt: ari?.date ?? fallbackDate,
                    durationSeconds: totalDur,
                    timecodeString: BinaryHelpers.formatTimecode(seconds: totalDur, fps: clipFps),
                    video: videoAttr,
                    audio: audioAttr,
                    spans: spans,
                    isStillImage: ari?.isStill ?? false,
                    discFormat: format
                )
                clips.append(clip)
                nextIdx += 1
            }
        }

        // Fallback if PTT table was empty or yielded no clips: enumerate Programs directly from PGCs
        if clips.isEmpty && !pgcs.isEmpty {
            for pgc in pgcs {
                for progIdx in 0..<pgc.programMap.count {
                    let startCell1 = pgc.programMap[progIdx]
                    let endCell1 = (progIdx + 1 < pgc.programMap.count) ? (pgc.programMap[progIdx + 1] - 1) : pgc.cells.count
                    guard startCell1 >= 1 && endCell1 >= startCell1 && endCell1 <= pgc.cells.count else { continue }
                    var spans: [ClipSectorSpan] = []
                    var totalDur = 0.0
                    var clipFps = videoAttr.frameRate
                    for cIdx in (startCell1 - 1)..<endCell1 {
                        let cell = pgc.cells[cIdx]
                        guard cell.lastSector >= cell.firstSector else { continue }
                        let secCount = cell.lastSector - cell.firstSector + 1
                        let clamped = min(secCount, vobReader.totalSectors > cell.firstSector ? vobReader.totalSectors - cell.firstSector : 0)
                        guard clamped > 0 else { continue }
                        totalDur += cell.durationSeconds
                        clipFps = cell.fps
                        if let last = spans.last, last.startSector &+ last.sectorCount == cell.firstSector {
                            spans[spans.count - 1] = ClipSectorSpan(
                                vtsNumber: vtsNumber,
                                startSector: last.startSector,
                                sectorCount: last.sectorCount &+ clamped
                            )
                        } else {
                            spans.append(ClipSectorSpan(vtsNumber: vtsNumber, startSector: cell.firstSector, sectorCount: clamped))
                        }
                    }
                    guard let firstSpan = spans.first else { continue }
                    let ari = probeARIData(vobReader: vobReader, startSector: firstSpan.startSector)
                    clips.append(HandycamClip(
                        id: "vts\(vtsNumber)-pgc\(pgc.pgcNumber)-p\(progIdx + 1)",
                        index: nextIdx,
                        title: String(format: "Clip %02d", nextIdx),
                        vtsNumber: vtsNumber,
                        titleNumber: pgc.pgcNumber,
                        chapterNumber: progIdx + 1,
                        recordedAt: ari?.date ?? fallbackDate,
                        durationSeconds: totalDur,
                        timecodeString: BinaryHelpers.formatTimecode(seconds: totalDur, fps: clipFps),
                        video: videoAttr,
                        audio: audioAttr,
                        spans: spans,
                        isStillImage: ari?.isStill ?? false,
                        discFormat: format
                    ))
                    nextIdx += 1
                }
            }
        }

        // Final fallback: expose entire VTS VOB
        if clips.isEmpty {
            let ari = probeARIData(vobReader: vobReader, startSector: 0)
            let span = ClipSectorSpan(vtsNumber: vtsNumber, startSector: 0, sectorCount: vobReader.totalSectors)
            clips.append(HandycamClip(
                id: "vts\(vtsNumber)-full",
                index: nextIdx,
                title: String(format: "Clip %02d", nextIdx),
                vtsNumber: vtsNumber,
                titleNumber: 1,
                chapterNumber: 1,
                recordedAt: ari?.date ?? fallbackDate,
                durationSeconds: 0,
                timecodeString: "00:00:00:00",
                video: videoAttr,
                audio: audioAttr,
                spans: [span],
                isStillImage: ari?.isStill ?? false,
                discFormat: format
            ))
        }

        notes.append(String(format: "VTS_%02d: %d clip(s), %@ %@ (%@)", vtsNumber, clips.count, videoAttr.standard, videoAttr.resolutionText, audioAttr.summary))
        return clips
    }

    private struct PTTEntry {
        let titleNum: Int
        let pttNum: Int
        let pgcn: Int
        let pgn: Int
    }

    private static func parsePTTSRPT(ifo: Data, tableByteOffset: Int) -> [PTTEntry] {
        guard tableByteOffset > 0 && tableByteOffset + 8 <= ifo.count else { return [] }
        let nrTitles = Int(BinaryHelpers.be16(ifo, at: tableByteOffset))
        let lastByte = Int(BinaryHelpers.be32(ifo, at: tableByteOffset + 4))
        guard nrTitles > 0 && nrTitles <= 99 && lastByte >= 8 else { return [] }
        let tableEnd = min(ifo.count, tableByteOffset + lastByte + 1)

        var titleOffsets: [Int] = []
        for t in 0..<nrTitles {
            let ptrOff = tableByteOffset + 8 + t * 4
            guard ptrOff + 4 <= tableEnd else { break }
            titleOffsets.append(Int(BinaryHelpers.be32(ifo, at: ptrOff)))
        }

        var entries: [PTTEntry] = []
        for t in 0..<titleOffsets.count {
            let start = tableByteOffset + titleOffsets[t]
            let end: Int
            if t + 1 < titleOffsets.count {
                end = min(tableEnd, tableByteOffset + titleOffsets[t + 1])
            } else {
                end = tableEnd
            }
            guard start >= tableByteOffset + 8 && end >= start + 4 else { continue }
            let count = (end - start) / 4
            for p in 0..<count {
                let eo = start + p * 4
                let pgcn = Int(BinaryHelpers.be16(ifo, at: eo))
                let pgn = Int(BinaryHelpers.be16(ifo, at: eo + 2))
                if pgcn > 0 && pgn > 0 {
                    entries.append(PTTEntry(titleNum: t + 1, pttNum: p + 1, pgcn: pgcn, pgn: pgn))
                }
            }
        }
        return entries
    }

    private static func parsePGCIT(ifo: Data, tableByteOffset: Int) -> [ParsedPGC] {
        guard tableByteOffset > 0 && tableByteOffset + 8 <= ifo.count else { return [] }
        let nrPGCs = Int(BinaryHelpers.be16(ifo, at: tableByteOffset))
        guard nrPGCs > 0 && nrPGCs <= 999 else { return [] }

        var result: [ParsedPGC] = []
        for i in 0..<nrPGCs {
            let srpOff = tableByteOffset + 8 + i * 8
            guard srpOff + 8 <= ifo.count else { break }
            let pgcRel = Int(BinaryHelpers.be32(ifo, at: srpOff + 4))
            let pgcOff = tableByteOffset + pgcRel
            guard pgcOff + 0xEC <= ifo.count else { continue }

            let nrPrograms = Int(ifo[ifo.startIndex + pgcOff + 2])
            let nrCells = Int(ifo[ifo.startIndex + pgcOff + 3])
            let pgcTime = BinaryHelpers.decodeDVDBCDTime(ifo, at: pgcOff + 4)

            let pgMapRel = Int(BinaryHelpers.be16(ifo, at: pgcOff + 0xE6))
            let cellPlaybackRel = Int(BinaryHelpers.be16(ifo, at: pgcOff + 0xE8))

            var progMap: [Int] = []
            if pgMapRel > 0 && nrPrograms > 0 {
                let pmBase = pgcOff + pgMapRel
                for p in 0..<nrPrograms {
                    guard pmBase + p < ifo.count else { break }
                    progMap.append(Int(ifo[ifo.startIndex + pmBase + p]))
                }
            }

            var cells: [PGCCell] = []
            if cellPlaybackRel > 0 && nrCells > 0 {
                let cpBase = pgcOff + cellPlaybackRel
                for c in 0..<nrCells {
                    let co = cpBase + c * 24 // Each C_PBI entry is 24 bytes
                    guard co + 24 <= ifo.count else { break }
                    let cellTime = BinaryHelpers.decodeDVDBCDTime(ifo, at: co + 4)
                    let firstSec = BinaryHelpers.be32(ifo, at: co + 8)
                    let lastSec = BinaryHelpers.be32(ifo, at: co + 20)
                    cells.append(PGCCell(
                        firstSector: firstSec,
                        lastSector: lastSec,
                        durationSeconds: cellTime.seconds,
                        fps: cellTime.fps
                    ))
                }
            }

            result.append(ParsedPGC(
                pgcNumber: i + 1,
                programMap: progMap,
                cells: cells,
                totalDurationSeconds: pgcTime.seconds,
                fps: pgcTime.fps
            ))
        }
        return result
    }

    /// Decodes DVD-Video `VTS_V_ATR` 16-bit big-endian video attributes (`PxDVDMRd!10007FBF..10008105`).
    public static func parseVideoAttributes(_ attr: UInt16) -> VideoAttributes {
        let mpegCode = (attr >> 14) & 0x03 // 0 = MPEG-1, 1 = MPEG-2
        let formatCode = (attr >> 12) & 0x03 // 0 = NTSC, 1 = PAL
        let aspectCode = (attr >> 10) & 0x03 // 0 = 4:3, 3 = 16:9
        let resCode = (attr >> 3) & 0x03     // 0=720, 1=704, 2=352, 3=352 half-height

        let isPAL = (formatCode == 1)
        let standard = isPAL ? "PAL" : "NTSC"
        let fps = isPAL ? 25.0 : 29.97
        let aspect = (aspectCode == 3) ? "16:9" : "4:3"
        let codec = (mpegCode == 0) ? "MPEG-1" : "MPEG-2"

        let width: Int
        let height: Int
        if isPAL {
            switch resCode {
            case 0: width = 720; height = 576
            case 1: width = 704; height = 576
            case 2: width = 352; height = 576
            default: width = 352; height = 288
            }
        } else {
            switch resCode {
            case 0: width = 720; height = 480
            case 1: width = 704; height = 480
            case 2: width = 352; height = 480
            default: width = 352; height = 240
            }
        }
        return VideoAttributes(standard: standard, width: width, height: height, aspectRatio: aspect, frameRate: fps, codec: codec)
    }

    /// Decodes first audio stream attributes at `0x0204` (`VTS_AST_ATRT[0]`).
    private static func parseAudioAttributes(_ ifo: Data) -> AudioAttributes {
        guard ifo.count >= 0x020C else {
            return AudioAttributes(codec: "AC-3", sampleRateHz: 48000, channels: 2)
        }
        let numStreams = BinaryHelpers.be16(ifo, at: 0x0202)
        guard numStreams > 0 else {
            return AudioAttributes(codec: "None", sampleRateHz: 48000, channels: 0)
        }
        let b0 = ifo[ifo.startIndex + 0x0204]
        let b1 = ifo[ifo.startIndex + 0x0205]
        let codingMode = (b0 >> 5) & 0x07
        let sampleRateCode = (b1 >> 4) & 0x03
        let channels = Int(b1 & 0x07) + 1

        let codec: String
        switch codingMode {
        case 0: codec = "AC-3"
        case 2: codec = "MPEG-1 Audio"
        case 3: codec = "MPEG-2 Audio"
        case 4: codec = "LPCM"
        case 6: codec = "DTS"
        default: codec = "AC-3"
        }
        let hz = (sampleRateCode == 1) ? 96000 : 48000
        return AudioAttributes(codec: codec, sampleRateHz: hz, channels: channels)
    }

    private static func probeARIData(vobReader: VTSVOBSpanReader, startSector: UInt32) -> (date: Date?, isStill: Bool)? {
        guard let head = try? vobReader.readSectors(vtsSectorOffset: startSector, count: 3), head.count >= 0x8C0 else {
            return nil
        }
        return BinaryHelpers.parseSonyARIData(head, preferredOffset: 0x818)
    }
}
