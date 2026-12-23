import Foundation

public enum BinaryHelpers {
    public static func be16(_ data: Data, at offset: Int) -> UInt16 {
        guard offset >= 0 && offset + 2 <= data.count else { return 0 }
        let base = data.startIndex + offset
        return (UInt16(data[base]) << 8) | UInt16(data[base + 1])
    }

    public static func be32(_ data: Data, at offset: Int) -> UInt32 {
        guard offset >= 0 && offset + 4 <= data.count else { return 0 }
        let base = data.startIndex + offset
        return (UInt32(data[base]) << 24)
            | (UInt32(data[base + 1]) << 16)
            | (UInt32(data[base + 2]) << 8)
            | UInt32(data[base + 3])
    }

    public static func le16(_ data: Data, at offset: Int) -> UInt16 {
        guard offset >= 0 && offset + 2 <= data.count else { return 0 }
        let base = data.startIndex + offset
        return UInt16(data[base]) | (UInt16(data[base + 1]) << 8)
    }

    public static func le32(_ data: Data, at offset: Int) -> UInt32 {
        guard offset >= 0 && offset + 4 <= data.count else { return 0 }
        let base = data.startIndex + offset
        return UInt32(data[base])
            | (UInt32(data[base + 1]) << 8)
            | (UInt32(data[base + 2]) << 16)
            | (UInt32(data[base + 3]) << 24)
    }

    public static func le64(_ data: Data, at offset: Int) -> UInt64 {
        guard offset >= 0 && offset + 8 <= data.count else { return 0 }
        return UInt64(le32(data, at: offset)) | (UInt64(le32(data, at: offset + 4)) << 32)
    }

    public static func ascii(_ data: Data, at offset: Int, length: Int) -> String {
        guard offset >= 0 && length > 0 && offset + length <= data.count else { return "" }
        let slice = data[(data.startIndex + offset)..<(data.startIndex + offset + length)]
        return String(bytes: slice, encoding: .ascii) ?? ""
    }

    public static func bcdToInt(_ b: UInt8) -> Int {
        Int((b >> 4) & 0x0F) * 10 + Int(b & 0x0F)
    }

    /// Decodes DVD-Video 4-byte BCD playback duration: HH, MM, SS, FF (top 2 bits of FF = frame rate code).
    /// Frame rate code: 0b11 (3) = 29.97/30fps NTSC, 0b01 (1) = 25fps PAL.
    public static func decodeDVDBCDTime(_ data: Data, at offset: Int) -> (seconds: Double, frames: Int, fps: Double, timecode: String) {
        guard offset >= 0 && offset + 4 <= data.count else {
            return (0, 0, 29.97, "00:00:00:00")
        }
        let base = data.startIndex + offset
        let hh = bcdToInt(data[base])
        let mm = bcdToInt(data[base + 1])
        let ss = bcdToInt(data[base + 2])
        let ffByte = data[base + 3]
        let rateCode = (ffByte >> 6) & 0x03
        let ff = bcdToInt(ffByte & 0x3F)
        let fps: Double = (rateCode == 1) ? 25.0 : 29.97
        let fpsInt: Double = (rateCode == 1) ? 25.0 : 30.0
        let totalSecs = Double(hh * 3600 + mm * 60 + ss) + Double(ff) / fpsInt
        let tc = String(format: "%02d:%02d:%02d:%02d", hh, mm, ss, ff)
        return (totalSecs, ff, fps, tc)
    }

    public static func formatTimecode(seconds: Double, fps: Double) -> String {
        let clamped = max(0, seconds)
        let totalWholeSecs = Int(clamped)
        let hh = totalWholeSecs / 3600
        let mm = (totalWholeSecs % 3600) / 60
        let ss = totalWholeSecs % 60
        let frac = clamped - Double(totalWholeSecs)
        let nominalFps = (fps < 27.0) ? 25.0 : 30.0
        let ff = min(Int(nominalFps) - 1, Int((frac * nominalFps).rounded()))
        return String(format: "%02d:%02d:%02d:%02d", hh, mm, ss, max(0, ff))
    }

