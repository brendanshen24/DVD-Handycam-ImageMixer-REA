import SwiftUI
import UniformTypeIdentifiers
import ImageMixerCore

struct ContentView: View {
    @ObservedObject var viewModel: AppViewModel
    @State private var isDropTargeted = false

    var body: some View {
        NavigationSplitView {
            sidebarView
                .navigationSplitViewColumnWidth(min: 250, ideal: 275, max: 330)
        } detail: {
            HSplitView {
                mainContentPane
                    .frame(minWidth: 480, maxWidth: .infinity, maxHeight: .infinity)

                if viewModel.showInspector && viewModel.session != nil {
                    ClipPreviewPlayer(viewModel: viewModel)
                }
            }
        }
        .toolbar {
            ToolbarItemGroup(placement: .navigation) {
                Button {
                    viewModel.refreshDrives()
                } label: {
                    Label("Refresh Drives", systemImage: "arrow.clockwise")
                }
                .help("Scan for connected Sony DVD Handycams & USB optical drives (⌘R)")
            }

            ToolbarItemGroup(placement: .primaryAction) {
                if let sess = viewModel.session {
                    Picker("View Mode", selection: $viewModel.viewMode) {
                        Image(systemName: "list.bullet").tag(ClipViewMode.list)
                        Image(systemName: "square.grid.2x2").tag(ClipViewMode.grid)
                    }
                    .pickerStyle(.segmented)
                    .help("Switch between List and Thumbnail Grid view")

                    Menu {
                        if sess.sectorReader != nil {
                            Button {
                                viewModel.saveRawDiscImage()
                            } label: {
                                Label("Save Raw Disc Image (.iso)…", systemImage: "opticaldisc")
                            }
                        }
                        if sess.fileSystem != nil {
                            Button {
                                viewModel.exportRawVirtualFiles()
                            } label: {
                                Label("Export Raw VIDEO_TS / DVD_RTAV…", systemImage: "folder.badge.plus")
                            }
                        }
                        Divider()
                        Button {
                            viewModel.showDiagnosticsSheet = true
                        } label: {
                            Label("Disc Diagnostics & Hex Viewer…", systemImage: "info.circle")
                        }
                    } label: {
                        Label("Disc Tools", systemImage: "ellipsis.circle")
                    }

                    Button {
                        viewModel.showInspector.toggle()
                    } label: {
                        Label("Toggle Preview", systemImage: "sidebar.right")
                    }
                    .help("Show or hide clip preview inspector")

                    Button {
                        viewModel.openExportSheet()
                    } label: {
                        Label("Export Selected", systemImage: "square.and.arrow.up")
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(viewModel.selectedClipIDs.isEmpty)
                }
            }
        }
        .sheet(isPresented: $viewModel.showExportSheet) {
            ExportSheetView(viewModel: viewModel)
        }
        .sheet(isPresented: $viewModel.showDiagnosticsSheet) {
            if let sess = viewModel.session {
                DiagnosticsView(session: sess)
            }
        }
        .onDrop(of: [.fileURL], isTargeted: $isDropTargeted) { providers in
            handleDrop(providers)
        }
    }

    // MARK: - Sidebar

    private var sidebarView: some View {
        List {
            Section("Connected Optical Drives") {
                if viewModel.drives.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Label("No Optical Drive Detected", systemImage: "opticaldisc")
                            .font(.callout.weight(.medium))
                            .foregroundStyle(.secondary)
                        Text("Connect your Sony DVD Handycam via USB or attach an external USB DVD drive, then click Refresh.")
                            .font(.caption)
                            .foregroundStyle(.tertiary)
                    }
                    .padding(.vertical, 6)
                } else {
                    ForEach(viewModel.drives) { drive in
                        driveRow(drive)
                    }
                }
            }

            Section("Open From Disk") {
                Button {
                    viewModel.presentOpenImagePanel()
                } label: {
                    Label("Open Disc Image (.iso / .img)…", systemImage: "doc.zipper")
                }
                .buttonStyle(.plain)
                .padding(.vertical, 2)

                Button {
                    viewModel.presentOpenFolderPanel()
                } label: {
                    Label("Open VIDEO_TS / DVD_RTAV…", systemImage: "folder")
                }
                .buttonStyle(.plain)
                .padding(.vertical, 2)
            }

            Section("Unfinalized Disc Tip") {
                VStack(alignment: .leading, spacing: 6) {
                    Label("When macOS says \"not readable\"", systemImage: "exclamationmark.circle")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.orange)
                    Text("Unfinalized 8cm DVDs don't have a finalized UDF/ISO table yet. If macOS pops up an alert, always click **Ignore** (never Initialize!), then click **Load Disc** above.")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 4)
            }
        }
        .listStyle(.sidebar)
    }

    @ViewBuilder
    private func driveRow(_ drive: OpticalDriveInfo) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: drive.isSonyHandycam ? "video.fill" : "opticaldisc.fill")
                    .font(.title3)
                    .foregroundStyle(drive.isSonyHandycam ? Color.accentColor : Color.secondary)

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 4) {
                        Text(drive.displayName)
                            .font(.callout.weight(.semibold))
                            .lineLimit(2)
                    }
                    if !drive.subtitle.isEmpty {
                        Text(drive.subtitle)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                    HStack(spacing: 6) {
                        Circle()
                            .fill(drive.hasMedia ? Color.green : Color.gray.opacity(0.5))
                            .frame(width: 7, height: 7)
                        Text(drive.hasMedia ? "Disc Ready" : "No Disc Inserted")
                            .font(.caption2)
                            .foregroundStyle(drive.hasMedia ? .primary : .secondary)
                    }
                }
            }

            HStack(spacing: 6) {
                Button("Load Disc") {
                    viewModel.loadDrive(drive, allowRawRecoveryScan: false)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.small)
                .disabled(viewModel.isLoadingDisc)

                Button("Deep Scan") {
                    viewModel.loadDrive(drive, allowRawRecoveryScan: true)
                }
                .buttonStyle(.bordered)
                .controlSize(.small)
                .disabled(viewModel.isLoadingDisc)
                .help("Scan raw disc sectors for MPEG-2 streams if TmpFS/IFO metadata is damaged")

                Spacer()

                Button {
                    viewModel.ejectDrive(drive)
                } label: {
                    Image(systemName: "eject.fill")
                }
                .buttonStyle(.borderless)
                .controlSize(.small)
                .help("Eject disc")
            }
        }
        .padding(.vertical, 4)
    }

    // MARK: - Main Content Pane

    private var mainContentPane: some View {
        VStack(spacing: 0) {
            // Banners (errors / utility export progress)
            if let err = viewModel.errorMessage {
                HStack(spacing: 8) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(.red)
                    Text(err)
                        .font(.callout)
                        .textSelection(.enabled)
                    Spacer()
                    Button("Dismiss") { viewModel.errorMessage = nil }
                        .buttonStyle(.borderless)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color.red.opacity(0.10))
                Divider()
            }

            if viewModel.isRunningUtilityExport {
                HStack(spacing: 12) {
                    ProgressView(value: viewModel.utilityExportProgress, total: 1.0)
                        .frame(width: 180)
                    Text(viewModel.utilityExportTitle)
                        .font(.caption)
                    Spacer()
                    Text("\(Int(viewModel.utilityExportProgress * 100))%")
                        .font(.caption.monospacedDigit())
                    Button("Cancel") { viewModel.cancelUtilityExport() }
                        .controlSize(.small)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.accentColor.opacity(0.08))
                Divider()
            }

            if viewModel.isLoadingDisc {
                VStack(spacing: 14) {
                    ProgressView()
                        .controlSize(.large)
                    Text(viewModel.loadingMessage)
                        .font(.headline)
                    Text("Acquiring optical transport and parsing Sony TmpFS / DVD metadata…")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let sess = viewModel.session {
                loadedSessionView(sess)
            } else {
                emptyDropWelcomeView
            }
        }
        .overlay {
            if isDropTargeted {
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.accentColor, style: StrokeStyle(lineWidth: 3, dash: [8]))
                    .background(Color.accentColor.opacity(0.08))
                    .padding(10)
            }
        }
    }

    private var emptyDropWelcomeView: some View {
        VStack(spacing: 20) {
            Image(systemName: "opticaldisc")
                .font(.system(size: 56))
                .foregroundStyle(.tint)

            VStack(spacing: 6) {
                Text("ImageMixer for Sony DVD Handycam")
                    .font(.title2.weight(.semibold))
                Text("Export video clips directly from unfinalized 8cm DVD-R, DVD-RW, and DVD+RW camcorder discs on macOS — no finalizing required.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: 460)
            }

            HStack(spacing: 12) {
                Button {
                    viewModel.presentOpenImagePanel()
                } label: {
                    Label("Open Disc Image (.iso)…", systemImage: "opticaldisc")
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)

                Button {
                    viewModel.presentOpenFolderPanel()
                } label: {
                    Label("Open VIDEO_TS / DVD_RTAV…", systemImage: "folder")
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
            }

            VStack(alignment: .leading, spacing: 6) {
                featureBullet("Reads unfinalized Sony TmpFS v1/v2 & multi-track DVD-R via direct macOS IOKit SCSI")
                featureBullet("Supports DVD-Video (Video Mode), DVD-VR (VR Mode), and Deep MPEG-2 Recovery")
                featureBullet("Exports lossless .mpg or native Apple hardware-encoded .mp4 / ProRes .mov")
                featureBullet("Preserves original Sony Handycam recording date & time in Finder and Apple Photos")
            }
            .padding(14)
            .background(Color(nsColor: .controlBackgroundColor))
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text("Tip: Drag and drop any .iso, .img, or VIDEO_TS folder onto this window.")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    @ViewBuilder
    private func featureBullet(_ text: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.green)
                .font(.caption)
            Text(text)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    @ViewBuilder
    private func loadedSessionView(_ sess: HandycamDiscSession) -> some View {
        // Session summary header
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 8) {
                    Text(sess.sourceTitle)
                        .font(.headline)
                    Text(sess.format.badgeText)
                        .font(.caption2.weight(.semibold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(formatColor(sess.format).opacity(0.16))
                        .foregroundStyle(formatColor(sess.format))
                        .clipShape(Capsule())
                }
                Text("\(sess.clips.count) clip(s) • Total duration \(formatDuration(viewModel.totalDiscDurationSeconds))")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button("Select All") { viewModel.selectAllClips() }
                .buttonStyle(.borderless)
                .font(.caption)
            Text("•").foregroundStyle(.tertiary)
            Button("Select None") { viewModel.deselectAllClips() }
                .buttonStyle(.borderless)
                .font(.caption)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(Color(nsColor: .controlBackgroundColor))

        Divider()

        // Clips List or Grid
        if viewModel.viewMode == .list {
            ScrollView {
                LazyVStack(spacing: 1) {
                    ForEach(sess.clips) { clip in
                        clipListRow(clip)
                        Divider().padding(.leading, 14)
                    }
                }
            }
            .background(Color(nsColor: .textBackgroundColor))
        } else {
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 205, maximum: 245), spacing: 14)], spacing: 14) {
                    ForEach(sess.clips) { clip in
                        clipGridCard(clip)
                    }
                }
                .padding(14)
            }
            .background(Color(nsColor: .textBackgroundColor))
        }

        Divider()

        // Bottom status & export bar
        HStack {
            if let status = viewModel.statusMessage {
                Text(status)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            Spacer()
            let selMB = Double(viewModel.totalSelectedBytes) / (1024.0 * 1024.0)
            Text("\(viewModel.selectedClipIDs.count) of \(sess.clips.count) selected (\(String(format: "%.2f MB", selMB)))")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)

            Button {
                viewModel.openExportSheet()
            } label: {
                Label("Export Selected…", systemImage: "square.and.arrow.up")
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.regular)
            .disabled(viewModel.selectedClipIDs.isEmpty)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(Color(nsColor: .windowBackgroundColor))
    }

    @ViewBuilder
    private func clipListRow(_ clip: HandycamClip) -> some View {
        let isFocused = viewModel.focusedClipID == clip.id
        let isSelected = viewModel.selectedClipIDs.contains(clip.id)

        HStack(spacing: 12) {
            Button {
                viewModel.toggleSelection(for: clip)
            } label: {
                Image(systemName: isSelected ? "checkmark.square.fill" : "square")
                    .font(.title3)
                    .foregroundStyle(isSelected ? Color.accentColor : Color.secondary)
            }
            .buttonStyle(.plain)

            // Thumbnail
            ZStack(alignment: .bottomTrailing) {
                if let img = viewModel.thumbnails[clip.id] {
                    Image(nsImage: img)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } else {
                    ZStack {
                        Color.black.opacity(0.85)
                        Image(systemName: "film")
                            .foregroundStyle(.white.opacity(0.5))
                    }
                }

                Text(clip.timecodeString)
                    .font(.system(size: 9, weight: .semibold, design: .monospaced))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 4)
                    .padding(.vertical, 1)
                    .background(Color.black.opacity(0.72))
                    .clipShape(RoundedRectangle(cornerRadius: 3))
                    .padding(3)
            }
            .frame(width: 96, height: 64)
            .clipShape(RoundedRectangle(cornerRadius: 6))

            // Details
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(clip.title)
                        .font(.callout.weight(.semibold))
                    if clip.isStillImage {
                        Text("STILL")
                            .font(.caption2.weight(.bold))
                            .padding(.horizontal, 5)
                            .padding(.vertical, 1)
                            .background(Color.purple.opacity(0.2))
                            .clipShape(Capsule())
                    }
                }
                Text(clip.formattedDate)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                HStack(spacing: 10) {
                    Label("\(clip.video.resolutionText) \(clip.video.standard) \(clip.video.aspectRatio)", systemImage: "tv")
                    Label(clip.audio.summary, systemImage: "waveform")
                }
                .font(.caption2)
                .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(clip.formattedSize)
                    .font(.callout.monospacedDigit())
                Text(clip.vtsNumber > 0 ? String(format: "VTS_%02d • Ch %d", clip.vtsNumber, clip.chapterNumber) : "Ch \(clip.chapterNumber)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(isFocused ? Color.accentColor.opacity(0.14) : Color.clear)
        .contentShape(Rectangle())
        .onTapGesture {
            viewModel.focusClip(clip)
        }
    }

    @ViewBuilder
    private func clipGridCard(_ clip: HandycamClip) -> some View {
        let isFocused = viewModel.focusedClipID == clip.id
        let isSelected = viewModel.selectedClipIDs.contains(clip.id)

        VStack(alignment: .leading, spacing: 6) {
            ZStack(alignment: .topLeading) {
                ZStack(alignment: .bottomTrailing) {
                    if let img = viewModel.thumbnails[clip.id] {
                        Image(nsImage: img)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } else {
                        ZStack {
                            Color.black.opacity(0.85)
                            Image(systemName: "film")
                                .font(.title2)
                                .foregroundStyle(.white.opacity(0.45))
                        }
                    }

                    Text(clip.timecodeString)
                        .font(.system(size: 10, weight: .semibold, design: .monospaced))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(Color.black.opacity(0.75))
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                        .padding(6)
                }
                .frame(height: 126)
                .clipped()

                Button {
                    viewModel.toggleSelection(for: clip)
                } label: {
                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                        .font(.title3)
                        .foregroundStyle(isSelected ? Color.accentColor : Color.white)
                        .shadow(radius: 2)
                        .padding(6)
                }
                .buttonStyle(.plain)
            }
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 2) {
                Text(clip.title)
                    .font(.callout.weight(.semibold))
                    .lineLimit(1)
                Text(clip.formattedDate)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                HStack {
                    Text("\(clip.video.resolutionText) \(clip.video.aspectRatio)")
                    Spacer()
                    Text(clip.formattedSize)
                        .monospacedDigit()
                }
                .font(.caption2)
                .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 4)
            .padding(.bottom, 4)
        }
        .padding(6)
        .background(isFocused ? Color.accentColor.opacity(0.15) : Color(nsColor: .controlBackgroundColor))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(isFocused ? Color.accentColor : Color.secondary.opacity(0.2), lineWidth: isFocused ? 2 : 1)
        )
        .onTapGesture {
            viewModel.focusClip(clip)
        }
    }

    private func handleDrop(_ providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }
        provider.loadItem(forTypeIdentifier: UTType.fileURL.identifier, options: nil) { item, _ in
            guard let data = item as? Data,
                  let url = URL(dataRepresentation: data, relativeTo: nil)
            else { return }
            Task { @MainActor in
                viewModel.openURL(url)
            }
        }
        return true
    }

    private func formatColor(_ format: DiscFormat) -> Color {
        switch format {
        case .unfinalizedDVDVideo: return .orange
        case .finalizedDVDVideo:   return .blue
        case .dvdVR:               return .purple
        case .rawRecovery:         return .red
        case .unknown:             return .gray
        }
    }

    private func formatDuration(_ secs: Double) -> String {
        let total = Int(secs.rounded())
        let h = total / 3600
        let m = (total % 3600) / 60
        let s = total % 60
        if h > 0 {
            return String(format: "%d:%02d:%02d", h, m, s)
        }
        return String(format: "%02d:%02d", m, s)
    }
}
