import Foundation

/// Streaming MPEG-2 Program Stream timestamp rebaser & optional DVD NAV pack stripper.
///
/// Mirrors `pxMpg2PartialEditor.dll!SeekAndAdjustTimeStamp`:
/// - Rebases 33-bit SCR (90 kHz base + 9-bit ext) and PES PTS/DTS timestamps so every exported clip
///   begins cleanly at 00:00:00.
/// - Handles STC discontinuities across DVD cells and multi-clip merges so timestamps stay strictly monotonic.
/// - Optionally drops 2048-byte DVD NAV packs (`00 00 01 BF` PCI/DSI) for clean playback & transcoding.
public final class MPEG2Rebaser {
    public let rebaseTimestamps: Bool
    public let stripNavPacks: Bool

    private static let ptsMask: UInt64 = (1 << 33) - 1
    private static let discontinuityThresholdTicks: Int64 = 90_000 * 5 // 5 seconds
    private static let frameStepTicks: UInt64 = 3003                   // ~33.37ms (1 NTSC frame)

    private var hasAnchor = false
    private var forceNewSegment = false
    private var segmentInputBaseSCR: UInt64 = 0
    private var segmentOutputBaseSCR: UInt64 = 0
    private var lastInputSCR: UInt64 = 0
    private var lastOutputSCR: UInt64 = 0
    private var maxOutputPTS: UInt64 = 0
    private var remainder = Data()

    public private(set) var packsProcessed: UInt64 = 0
    public private(set) var navPacksStripped: UInt64 = 0
    public private(set) var discontinuitiesHandled: Int = 0

    public init(rebaseTimestamps: Bool = true, stripNavPacks: Bool = false) {
        self.rebaseTimestamps = rebaseTimestamps
        self.stripNavPacks = stripNavPacks
    }

    /// Marks the boundary before appending a separate clip into a combined MPEG-2 output stream.
    public func beginNewSegment() {
        if hasAnchor {
            forceNewSegment = true
        }
        remainder.removeAll(keepingCapacity: true)
    }

    /// Processes a chunk of DVD VOB/VRO sectors (typically multiples of 2048 bytes) and returns
    /// the processed MPEG-2 Program Stream bytes ready to write.
    public func process(_ chunk: Data) -> Data {
        guard !chunk.isEmpty else { return Data() }
        if !rebaseTimestamps && !stripNavPacks {
            return chunk
        }

        let input: Data
        if remainder.isEmpty {
            input = chunk
        } else {
            var combined = Data(capacity: remainder.count + chunk.count)
            combined.append(remainder)
            combined.append(chunk)
            remainder.removeAll(keepingCapacity: true)
            input = combined
        }

        let fullPacks = input.count / 2048
        let remOffset = fullPacks * 2048
        if remOffset < input.count {
            remainder = input.subdata(in: remOffset..<input.count)
        }
        guard fullPacks > 0 else { return Data() }

        var output = Data(capacity: fullPacks * 2048)
        for i in 0..<fullPacks {
            let start = i * 2048
            var pack = [UInt8](input[start..<(start + 2048)])
            if processSinglePack(&pack) {
                output.append(contentsOf: pack)
            }
        }
        return output
    }

    /// Flushes any trailing sub-sector bytes at end of stream.
    public func finish() -> Data {
        defer { remainder.removeAll() }
        return remainder
    }

    // MARK: - Pack Processing

