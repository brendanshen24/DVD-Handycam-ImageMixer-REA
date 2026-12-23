import SwiftUI
import AVKit
import ImageMixerCore

struct ClipPreviewPlayer: View {
    @ObservedObject var viewModel: AppViewModel

    var body: some View {
        VStack(spacing: 0) {
            if let clip = viewModel.focusedClip {
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(clip.title)
                            .font(.headline)
                        Text(clip.formattedDate)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text(clip.discFormat.badgeText)
                        .font(.caption2.weight(.semibold))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(badgeColor(for: clip.discFormat).opacity(0.16))
                        .foregroundStyle(badgeColor(for: clip.discFormat))
                        .clipShape(Capsule())
                }
                .padding()

                Divider()

                // Video preview area
                ZStack {
                    Color.black
                    if let player = viewModel.previewPlayer, viewModel.previewClipID == clip.id {
                        VideoPlayer(player: player)
                    } else if viewModel.isPreparingPreview && viewModel.previewClipID == clip.id {
                        VStack(spacing: 10) {
                            ProgressView(value: viewModel.previewProgress, total: 1.0)
                                .progressViewStyle(.linear)
                                .frame(width: 180)
                                .tint(.white)
                            Text(viewModel.previewStatusText.isEmpty ? "Reading MPEG-2 stream from disc…" : viewModel.previewStatusText)
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.85))
                            Button("Cancel Preview") {
                                viewModel.cancelPreviewLoading()
                            }
                            .buttonStyle(.bordered)
                            .controlSize(.small)
                        }
                        .padding()
                    } else if let err = viewModel.previewError {
                        VStack(spacing: 8) {
                            Image(systemName: "exclamationmark.triangle")
                                .font(.title2)
                                .foregroundStyle(.yellow)
                            Text("Preview unavailable")
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(.white)
                            Text(err)
                                .font(.caption2)
                                .foregroundStyle(.white.opacity(0.75))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                            Button("Try Again") {
                                viewModel.loadPreview(for: clip)
                            }
                            .buttonStyle(.bordered)
                            .controlSize(.small)
                        }
                    } else {
                        ZStack {
                            if let thumb = viewModel.thumbnails[clip.id] {
                                Image(nsImage: thumb)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .opacity(0.85)
                            }
                            Button {
                                viewModel.loadPreview(for: clip)
                            } label: {
                                Label("Load Video Preview (\(clip.formattedSize))", systemImage: "play.fill")
                                    .font(.callout.weight(.semibold))
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(.ultraThinMaterial)
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                            .disabled(viewModel.isExporting || viewModel.isRunningUtilityExport)
                        }
                    }
                }
                .frame(height: 220)

                Divider()

                // Metadata details matching classic ImageMixer columns
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Clip Information")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.secondary)

                        Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 8) {
                            metaRow("Date / Time", clip.formattedDate)
                            metaRow("Length", clip.timecodeString)
                            metaRow("Image Size", "\(clip.video.resolutionText) (\(clip.video.standard) \(clip.video.aspectRatio))")
                            metaRow("Frame Rate", String(format: "%.2f fps • %@", clip.video.frameRate, clip.video.codec))
                            metaRow("Audio", clip.audio.summary)
                            metaRow("Data Size", "\(clip.formattedSize) (\(clip.totalSectors) sectors)")
                            metaRow("Track Info", clip.vtsNumber > 0
                                    ? String(format: "VTS_%02d • Title %d • Ch %d", clip.vtsNumber, clip.titleNumber, clip.chapterNumber)
                                    : "Program \(clip.titleNumber) • Chapter \(clip.chapterNumber)")
                        }
                        .font(.callout)

                        Divider()
                            .padding(.vertical, 4)

                        // Quick actions
                        VStack(spacing: 8) {
                            Button {
                                viewModel.openExportSheet(singleClip: clip)
                            } label: {
                                Label("Export This Clip…", systemImage: "square.and.arrow.up")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .controlSize(.large)

                            let isSelected = viewModel.selectedClipIDs.contains(clip.id)
                            Button {
                                viewModel.toggleSelection(for: clip)
                            } label: {
                                Label(
                                    isSelected ? "Selected for Batch Export" : "Include in Batch Export",
                                    systemImage: isSelected ? "checkmark.circle.fill" : "circle"
                                )
                                .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.bordered)
                        }
                    }
                    .padding()
                }
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "film")
                        .font(.system(size: 36))
                        .foregroundStyle(.tertiary)
                    Text("No Clip Selected")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    Text("Select any Handycam clip to preview video playback and inspect its recording metadata.")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .frame(minWidth: 300, idealWidth: 330, maxWidth: 380)
        .background(Color(nsColor: .windowBackgroundColor))
    }

    @ViewBuilder
    private func metaRow(_ label: String, _ value: String) -> some View {
        GridRow {
            Text(label)
                .foregroundStyle(.secondary)
                .frame(width: 82, alignment: .leading)
            Text(value)
                .textSelection(.enabled)
        }
    }

    private func badgeColor(for format: DiscFormat) -> Color {
        switch format {
        case .unfinalizedDVDVideo: return .orange
        case .finalizedDVDVideo:   return .blue
        case .dvdVR:               return .purple
        case .rawRecovery:         return .red
        case .unknown:             return .gray
        }
    }
}
