import SwiftUI
import AppKit
import ImageMixerCore

struct ExportSheetView: View {
    @ObservedObject var viewModel: AppViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        let targets = viewModel.clipsToExportInSheet
        let totalMB = Double(targets.reduce(0) { $0 + $1.totalBytes }) / (1024.0 * 1024.0)

        VStack(alignment: .leading, spacing: 16) {
            // Header
            HStack {
                Image(systemName: "square.and.arrow.up.circle.fill")
                    .font(.system(size: 28))
                    .foregroundStyle(.tint)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Export Handycam Video")
                        .font(.title3.weight(.semibold))
                    Text("\(targets.count) clip(s) • \(String(format: "%.2f MB", totalMB)) source MPEG-2")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }

            Divider()

            // Format selection
            VStack(alignment: .leading, spacing: 8) {
                Text("Output Format")
                    .font(.subheadline.weight(.medium))

                Picker("Format", selection: $viewModel.exportOptions.format) {
                    ForEach(ExportFormat.allCases) { fmt in
                        Text(fmt.rawValue).tag(fmt)
                    }
                }
                .labelsHidden()
                .pickerStyle(.radioGroup)
                .disabled(viewModel.isExporting)
            }

            // Deinterlacing options (for converted MP4 / HEVC / ProRes outputs)
            if viewModel.exportOptions.format != .losslessMPEG2 {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Deinterlacing (Recommended for DVD Handycam 480i / 576i)")
                        .font(.subheadline.weight(.medium))

                    Picker("Deinterlacing", selection: $viewModel.exportOptions.deinterlaceMode) {
                        ForEach(DeinterlaceMode.allCases) { mode in
                            Text(mode.rawValue).tag(mode)
                        }
                    }
                    .labelsHidden()
                    .disabled(viewModel.isExporting)
                }
            }

            // Options
            VStack(alignment: .leading, spacing: 10) {
                if targets.count > 1 {
                    Toggle("Combine all \(targets.count) clips into a single movie file", isOn: $viewModel.exportOptions.combineIntoSingleFile)
                        .disabled(viewModel.isExporting)

                    if viewModel.exportOptions.combineIntoSingleFile {
                        HStack {
                            Text("Filename:")
                                .foregroundStyle(.secondary)
                            TextField("Handycam_Export", text: $viewModel.exportOptions.combinedFileName)
                                .textFieldStyle(.roundedBorder)
                                .disabled(viewModel.isExporting)
                            Text(".\(viewModel.exportOptions.format.fileExtension)")
                                .foregroundStyle(.secondary)
                                .monospaced()
                        }
                        .padding(.leading, 22)
                    }
                }

                Toggle("Preserve Sony camcorder recording date & time (Finder + Photos metadata)", isOn: $viewModel.exportOptions.preserveRecordingDate)
                    .disabled(viewModel.isExporting)

                DisclosureGroup("Advanced Video & Stream Options") {
                    VStack(alignment: .leading, spacing: 8) {
                        if viewModel.exportOptions.format != .losslessMPEG2 && viewModel.exportOptions.deinterlaceMode != .off {
                            HStack {
                                Text("Field Order:")
                                    .foregroundStyle(.secondary)
                                Picker("Field Order", selection: $viewModel.exportOptions.fieldOrder) {
                                    ForEach(FieldOrder.allCases) { fo in
                                        Text(fo.rawValue).tag(fo)
                                    }
                                }
                                .labelsHidden()
                                .disabled(viewModel.isExporting)
                            }
                        }
                        Toggle("Rebase SCR / PTS / DTS timestamps to 00:00:00 (Recommended)", isOn: $viewModel.exportOptions.rebaseTimestamps)
                            .disabled(viewModel.isExporting)
                        if viewModel.exportOptions.format == .losslessMPEG2 {
                            Toggle("Strip DVD Navigation (PCI/DSI) packs", isOn: $viewModel.exportOptions.stripNavPacks)
                                .disabled(viewModel.isExporting)
                        }
                    }
                    .padding(.top, 6)
                }
                .font(.callout)
            }

            // Progress or Results
            if viewModel.isExporting, let prog = viewModel.exportProgress {
                let doneMB = Double(prog.bytesProcessed) / (1024.0 * 1024.0)
                let totalMB = Double(prog.bytesTotal) / (1024.0 * 1024.0)
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("\(prog.stage) — \(prog.currentClipTitle) (\(prog.currentClipIndex)/\(prog.totalClips))")
                            .font(.caption.weight(.medium))
                            .lineLimit(1)
                        Spacer()
                        Text("\(Int(prog.overallFraction * 100))%")
                            .font(.caption.monospacedDigit())
                            .foregroundStyle(.secondary)
                    }
                    ProgressView(value: prog.overallFraction, total: 1.0)
                        .progressViewStyle(.linear)
                    HStack {
                        Text(String(format: "%.1f / %.1f MB", doneMB, totalMB))
                            .font(.caption2.monospacedDigit())
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text("Clip \(Int(prog.clipFraction * 100))%")
                            .font(.caption2.monospacedDigit())
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(12)
                .background(Color.accentColor.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            } else if viewModel.isExporting {
                HStack(spacing: 10) {
                    ProgressView().controlSize(.small)
                    Text("Acquiring optical drive & starting export…").font(.caption)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.accentColor.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            if let err = viewModel.exportError {
                HStack(spacing: 8) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(.red)
                    Text(err)
                        .font(.caption)
                        .foregroundStyle(.red)
                }
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.red.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            if !viewModel.lastExportedURLs.isEmpty && !viewModel.isExporting {
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Export Complete!")
                            .font(.callout.weight(.semibold))
                        Text("Saved \(viewModel.lastExportedURLs.count) file(s) successfully.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button("Reveal in Finder") {
                        NSWorkspace.shared.activateFileViewerSelecting(viewModel.lastExportedURLs)
                    }
                    .buttonStyle(.bordered)
                }
                .padding(10)
                .background(Color.green.opacity(0.10))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            Divider()

            // Footer buttons
            HStack {
                if viewModel.isExporting {
                    Button("Cancel Export", role: .destructive) {
                        viewModel.cancelExport()
                    }
                } else {
                    Button("Close") {
                        dismiss()
                    }
                    .keyboardShortcut(.cancelAction)
                }

                Spacer()

                if !viewModel.isExporting {
                    Button {
                        viewModel.chooseDestinationAndStartExport()
                    } label: {
                        Label("Choose Folder & Export…", systemImage: "folder.badge.plus")
                    }
                    .buttonStyle(.borderedProminent)
                    .keyboardShortcut(.defaultAction)
                    .disabled(targets.isEmpty)
                }
            }
        }
        .padding(20)
        .frame(width: 540)
    }
}