    /// Processes one 2048-byte DVD pack in place. Returns `false` if the pack should be dropped.
    private func processSinglePack(_ pack: inout [UInt8]) -> Bool {
        guard pack.count == 2048 else { return true }

        // Check MPEG-2 Program Stream Pack Header: 00 00 01 BA, version bits '01' in byte 4
        guard pack[0] == 0x00, pack[1] == 0x00, pack[2] == 0x01, pack[3] == 0xBA,
              (pack[4] & 0xC0) == 0x40
        else {
            return true
        }

        let stuffingLen = Int(pack[13] & 0x07)
        let firstPacketOffset = 14 + stuffingLen
        guard firstPacketOffset + 6 <= 2048 else { return true }

        // Detect DVD NAV pack (contains Private Stream 2: 00 00 01 BF)
        if stripNavPacks && packContainsNavStream(pack, from: firstPacketOffset) {
            navPacksStripped += 1
            return false
        }

        packsProcessed += 1

        guard rebaseTimestamps else { return true }

        // 1. Decode and rebase SCR
        let (inSCR, inExt) = Self.decodeSCR(pack, at: 4)

        if !hasAnchor {
            hasAnchor = true
            segmentInputBaseSCR = inSCR
            segmentOutputBaseSCR = 0
            lastInputSCR = inSCR
            lastOutputSCR = 0
            maxOutputPTS = 0
            forceNewSegment = false
        } else {
            let signedDelta = Self.signed33BitDelta(from: lastInputSCR, to: inSCR)
            if forceNewSegment || signedDelta < 0 || signedDelta > Self.discontinuityThresholdTicks {
                let nextBase = max(lastOutputSCR &+ Self.frameStepTicks, maxOutputPTS &+ Self.frameStepTicks)
                segmentOutputBaseSCR = nextBase & Self.ptsMask
                segmentInputBaseSCR = inSCR
                forceNewSegment = false
                discontinuitiesHandled += 1
            }
            lastInputSCR = inSCR
        }

        let outSCR = rebaseTimestamp(inSCR)
        lastOutputSCR = outSCR
        Self.encodeSCR(base: outSCR, ext: inExt, into: &pack, at: 4)

        // 2. Walk embedded PES packets and rebase PTS / DTS
        var pos = firstPacketOffset
        while pos + 6 <= 2048 {
            guard pack[pos] == 0x00, pack[pos + 1] == 0x00, pack[pos + 2] == 0x01 else {
                break
            }
            let streamID = pack[pos + 3]
            let pesLen = (Int(pack[pos + 4]) << 8) | Int(pack[pos + 5])

            // PES streams carrying MPEG-2 optional header with PTS/DTS:
            // 0xBD = Private Stream 1 (AC-3 / LPCM / subpicture), 0xC0..0xDF = Audio, 0xE0..0xEF = Video
            let hasOptionalPESHeader = (streamID == 0xBD) || (streamID >= 0xC0 && streamID <= 0xEF)
            if hasOptionalPESHeader && pos + 9 <= 2048 && (pack[pos + 6] & 0xC0) == 0x80 {
                let ptsDtsFlags = (pack[pos + 7] >> 6) & 0x03
                let hdrDataLen = Int(pack[pos + 8])
                if ptsDtsFlags == 0x02 && hdrDataLen >= 5 && pos + 14 <= 2048 {
                    let inPTS = Self.decodePTS(pack, at: pos + 9)
                    let outPTS = rebaseTimestamp(inPTS)
                    if outPTS > maxOutputPTS { maxOutputPTS = outPTS }
                    Self.encodePTS(outPTS, prefix: pack[pos + 9] & 0xF0, into: &pack, at: pos + 9)
                } else if ptsDtsFlags == 0x03 && hdrDataLen >= 10 && pos + 19 <= 2048 {
                    let inPTS = Self.decodePTS(pack, at: pos + 9)
                    let inDTS = Self.decodePTS(pack, at: pos + 14)
                    let outPTS = rebaseTimestamp(inPTS)
                    let outDTS = rebaseTimestamp(inDTS)
                    if outPTS > maxOutputPTS { maxOutputPTS = outPTS }
                    Self.encodePTS(outPTS, prefix: pack[pos + 9] & 0xF0, into: &pack, at: pos + 9)
                    Self.encodePTS(outDTS, prefix: pack[pos + 14] & 0xF0, into: &pack, at: pos + 14)
                }
            }

            if pesLen == 0 { break }
            pos += 6 + pesLen
        }

        return true
    }

    private func rebaseTimestamp(_ input90kHz: UInt64) -> UInt64 {
        let delta = Self.signed33BitDelta(from: segmentInputBaseSCR, to: input90kHz)
        let shifted = Int64(segmentOutputBaseSCR) + delta
        if shifted <= 0 { return 0 }
        return UInt64(shifted) & Self.ptsMask
    }

