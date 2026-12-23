import Foundation
import SwiftUI
import AppKit
import AVFoundation
import ImageMixerCore

/// Thread-safe cancellation flag usable across synchronous sector reads and async AVFoundation export tasks.
public final class CancellationFlag: @unchecked Sendable {
    private let lock = NSLock()
    private var cancelled = false

    public init() {}

    public func cancel() {
        lock.lock()
        cancelled = true
        lock.unlock()
    }

    public var isCancelled: Bool {
        lock.lock()
        defer { lock.unlock() }
        return cancelled
    }
}

public enum ClipViewMode: String, CaseIterable, Identifiable {
    case list = "List"
    case grid = "Grid"
    public var id: String { rawValue }
}

@MainActor
public final class AppViewModel: ObservableObject {
    // Drives & hot-plug
    @Published public var drives: [OpticalDriveInfo] = []
    @Published public var selectedDriveID: UInt64?

    // Loaded disc session
    @Published public var session: HandycamDiscSession?
    @Published public var isLoadingDisc = false
    @Published public var loadingMessage = ""
    @Published public var errorMessage: String?
    @Published public var statusMessage: String?

    // Clip selection & display
    @Published public var selectedClipIDs: Set<String> = []
    @Published public var focusedClipID: String?
    @Published public var viewMode: ClipViewMode = .list
    @Published public var showInspector = true

    // Thumbnails
    @Published public var thumbnails: [String: NSImage] = [:]

    // Video preview player
    @Published public var previewPlayer: AVPlayer?
    @Published public var previewClipID: String?
    @Published public var isPreparingPreview = false
    @Published public var previewProgress: Double = 0
    @Published public var previewStatusText = ""
    @Published public var previewError: String?

    // Export modal & progress
    @Published public var showExportSheet = false
    @Published public var exportOptions = ExportOptions()
    @Published public var exportSingleClipOverride: HandycamClip?
    @Published public var isExporting = false
    @Published public var exportProgress: ExportProgress?
    @Published public var lastExportedURLs: [URL] = []
    @Published public var exportError: String?

    // Disc dump / VTS export progress
    @Published public var isRunningUtilityExport = false
    @Published public var utilityExportTitle = ""
    @Published public var utilityExportProgress: Double = 0

    // Diagnostics sheet
    @Published public var showDiagnosticsSheet = false

    private var driveManager: OpticalDriveManager?
    private var thumbnailTask: Task<Void, Never>?
    private var previewTask: Task<Void, Never>?
    private var previewCancelFlag: CancellationFlag?
    private var exportTask: Task<Void, Never>?
    private var exportCancelFlag: CancellationFlag?
    private var utilityCancelFlag: CancellationFlag?
    private var previewTempFiles: [String: URL] = [:]

    public init() {
        setupDriveMonitoring()
        refreshDrives()
    }

    public func cleanup() {
        driveManager?.stopMonitoring()
        driveManager = nil
        thumbnailTask?.cancel()
        previewCancelFlag?.cancel()
        previewTask?.cancel()
        exportCancelFlag?.cancel()
        utilityCancelFlag?.cancel()
        exportTask?.cancel()
        previewPlayer?.pause()
        previewPlayer = nil
        cleanupPreviewTempFiles()
        session?.close()
        session = nil
    }

    // MARK: - Computed Helpers

    public var clips: [HandycamClip] {
        session?.clips ?? []
    }

    public var focusedClip: HandycamClip? {
        guard let id = focusedClipID else { return nil }
        return clips.first(where: { $0.id == id })
    }

    public var selectedClips: [HandycamClip] {
        clips.filter { selectedClipIDs.contains($0.id) }
    }

    public var clipsToExportInSheet: [HandycamClip] {
        if let single = exportSingleClipOverride {
            return [single]
        }
        return selectedClips
    }

    public var totalSelectedBytes: UInt64 {
        selectedClips.reduce(0) { $0 + $1.totalBytes }
    }

    public var totalDiscDurationSeconds: Double {
        clips.reduce(0) { $0 + $1.durationSeconds }
    }