    /// Decodes Sony's 5-byte (40-bit) packed timestamp used in both:
    ///   - `DVDV-TMPVMGI` v2 (`sonypvt2.sys!0001A056`)
    ///   - `ARI_DATA` / `USRTYPE1` VOBU camera metadata (`PxDVDMRd.dll!1000A0E0`)
    /// Bit layout (big-endian 40 bits):
    ///   14-bit year | 4-bit month | 5-bit day | 5-bit hour | 6-bit minute | 6-bit second
    public static func decodeSonyPackedDate5(_ data: Data, at offset: Int, tzField: UInt16? = nil) -> Date? {
        guard offset >= 0 && offset + 5 <= data.count else { return nil }
        let base = data.startIndex + offset
        let b0 = Int(data[base])
        let b1 = Int(data[base + 1])
        let b2 = Int(data[base + 2])
        let b3 = Int(data[base + 3])
        let b4 = Int(data[base + 4])

        let year   = (b0 << 6) | (b1 >> 2)
        let month  = ((b1 & 0x03) << 2) | (b2 >> 6)
        let day    = (b2 >> 1) & 0x1F
        let hour   = ((b2 & 0x01) << 4) | (b3 >> 4)
        let minute = ((b3 & 0x0F) << 2) | (b4 >> 6)
        let second = b4 & 0x3F

        guard year >= 1970 && year <= 2150,
              month >= 1 && month <= 12,
              day >= 1 && day <= 31,
              hour >= 0 && hour < 24,
              minute >= 0 && minute < 60,
              second >= 0 && second < 60 else {
            return nil
        }

        var comps = DateComponents()
        comps.year = year
        comps.month = month
        comps.day = day
        comps.hour = hour
        comps.minute = minute
        comps.second = second

        var cal = Calendar(identifier: .gregorian)
        if let tz = tzField, (tz & 0xF000) == 0x1000 {
            var mins = Int(tz & 0x0FFF)
            if (mins & 0x0800) != 0 { mins -= 0x1000 }
            if mins != -2047 && abs(mins) <= 14 * 60 {
                cal.timeZone = TimeZone(secondsFromGMT: mins * 60) ?? .current
            } else {
                cal.timeZone = .current
            }
        } else {
            // Camcorder ARI_DATA timestamps represent camera local wall-clock time
            cal.timeZone = .current
        }
        return cal.date(from: comps)
    }

    /// Encodes a Date into Sony's 5-byte (40-bit) packed timestamp format (used in tests & diagnostics).
    public static func encodeSonyPackedDate5(year: Int, month: Int, day: Int, hour: Int, minute: Int, second: Int) -> [UInt8] {
        let b0 = UInt8((year >> 6) & 0xFF)
        let b1 = UInt8(((year & 0x3F) << 2) | ((month >> 2) & 0x03))
        let b2 = UInt8(((month & 0x03) << 6) | ((day & 0x1F) << 1) | ((hour >> 4) & 0x01))
        let b3 = UInt8(((hour & 0x0F) << 4) | ((minute >> 2) & 0x0F))
        let b4 = UInt8(((minute & 0x03) << 6) | (second & 0x3F))
        return [b0, b1, b2, b3, b4]
    }

