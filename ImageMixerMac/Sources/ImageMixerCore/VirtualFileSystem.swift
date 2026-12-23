import Foundation

/// Unified read-only virtual filesystem over a disc (TmpFS, UDF/ISO-9660, or Local Mounted Directory).
public protocol DiscFileSystem: AnyObject, Sendable {
    var kindDescription: String { get }
    var allFiles: [VirtualDiscFile] { get }

    func fileExists(_ path: String) -> Bool
    func fileInfo(_ path: String) -> VirtualDiscFile?
    func readFile(_ path: String, offset: UInt64, length: Int) throws -> Data
    func readEntireFile(_ path: String, maxBytes: Int) throws -> Data
}

public extension DiscFileSystem {
    func readEntireFile(_ path: String, maxBytes: Int = 32 * 1024 * 1024) throws -> Data {
        guard let info = fileInfo(path) else {
            throw ImageMixerError.fileNotFound(path)
        }
        let len = Int(min(info.sizeBytes, UInt64(maxBytes)))
        return try readFile(path, offset: 0, length: len)
    }
}

/// Sector-backed virtual filesystem supporting both contiguous (`TmpFS`, `ISO-9660`) and multi-extent (`UDF`) files.
public final class SectorBackedFileSystem: DiscFileSystem, @unchecked Sendable {
    public let kindDescription: String
    public let allFiles: [VirtualDiscFile]
    private let reader: DiscSectorReader
    private let nodeMap: [String: DiscFSNode]

    public init(kindDescription: String, reader: DiscSectorReader, nodes: [DiscFSNode]) {
        self.kindDescription = kindDescription
        self.reader = reader
        var map: [String: DiscFSNode] = [:]
        var vfiles: [VirtualDiscFile] = []
        for n in nodes {
            let norm = Self.normalizePath(n.path)
            map[norm] = n
            if !n.isDirectory {
                vfiles.append(n.toVirtualDiscFile())
            }
        }
        self.nodeMap = map
        self.allFiles = vfiles.sorted { $0.path.localizedCaseInsensitiveCompare($1.path) == .orderedAscending }
    }

    public convenience init(kindDescription: String, reader: DiscSectorReader, virtualFiles: [VirtualDiscFile]) {
        let nodes = virtualFiles.map { vf in
            DiscFSNode(
                path: vf.path,
                sizeBytes: vf.sizeBytes,
                extents: [DiscFileExtent(startLBA: vf.startLBA, byteLength: vf.sizeBytes)],
                inlineData: nil,
                modifiedAt: vf.modifiedAt,
                isDirectory: vf.isDirectory
            )
        }
        self.init(kindDescription: kindDescription, reader: reader, nodes: nodes)
    }

    public static func normalizePath(_ p: String) -> String {
        p.replacingOccurrences(of: "\\", with: "/")
            .trimmingCharacters(in: CharacterSet(charactersIn: "/"))
            .uppercased()
    }

    public func fileExists(_ path: String) -> Bool {
        nodeMap[Self.normalizePath(path)] != nil
    }

    public func fileInfo(_ path: String) -> VirtualDiscFile? {
        nodeMap[Self.normalizePath(path)]?.toVirtualDiscFile()
    }

    public func readFile(_ path: String, offset: UInt64, length: Int) throws -> Data {
        guard length > 0 else { return Data() }
        guard let node = nodeMap[Self.normalizePath(path)] else {
            throw ImageMixerError.fileNotFound(path)
        }
        guard offset < node.sizeBytes else { return Data() }
        let clampedLen = Int(min(UInt64(length), node.sizeBytes - offset))

        if let inline = node.inlineData {
            let start = Int(offset)
            let end = min(inline.count, start + clampedLen)
            return inline.subdata(in: start..<end)
        }

        var result = Data()
        result.reserveCapacity(clampedLen)
        var remaining = clampedLen
        var fileCursor = offset
        var extentLogicalStart: UInt64 = 0

        for ext in node.extents {
            if remaining <= 0 { break }
            let extEnd = extentLogicalStart + ext.byteLength
            if fileCursor < extEnd {
                let offsetInExt = fileCursor - extentLogicalStart
                let availInExt = Int(min(UInt64(remaining), ext.byteLength - offsetInExt))

                var doneInExt = 0
                while doneInExt < availInExt {
                    let posInExt = offsetInExt + UInt64(doneInExt)
                    let secIndex = UInt32(posInExt / 2048)
                    let byteInSec = Int(posInExt % 2048)
                    let left = availInExt - doneInExt

                    if byteInSec == 0 && left >= 2048 {
                        let fullSecs = min(left / 2048, 16)
                        let raw = try reader.readSectors(lba: ext.startLBA &+ secIndex, count: fullSecs)
                        result.append(raw)
                        doneInExt += fullSecs * 2048
                    } else {
                        let raw = try reader.readSector(lba: ext.startLBA &+ secIndex)
                        let take = min(2048 - byteInSec, left)
                        result.append(raw.subdata(in: byteInSec..<(byteInSec + take)))
                        doneInExt += take
                    }
                }
                fileCursor += UInt64(availInExt)
                remaining -= availInExt
            }
            extentLogicalStart = extEnd
        }
        return result
    }
}

