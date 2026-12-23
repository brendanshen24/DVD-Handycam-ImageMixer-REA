import Foundation

/// Deep sector recovery scanner for severely damaged or non-standard unfinalized DVD discs
/// where `DVDV-TMPVMGI`, `VIDEO_TS.IFO`, and `VR_MANGR.IFO` are missing or unreadable.
///
/// Scans raw 2048-byte sectors for DVD Navigation Packs (`00 00 01 BA` + `00 00 01 BB` + `00 00 01 BF` PCI/DSI)
/// and contiguous MPEG-2 Program Stream packs (`00 00 01 BA`), grouping them into salvageable clips.
public enum RawRecoveryScanner {

    public static func scan(
        reader: DiscSectorReader,
        maxSectors: UInt32? = nil,
        progress: ((Double, Int) -> Void)? = nil
    ) -> [HandycamClip] {
        let total = min(maxSectors ?? reader.totalSectors ?? 720_000, 2_300_000)
        guard total > 0 else { return [] }

        struct FoundClip {
            let startLBA: UInt32
            var endLBA: UInt32 // inclusive
            var vobID: UInt16
            var cellID: UInt8
            var hasNavPacks: Bool
            var recordedAt: Date?
            var vobuCount: Int
        }

        var found: [FoundClip] = []
        var curLBA: UInt32 = 0
        let batch = 16

        while curLBA < total {
            let count = min(batch, Int(total - curLBA))
            if (curLBA % 1024) == 0 {
                progress?(Double(curLBA) / Double(total), found.count)
            }

            guard let data = try? reader.readSectors(lba: curLBA, count: count) else {
                curLBA &+= UInt32(count)
                continue
            }

            for i in 0..<count {
                let secOff = i * 2048
                let lba = curLBA &+ UInt32(i)

                if isDVDNavPack(data, at: secOff) {
                    // Extract DSI VOB_ID (+0x41F) & CELL_ID (+0x422) and VOBU_EA (+0x407: sector offset to last pack in VOBU)
                    let vobuEA = BinaryHelpers.be32(data, at: secOff + 0x407)
                    let vobID = BinaryHelpers.be16(data, at: secOff + 0x41F)
                    let cellID = data[data.startIndex + secOff + 0x422]
                    let vobuEnd = lba &+ min(vobuEA, 4096)

                    if let last = found.last,
                       last.hasNavPacks && last.vobID == vobID && last.cellID == cellID && lba <= last.endLBA &+ 32 {
                        found[found.count - 1].endLBA = max(last.endLBA, vobuEnd)
                        found[found.count - 1].vobuCount += 1
                    } else {
                        var recDate: Date?
                        if let next2 = try? reader.readSectors(lba: lba, count: 2) {
                            recDate = BinaryHelpers.parseSonyARIData(next2)?.date
                        }
                        found.append(FoundClip(
                            startLBA: lba,
                            endLBA: vobuEnd,
                            vobID: vobID,
                            cellID: cellID,
                            hasNavPacks: true,
                            recordedAt: recDate,
                            vobuCount: 1
                        ))
                    }
                } else if isMPEG2Pack(data, at: secOff) {
                    // Extend current clip across contiguous MPEG-2 Program Stream sectors
                    if let last = found.last, lba <= last.endLBA &+ 2 {
                        found[found.count - 1].endLBA = max(last.endLBA, lba)
                    } else {
                        // Start a raw MPEG-2 stream candidate (e.g., DVD-VR VRO without DVD-Video PCI/DSI packs)
                        var recDate: Date?
                        if let sec = try? reader.readSector(lba: lba) {
                            recDate = BinaryHelpers.parseSonyARIData(sec, preferredOffset: 0x68)?.date
                        }
                        found.append(FoundClip(
                            startLBA: lba,
                            endLBA: lba,
                            vobID: 0,
                            cellID: 0,
                            hasNavPacks: false,
                            recordedAt: recDate,
                            vobuCount: 0
                        ))
                    }
                }
            }
            curLBA &+= UInt32(count)
        }
        progress?(1.0, found.count)

        // Filter out tiny stray single-sector false positives (< 16 sectors = 32 KB)
        let validClips = found.filter { fc in
            let secs = fc.endLBA >= fc.startLBA ? (fc.endLBA - fc.startLBA + 1) : 0
            return secs >= 16
        }

        let vid = VideoAttributes(standard: "NTSC", width: 720, height: 480, aspectRatio: "4:3", frameRate: 29.97)
        let aud = AudioAttributes(codec: "AC-3", sampleRateHz: 48000, channels: 2)

        return validClips.enumerated().map { idx, fc in
            let secCount = fc.endLBA >= fc.startLBA ? (fc.endLBA - fc.startLBA + 1) : 1
            // Estimate duration from VOBU count (~0.5s each) or bitrate (~6 Mbps = ~366 sectors/sec)
            let estDur = fc.vobuCount > 1
                ? Double(fc.vobuCount) * 0.5
                : max(1.0, Double(secCount) / 366.0)
            let span = ClipSectorSpan(vtsNumber: 0, startSector: fc.startLBA, sectorCount: secCount, isRawDiscLBA: true)
            return HandycamClip(
                id: "raw-\(idx + 1)-\(fc.startLBA)",
                index: idx + 1,
                title: String(format: "Recovered Clip %02d", idx + 1),
                vtsNumber: 0,
                titleNumber: Int(fc.vobID),
                chapterNumber: Int(fc.cellID),
                recordedAt: fc.recordedAt,
                durationSeconds: estDur,
                timecodeString: BinaryHelpers.formatTimecode(seconds: estDur, fps: 29.97),
                video: vid,
                audio: aud,
                spans: [span],
                isStillImage: false,
                discFormat: .rawRecovery
            )
        }
    }

    /// Checks whether a 2048-byte sector starts with a valid MPEG-2 Program Stream Pack Header (`00 00 01 BA`, bits '01').
    public static func isMPEG2Pack(_ data: Data, at offset: Int) -> Bool {
        guard offset >= 0 && offset + 14 <= data.count else { return false }
        let b = data.startIndex + offset
        return data[b] == 0x00 && data[b + 1] == 0x00 && data[b + 2] == 0x01 && data[b + 3] == 0xBA
            && (data[b + 4] & 0xC0) == 0x40
    }

    /// Checks whether a 2048-byte sector is a standard DVD-Video NAV Pack (Pack Header + System Header + PCI/DSI Private Stream 2).
    public static func isDVDNavPack(_ data: Data, at offset: Int) -> Bool {
        guard offset >= 0 && offset + 0x430 <= data.count else { return false }
        let b = data.startIndex + offset
        guard isMPEG2Pack(data, at: offset) else { return false }
        // 00 00 01 BB (System Header at +14)
        guard data[b + 14] == 0x00, data[b + 15] == 0x00, data[b + 16] == 0x01, data[b + 17] == 0xBB else { return false }
        // 00 00 01 BF (Private Stream 2 / PCI at +38) and substream 0x00 at +44
        guard data[b + 38] == 0x00, data[b + 39] == 0x00, data[b + 40] == 0x01, data[b + 41] == 0xBF,
              data[b + 44] == 0x00 else { return false }
        // 00 00 01 BF (DSI at +0x400) and substream 0x01 at +0x406
        guard data[b + 0x400] == 0x00, data[b + 0x401] == 0x00, data[b + 0x402] == 0x01, data[b + 0x403] == 0xBF,
              data[b + 0x406] == 0x01 else { return false }
        return true
    }
}