    /// Decodes Sony's 7-byte date/time used in `DVDV-TMPVMGI` v1 (`sonypvt2.sys!00019EE8`).
    /// Layout: BE16 year, month(&0xF), day(&0x1F), hour(&0x1F), minute(&0x3F), second(&0x3F).
    public static func decodeSonyV1Date7(_ data: Data, at offset: Int, tzField: UInt16? = nil) -> Date? {
        guard offset >= 0 && offset + 7 <= data.count else { return nil }
        let base = data.startIndex + offset
        let year = Int(be16(data, at: offset))
        let month = Int(data[base + 2] & 0x0F)
        let day = Int(data[base + 3] & 0x1F)
        let hour = Int(data[base + 4] & 0x1F)
        let minute = Int(data[base + 5] & 0x3F)
        let second = Int(data[base + 6] & 0x3F)
        guard year >= 1970 && year <= 2150,
              month >= 1 && month <= 12,
              day >= 1 && day <= 31,
              hour < 24, minute < 60, second < 60 else {
            return nil
        }
        var comps = DateComponents()
        comps.year = year
        comps.month = month
        comps.day = day
        comps.hour = hour
        comps.minute = minute
        comps.second = second
        var cal = Calendar(identifier: .gregorian)
        if let tz = tzField, (tz & 0xF000) == 0x1000 {
            var mins = Int(tz & 0x0FFF)
            if (mins & 0x0800) != 0 { mins -= 0x1000 }
            if mins != -2047 && abs(mins) <= 14 * 60 {
                cal.timeZone = TimeZone(secondsFromGMT: mins * 60) ?? .current
            }
        }
        return cal.date(from: comps)
    }

    /// Parses Sony's `"ARI_DATA"` + `"USRTYPE1"` camcorder metadata block inside a VOBU (`PxDVDMRd.dll!10002530`).
    /// Returns (recordedDate, isStillImage).
    public static func parseSonyARIData(_ data: Data, preferredOffset: Int? = nil) -> (date: Date?, isStill: Bool)? {
        let ariMagic = Data("ARI_DATA".utf8)
        let usrMagic = Data("USRTYPE1".utf8)

        func tryParse(at start: Int) -> (date: Date?, isStill: Bool)? {
            guard start >= 0 && start + 0xA8 <= data.count else { return nil }
            let base = data.startIndex + start
            guard data[base..<(base + 8)] == ariMagic else { return nil }
            let ver = be16(data, at: start + 8)
            guard ver >= 0x0100, data[base + 0x0A] == 0xFF, data[base + 0x0B] == 0xFF else { return nil }
            guard data[(base + 0x1E)..<(base + 0x26)] == usrMagic else { return nil }

            // Parse 0x78 bytes of TLV records at +0x26 for tag 0x5354 ('ST')
            var isStill = false
            var p = start + 0x26
            let tlvEnd = start + 0x9E
            while p + 4 <= tlvEnd {
                let tag = be16(data, at: p)
                let len = Int(be16(data, at: p + 2))
                p += 4
                if tag == 0xFFFF || tag == 0x0000 { break }
                if tag == 0x5354 && len >= 1 && p < tlvEnd { // 'ST'
                    isStill = (data[data.startIndex + p] & 0x01) != 0
                }
                if len <= 0 || p + len > tlvEnd { break }
                p += len
            }

            // Validate 0xFF 0xFF markers at +0x9E..0x9F and 0xFF at +0xA7
            guard data[base + 0x9E] == 0xFF, data[base + 0x9F] == 0xFF else {
                return (nil, isStill)
            }
            let date = decodeSonyPackedDate5(data, at: start + 0xA2)
            return (date, isStill)
        }

        if let pref = preferredOffset, let parsed = tryParse(at: pref) {
            return parsed
        }
        // Standard DVD-Video offset (+0x818) and DVD-VR RDI offset (+0x68)
        for off in [0x818, 0x68] {
            if let parsed = tryParse(at: off) {
                return parsed
            }
        }
        // Fallback scan within buffer for "ARI_DATA"
        var searchStart = data.startIndex
        while let range = data.range(of: ariMagic, options: [], in: searchStart..<data.endIndex) {
            let off = data.distance(from: data.startIndex, to: range.lowerBound)
            if let parsed = tryParse(at: off) {
                return parsed
            }
            searchStart = range.upperBound
        }
        return nil
    }
}