/// Filesystem backed by a local macOS directory or mounted DVD volume (`/Volumes/...` or dragged `VIDEO_TS`/`DVD_RTAV` folder).
public final class LocalDirectoryFileSystem: DiscFileSystem, @unchecked Sendable {
    public let kindDescription: String
    public let rootURL: URL
    public let allFiles: [VirtualDiscFile]
    private let urlMap: [String: (url: URL, info: VirtualDiscFile)]

    public init(rootURL: URL) {
        // If user dropped VIDEO_TS or DVD_RTAV directly, normalize root to its parent so relative paths remain VIDEO_TS/...
        let last = rootURL.lastPathComponent.uppercased()
        let effectiveRoot = (last == "VIDEO_TS" || last == "DVD_RTAV")
            ? rootURL.deletingLastPathComponent()
            : rootURL

        self.rootURL = effectiveRoot
        self.kindDescription = "Folder (\(effectiveRoot.lastPathComponent))"

        var map: [String: (URL, VirtualDiscFile)] = [:]
        var list: [VirtualDiscFile] = []
        let fm = FileManager.default
        if let enumerator = fm.enumerator(
            at: effectiveRoot,
            includingPropertiesForKeys: [.fileSizeKey, .contentModificationDateKey, .isDirectoryKey],
            options: [.skipsHiddenFiles]
        ) {
            let basePath = effectiveRoot.standardizedFileURL.path
            for case let itemURL as URL in enumerator {
                let vals = try? itemURL.resourceValues(forKeys: [.fileSizeKey, .contentModificationDateKey, .isDirectoryKey])
                if vals?.isDirectory == true { continue }
                let stdPath = itemURL.standardizedFileURL.path
                guard stdPath.hasPrefix(basePath) else { continue }
                var rel = String(stdPath.dropFirst(basePath.count))
                if rel.hasPrefix("/") { rel.removeFirst() }
                // Only index up to 2 levels deep to avoid huge unrelated folders
                if rel.filter({ $0 == "/" }).count > 2 { continue }
                let size = UInt64(vals?.fileSize ?? 0)
                let mdate = vals?.contentModificationDate
                let vf = VirtualDiscFile(path: rel, startLBA: 0, sizeBytes: size, modifiedAt: mdate)
                map[SectorBackedFileSystem.normalizePath(rel)] = (itemURL, vf)
                list.append(vf)
            }
        }
        self.urlMap = map
        self.allFiles = list.sorted { $0.path.localizedCaseInsensitiveCompare($1.path) == .orderedAscending }
    }

    public func fileExists(_ path: String) -> Bool {
        urlMap[SectorBackedFileSystem.normalizePath(path)] != nil
    }

    public func fileInfo(_ path: String) -> VirtualDiscFile? {
        urlMap[SectorBackedFileSystem.normalizePath(path)]?.info
    }

    public func readFile(_ path: String, offset: UInt64, length: Int) throws -> Data {
        guard length > 0 else { return Data() }
        guard let entry = urlMap[SectorBackedFileSystem.normalizePath(path)] else {
            throw ImageMixerError.fileNotFound(path)
        }
        let fh = try FileHandle(forReadingFrom: entry.url)
        defer { try? fh.close() }
        try fh.seek(toOffset: offset)
        return try fh.read(upToCount: length) ?? Data()
    }
}

/// Seamless multi-part VOB reader (`VTS_XX_1.VOB` .. `VTS_XX_9.VOB`) matching `PxDVDMRd.dll` spanning semantics.
public struct VTSVOBSpanReader {
    private let fs: DiscFileSystem
    private let parts: [(path: String, sectorStart: UInt32, sectorCount: UInt32)]
    public let totalSectors: UInt32

    public init(fs: DiscFileSystem, vtsNumber: Int) {
        self.fs = fs
        var list: [(String, UInt32, UInt32)] = []
        var cursor: UInt32 = 0
        let vtsStr = String(format: "%02d", vtsNumber)
        for part in 1...9 {
            let path = "VIDEO_TS/VTS_\(vtsStr)_\(part).VOB"
            if let info = fs.fileInfo(path), info.sizeBytes > 0 {
                let secs = UInt32(info.sizeBytes / 2048)
                list.append((path, cursor, secs))
                cursor &+= secs
            } else {
                break
            }
        }
        self.parts = list
        self.totalSectors = cursor
    }

    public func readSectors(vtsSectorOffset: UInt32, count: Int) throws -> Data {
        guard count > 0 else { return Data() }
        var out = Data()
        out.reserveCapacity(count * 2048)
        var remaining = count
        var cur = vtsSectorOffset

        for part in parts {
            if remaining <= 0 { break }
            let partEnd = part.sectorStart &+ part.sectorCount
            if cur >= part.sectorStart && cur < partEnd {
                let localSec = cur - part.sectorStart
                let take = min(remaining, Int(partEnd - cur))
                let chunk = try fs.readFile(part.path, offset: UInt64(localSec) * 2048, length: take * 2048)
                out.append(chunk)
                cur &+= UInt32(take)
                remaining -= take
            }
        }
        return out
    }
}