    // MARK: - Drive Discovery

    private func setupDriveMonitoring() {
        let mgr = OpticalDriveManager { [weak self] in
            Task { @MainActor [weak self] in
                try? await Task.sleep(nanoseconds: 500_000_000)
                self?.refreshDrives()
            }
        }
        mgr.startMonitoring()
        self.driveManager = mgr
    }

    public func refreshDrives() {
        Task.detached(priority: .userInitiated) {
            let found = OpticalDriveManager.discoverDrives()
            await MainActor.run {
                self.drives = found
                if self.selectedDriveID == nil, let first = found.first {
                    self.selectedDriveID = first.id
                }
            }
        }
    }

    // MARK: - Loading Sources

    public func loadDrive(_ drive: OpticalDriveInfo, allowRawRecoveryScan: Bool = false) {
        closeCurrentSession()
        isLoadingDisc = true
        errorMessage = nil
        statusMessage = nil
        loadingMessage = allowRawRecoveryScan
            ? "Scanning raw sectors on \(drive.displayName)…"
            : "Reading unfinalized Handycam disc from \(drive.displayName)…"

        Task.detached(priority: .userInitiated) {
            do {
                let sess = try HandycamDiscSession.openDrive(
                    drive,
                    forceRawSCSI: allowRawRecoveryScan,
                    allowRawRecoveryScan: allowRawRecoveryScan
                )
                await MainActor.run {
                    self.applyLoadedSession(sess)
                }
            } catch {
                await MainActor.run {
                    self.isLoadingDisc = false
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }

    public func ejectDrive(_ drive: OpticalDriveInfo) {
        if session?.diagnostics.sourceDescription == drive.displayName {
            closeCurrentSession()
        }
        Task.detached(priority: .userInitiated) {
            if let reader = try? SCSIDiscSectorReader(drive: drive, attemptUnmountIfBusy: true) {
                let ok = reader.eject()
                reader.close()
                await MainActor.run {
                    self.statusMessage = ok ? "Ejected \(drive.displayName)." : "Could not eject \(drive.displayName)."
                    self.refreshDrives()
                }
            } else {
                await MainActor.run {
                    self.errorMessage = "Could not acquire drive to eject \(drive.displayName)."
                }
            }
        }
    }

    public func openURL(_ url: URL, allowRawRecoveryScan: Bool = false) {
        var isDir: ObjCBool = false
        guard FileManager.default.fileExists(atPath: url.path, isDirectory: &isDir) else {
            errorMessage = "File not found: \(url.path)"
            return
        }

        closeCurrentSession()
        isLoadingDisc = true
        errorMessage = nil
        statusMessage = nil
        loadingMessage = "Loading \(url.lastPathComponent)…"

        let isDirectory = isDir.boolValue
        Task.detached(priority: .userInitiated) {
            do {
                let sess: HandycamDiscSession
                if isDirectory {
                    sess = try HandycamDiscSession.openFolder(url: url)
                } else {
                    sess = try HandycamDiscSession.openImage(url: url, allowRawRecoveryScan: allowRawRecoveryScan)
                }
                await MainActor.run {
                    self.applyLoadedSession(sess)
                }
            } catch {
                await MainActor.run {
                    self.isLoadingDisc = false
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }

    public func presentOpenImagePanel() {
        let panel = NSOpenPanel()
        panel.title = "Open DVD Handycam Disc Image"
        panel.message = "Select a raw disc image (.iso, .img, .bin, .cdr) — unfinalized Sony TmpFS and finalized DVD images are supported."
        panel.canChooseFiles = true
        panel.canChooseDirectories = false
        panel.allowsMultipleSelection = false
        if panel.runModal() == .OK, let url = panel.url {
            openURL(url)
        }
    }

    public func presentOpenFolderPanel() {
        let panel = NSOpenPanel()
        panel.title = "Open Mounted DVD or VIDEO_TS / DVD_RTAV Folder"
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.allowsMultipleSelection = false
        if panel.runModal() == .OK, let url = panel.url {
            openURL(url)
        }
    }

    public func closeCurrentSession() {
        thumbnailTask?.cancel()
        previewCancelFlag?.cancel()
        previewTask?.cancel()
        previewPlayer?.pause()
        previewPlayer = nil
        previewClipID = nil
        isPreparingPreview = false
        previewProgress = 0
        previewStatusText = ""
        previewError = nil
        cleanupPreviewTempFiles()

        session?.close()
        session = nil
        selectedClipIDs = []
        focusedClipID = nil
        thumbnails = [:]
    }

    private func applyLoadedSession(_ sess: HandycamDiscSession) {
        self.session = sess
        self.isLoadingDisc = false
        self.loadingMessage = ""
        self.selectedClipIDs = Set(sess.clips.map(\.id))
        self.focusedClipID = sess.clips.first?.id
        self.statusMessage = "Loaded \(sess.clips.count) clip(s) — \(sess.format.rawValue)"
        self.startThumbnailGeneration(for: sess)
        // Auto-load video preview immediately ONLY for fast local images/folders;
        // for physical optical drives, load video preview on demand so the laser head isn't thrashed.
        if !sess.isPhysicalOpticalDrive, let first = sess.clips.first {
            self.loadPreview(for: first)
        }
    }

    // MARK: - Selection Helpers

    public func toggleSelection(for clip: HandycamClip) {
        if selectedClipIDs.contains(clip.id) {
            selectedClipIDs.remove(clip.id)
        } else {
            selectedClipIDs.insert(clip.id)
        }
    }

    public func selectAllClips() {
        selectedClipIDs = Set(clips.map(\.id))
    }

    public func deselectAllClips() {
        selectedClipIDs.removeAll()
    }

    public func focusClip(_ clip: HandycamClip) {
        focusedClipID = clip.id
        if let cachedURL = previewTempFiles[clip.id], FileManager.default.fileExists(atPath: cachedURL.path) {
            previewPlayer?.pause()
            previewClipID = clip.id
            previewPlayer = AVPlayer(url: cachedURL)
            isPreparingPreview = false
            previewError = nil
        } else if let sess = session, !sess.isPhysicalOpticalDrive {
            loadPreview(for: clip)
        } else {
            // On a physical optical drive, switch inspector without triggering a huge disc read
            if previewClipID != clip.id {
                cancelPreviewLoading()
                previewPlayer?.pause()
                previewPlayer = nil
                previewClipID = nil
                previewError = nil
            }
        }
    }

    // MARK: - Thumbnails

    private func startThumbnailGeneration(for sess: HandycamDiscSession) {
        thumbnailTask?.cancel()
        let missingClips = sess.clips.filter { thumbnails[$0.id] == nil }
        guard !missingClips.isEmpty else { return }

        thumbnailTask = Task.detached(priority: .utility) { [weak self] in
            for clip in missingClips {
                if Task.isCancelled { break }
                if let cgImg = await ThumbnailGenerator.generateThumbnail(session: sess, clip: clip) {
                    if Task.isCancelled { break }
                    let nsImg = NSImage(cgImage: cgImg, size: NSSize(width: cgImg.width, height: cgImg.height))
                    let vm = self
                    await MainActor.run {
                        vm?.thumbnails[clip.id] = nsImg
                    }
                }
            }
        }
    }

    private func pauseBackgroundDiscReads() -> (Task<Void, Never>?, Task<Void, Never>?) {
        let oldThumb = thumbnailTask
        oldThumb?.cancel()
        thumbnailTask = nil

        let oldPrev = previewTask
        previewCancelFlag?.cancel()
        oldPrev?.cancel()
        previewTask = nil
        if isPreparingPreview {
            isPreparingPreview = false
            previewProgress = 0
            previewStatusText = ""
        }
        return (oldThumb, oldPrev)
    }

    private func resumeThumbnailsIfIdle() {
        guard !isExporting && !isRunningUtilityExport && !isPreparingPreview,
              let sess = session else { return }
        startThumbnailGeneration(for: sess)
    }

    // MARK: - Native AVPlayer Clip Preview

    public func cancelPreviewLoading() {
        previewCancelFlag?.cancel()
        previewTask?.cancel()
        previewTask = nil
        isPreparingPreview = false
        previewProgress = 0
        previewStatusText = ""
    }

    public func loadPreview(for clip: HandycamClip) {
        guard let sess = session else { return }
        if isExporting || isRunningUtilityExport {
            previewError = "Wait for the active export to finish before loading a disc preview."
            return
        }
        if previewClipID == clip.id && previewPlayer != nil { return }

        let (oldThumb, oldPrev) = pauseBackgroundDiscReads()
        previewPlayer?.pause()
        previewClipID = clip.id
        previewError = nil

        if let cachedURL = previewTempFiles[clip.id], FileManager.default.fileExists(atPath: cachedURL.path) {
            previewPlayer = AVPlayer(url: cachedURL)
            isPreparingPreview = false
            resumeThumbnailsIfIdle()
            return
        }

        isPreparingPreview = true
        previewProgress = 0
        previewStatusText = "Reading \(clip.formattedSize) from disc…"
        previewPlayer = nil

        let flag = CancellationFlag()
        previewCancelFlag = flag

        let tmpURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("imx_preview_\(UUID().uuidString).mpg")

        let throttle = UIProgressThrottle()
        let onBytes: @Sendable (UInt64, UInt64) -> Void = { [weak self] done, total in
            guard throttle.shouldEmit(force: done >= total) else { return }
            let frac = min(1.0, Double(done) / Double(max(1, total)))
            let doneMB = Double(done) / (1024.0 * 1024.0)
            let totMB = Double(total) / (1024.0 * 1024.0)
            let vm = self
            Task { @MainActor in
                guard let vm, vm.previewClipID == clip.id, vm.isPreparingPreview else { return }
                vm.previewProgress = frac
                vm.previewStatusText = String(format: "Reading %.1f / %.1f MB…", doneMB, totMB)
            }
        }

        previewTask = Task.detached(priority: .userInitiated) { [weak self] in
            // Wait for any paused optical read to release the SCSI mutex cleanly
            _ = await oldThumb?.value
            _ = await oldPrev?.value
            if flag.isCancelled || Task.isCancelled { return }

            do {
                _ = try ClipExporter.exportClipToTempMPEG2(
                    session: sess,
                    clip: clip,
                    outputURL: tmpURL,
                    isCancelled: { flag.isCancelled || Task.isCancelled },
                    onProgress: onBytes
                )
                if flag.isCancelled || Task.isCancelled {
                    try? FileManager.default.removeItem(at: tmpURL)
                    return
                }
                let vm = self
                await MainActor.run {
                    guard let vm, vm.previewClipID == clip.id else {
                        try? FileManager.default.removeItem(at: tmpURL)
                        return
                    }
                    vm.previewTempFiles[clip.id] = tmpURL
                    vm.previewPlayer = AVPlayer(url: tmpURL)
                    vm.isPreparingPreview = false
                    vm.previewProgress = 1.0
                    vm.previewStatusText = ""
                    vm.resumeThumbnailsIfIdle()
                }
            } catch {
                try? FileManager.default.removeItem(at: tmpURL)
                let vm = self
                await MainActor.run {
                    guard let vm, vm.previewClipID == clip.id else { return }
                    vm.isPreparingPreview = false
                    vm.previewProgress = 0
                    vm.previewStatusText = ""
                    if !(error is ImageMixerError) || error.localizedDescription != ImageMixerError.cancelled.localizedDescription {
                        vm.previewError = error.localizedDescription
                    }
                    vm.resumeThumbnailsIfIdle()
                }
            }
        }
    }

    private func cleanupPreviewTempFiles() {
        for url in previewTempFiles.values {
            try? FileManager.default.removeItem(at: url)
        }
        previewTempFiles.removeAll()
    }

    // MARK: - Export Clips

    public func openExportSheet(singleClip: HandycamClip? = nil) {
        exportSingleClipOverride = singleClip
        exportError = nil
        lastExportedURLs = []
        exportProgress = nil
        showExportSheet = true
    }

    public func chooseDestinationAndStartExport() {
        let targets = clipsToExportInSheet
        guard !targets.isEmpty, let sess = session else { return }

        let panel = NSOpenPanel()
        panel.title = "Choose Export Folder"
        panel.prompt = "Export Here"
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.canCreateDirectories = true
        panel.allowsMultipleSelection = false

        guard panel.runModal() == .OK, let destDir = panel.url else { return }

        startExport(session: sess, clips: targets, destinationDirectory: destDir, options: exportOptions)
    }

    private func startExport(
        session sess: HandycamDiscSession,
        clips targets: [HandycamClip],
        destinationDirectory: URL,
        options: ExportOptions
    ) {
        // Dedicate 100% of the optical drive's sequential bandwidth to the export (zero laser-head contention!)
        let (oldThumb, oldPrev) = pauseBackgroundDiscReads()

        isExporting = true
        exportError = nil
        lastExportedURLs = []
        let flag = CancellationFlag()
        exportCancelFlag = flag

        let throttle = UIProgressThrottle()
        let onProgress: @Sendable (ExportProgress) -> Void = { [weak self] prog in
            guard throttle.shouldEmit(stage: prog.stage, clip: prog.currentClipIndex, force: prog.overallFraction >= 0.999) else { return }
            let vm = self
            Task { @MainActor in
                vm?.exportProgress = prog
            }
        }
        exportTask = Task.detached(priority: .userInitiated) { [weak self] in
            // Wait for any in-flight thumbnail/preview read to finish its single current SCSI command
            _ = await oldThumb?.value
            _ = await oldPrev?.value

            do {
                let urls = try await ClipExporter.exportClips(
                    session: sess,
                    clips: targets,
                    destinationDirectory: destinationDirectory,
                    options: options,
                    onProgress: onProgress,
                    isCancelled: { flag.isCancelled }
                )
                let vm = self
                await MainActor.run {
                    vm?.isExporting = false
                    vm?.lastExportedURLs = urls
                    vm?.statusMessage = "Exported \(urls.count) video file(s) to \(destinationDirectory.lastPathComponent)."
                    vm?.resumeThumbnailsIfIdle()
                }
            } catch {
                let vm = self
                await MainActor.run {
                    vm?.isExporting = false
                    vm?.exportError = error.localizedDescription
                    vm?.resumeThumbnailsIfIdle()
                }
            }
        }
    }

    public func cancelExport() {
        exportCancelFlag?.cancel()
        exportTask?.cancel()
    }

    // MARK: - Utility Exports (Raw .iso Disc Image & Virtual VIDEO_TS)

    public func saveRawDiscImage() {
        guard let sess = session, sess.sectorReader != nil else { return }
        let panel = NSSavePanel()
        panel.title = "Save Raw Disc Image (.iso)"
        panel.nameFieldStringValue = "\(sanitizedFilename(sess.sourceTitle)).iso"
        panel.canCreateDirectories = true
        guard panel.runModal() == .OK, let destURL = panel.url else { return }

        let (oldThumb, oldPrev) = pauseBackgroundDiscReads()
        isRunningUtilityExport = true
        utilityExportTitle = "Saving Raw Disc Image (.iso)…"
        utilityExportProgress = 0
        errorMessage = nil
        let flag = CancellationFlag()
        utilityCancelFlag = flag

        let throttle = UIProgressThrottle()
        let onDumpProgress: @Sendable (UInt64, UInt64) -> Void = { [weak self] done, total in
            guard throttle.shouldEmit(force: done >= total) else { return }
            let frac = Double(done) / Double(max(1, total))
            let vm = self
            Task { @MainActor in
                vm?.utilityExportProgress = frac
            }
        }
        Task.detached(priority: .userInitiated) { [weak self] in
            _ = await oldThumb?.value
            _ = await oldPrev?.value
            do {
                let result = try ClipExporter.exportDiscImage(
                    session: sess,
                    to: destURL,
                    onProgress: onDumpProgress,
                    isCancelled: { flag.isCancelled }
                )
                let vm = self
                await MainActor.run {
                    vm?.isRunningUtilityExport = false
                    let warn = result.unreadableSectors > 0 ? " (\(result.unreadableSectors) unreadable sector(s) zero-filled)" : ""
                    vm?.statusMessage = "Saved \(result.totalSectors) sectors to \(destURL.lastPathComponent)\(warn)."
                    NSWorkspace.shared.activateFileViewerSelecting([destURL])
                    vm?.resumeThumbnailsIfIdle()
                }
            } catch {
                let vm = self
                await MainActor.run {
                    vm?.isRunningUtilityExport = false
                    vm?.errorMessage = error.localizedDescription
                    vm?.resumeThumbnailsIfIdle()
                }
            }
        }
    }

    public func exportRawVirtualFiles() {
        guard let sess = session, sess.fileSystem != nil else { return }
        let panel = NSOpenPanel()
        panel.title = "Export Raw VIDEO_TS / DVD_RTAV Folder"
        panel.prompt = "Export Folder"
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.canCreateDirectories = true
        guard panel.runModal() == .OK, let destDir = panel.url else { return }

        let (oldThumb, oldPrev) = pauseBackgroundDiscReads()
        isRunningUtilityExport = true
        utilityExportTitle = "Copying virtual disc files…"
        utilityExportProgress = 0
        errorMessage = nil
        let flag = CancellationFlag()
        utilityCancelFlag = flag

        let throttle = UIProgressThrottle()
        let onVtsProgress: @Sendable (String, Double) -> Void = { [weak self] name, frac in
            guard throttle.shouldEmit(stage: name, force: frac >= 0.999) else { return }
            let vm = self
            Task { @MainActor in
                vm?.utilityExportTitle = "Copying \(name)…"
                vm?.utilityExportProgress = frac
            }
        }
        Task.detached(priority: .userInitiated) { [weak self] in
            _ = await oldThumb?.value
            _ = await oldPrev?.value
            do {
                let files = try ClipExporter.exportVirtualFiles(
                    session: sess,
                    to: destDir,
                    onProgress: onVtsProgress,
                    isCancelled: { flag.isCancelled }
                )
                let vm = self
                await MainActor.run {
                    vm?.isRunningUtilityExport = false
                    vm?.statusMessage = "Exported \(files.count) raw disc file(s) to \(destDir.lastPathComponent)."
                    NSWorkspace.shared.activateFileViewerSelecting(files.prefix(1).map { $0 })
                    vm?.resumeThumbnailsIfIdle()
                }
            } catch {
                let vm = self
                await MainActor.run {
                    vm?.isRunningUtilityExport = false
                    vm?.errorMessage = error.localizedDescription
                    vm?.resumeThumbnailsIfIdle()
                }
            }
        }
    }

    public func cancelUtilityExport() {
        utilityCancelFlag?.cancel()
    }

    private func sanitizedFilename(_ raw: String) -> String {
        let allowed = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "-_"))
        let cleaned = raw.unicodeScalars.map { allowed.contains($0) ? Character($0) : "_" }
        let str = String(cleaned)
        return str.isEmpty ? "Handycam_Disc" : str
    }
}

/// Thread-safe ~15 Hz throttle to prevent flooding the MainActor during high-rate sector streaming.
private final class UIProgressThrottle: @unchecked Sendable {
    private let lock = NSLock()
    private var lastTime: CFAbsoluteTime = 0
    private var lastStage = ""
    private var lastClip = -1

    func shouldEmit(stage: String = "", clip: Int = -1, force: Bool = false) -> Bool {
        lock.lock()
        defer { lock.unlock() }
        let now = CFAbsoluteTimeGetCurrent()
        if force || stage != lastStage || clip != lastClip || (now - lastTime) >= 0.065 {
            lastTime = now
            lastStage = stage
            lastClip = clip
            return true
        }
        return false
    }
}