    private func packContainsNavStream(_ pack: [UInt8], from startOffset: Int) -> Bool {
        var pos = startOffset
        while pos + 6 <= 2048 {
            guard pack[pos] == 0x00, pack[pos + 1] == 0x00, pack[pos + 2] == 0x01 else {
                break
            }
            let streamID = pack[pos + 3]
            if streamID == 0xBF { return true }
            let pesLen = (Int(pack[pos + 4]) << 8) | Int(pack[pos + 5])
            if pesLen == 0 { break }
            pos += 6 + pesLen
        }
        return false
    }

    // MARK: - Static MPEG-2 Timestamp Bit Codecs (internal/public for unit tests)

    public static func signed33BitDelta(from a: UInt64, to b: UInt64) -> Int64 {
        let diff = (b &- a) & ptsMask
        if diff >= (1 << 32) {
            return Int64(diff) - Int64(1 << 33)
        }
        return Int64(diff)
    }

    public static func decodeSCR(_ buf: [UInt8], at off: Int) -> (base: UInt64, ext: UInt64) {
        let b4 = buf[off]
        let b5 = buf[off + 1]
        let b6 = buf[off + 2]
        let b7 = buf[off + 3]
        let b8 = buf[off + 4]
        let b9 = buf[off + 5]

        let base: UInt64 =
            (UInt64((b4 >> 3) & 0x07) << 30) |
            (UInt64(b4 & 0x03) << 28) |
            (UInt64(b5) << 20) |
            (UInt64((b6 >> 3) & 0x1F) << 15) |
            (UInt64(b6 & 0x03) << 13) |
            (UInt64(b7) << 5) |
            UInt64((b8 >> 3) & 0x1F)
        let ext: UInt64 =
            (UInt64(b8 & 0x03) << 7) |
            UInt64((b9 >> 1) & 0x7F)
        return (base, ext)
    }

    public static func encodeSCR(base: UInt64, ext: UInt64, into buf: inout [UInt8], at off: Int) {
        let b = base & ptsMask
        let e = ext & 0x1FF
        buf[off]     = 0x40 | UInt8(((b >> 30) & 0x07) << 3) | 0x04 | UInt8((b >> 28) & 0x03)
        buf[off + 1] = UInt8((b >> 20) & 0xFF)
        buf[off + 2] = UInt8(((b >> 15) & 0x1F) << 3) | 0x04 | UInt8((b >> 13) & 0x03)
        buf[off + 3] = UInt8((b >> 5) & 0xFF)
        buf[off + 4] = UInt8((b & 0x1F) << 3) | 0x04 | UInt8((e >> 7) & 0x03)
        buf[off + 5] = UInt8((e & 0x7F) << 1) | 0x01
    }

    public static func decodePTS(_ buf: [UInt8], at off: Int) -> UInt64 {
        let b0 = buf[off]
        let b1 = buf[off + 1]
        let b2 = buf[off + 2]
        let b3 = buf[off + 3]
        let b4 = buf[off + 4]
        return
            (UInt64((b0 >> 1) & 0x07) << 30) |
            (UInt64(b1) << 22) |
            (UInt64((b2 >> 1) & 0x7F) << 15) |
            (UInt64(b3) << 7) |
            UInt64((b4 >> 1) & 0x7F)
    }

    public static func encodePTS(_ value: UInt64, prefix: UInt8, into buf: inout [UInt8], at off: Int) {
        let v = value & ptsMask
        buf[off]     = (prefix & 0xF0) | UInt8(((v >> 30) & 0x07) << 1) | 0x01
        buf[off + 1] = UInt8((v >> 22) & 0xFF)
        buf[off + 2] = UInt8(((v >> 15) & 0x7F) << 1) | 0x01
        buf[off + 3] = UInt8((v >> 7) & 0xFF)
        buf[off + 4] = UInt8((v & 0x7F) << 1) | 0x01
    }
}
