import SwiftUI
import ImageMixerCore

struct DiagnosticsView: View {
    let session: HandycamDiscSession
    @Environment(\.dismiss) private var dismiss

    @State private var selectedTab = 0
    @State private var sectorInput = "0x2C0"
    @State private var hexDumpText = "Enter a sector LBA (e.g. 0x2C0, 0x300, 0x10, 256) and click Read Sector."
    @State private var hexError: String?

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Disc Diagnostics & Sector Inspector")
                        .font(.title3.weight(.semibold))
                    Text("\(session.sourceTitle) — \(session.format.rawValue)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Button("Done") { dismiss() }
                    .keyboardShortcut(.cancelAction)
            }
            .padding()

            Divider()

            TabView(selection: $selectedTab) {
                summaryTab
                    .tabItem { Label("Summary & Tracks", systemImage: "opticaldisc") }
                    .tag(0)

                virtualFilesTab
                    .tabItem { Label("Virtual Files (\(session.diagnostics.virtualFiles.count))", systemImage: "folder") }
                    .tag(1)

                hexViewerTab
                    .tabItem { Label("Raw Sector Hex", systemImage: "doc.text.magnifyingglass") }
                    .tag(2)
            }
            .padding()
        }
        .frame(width: 760, height: 540)
    }

    private var summaryTab: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                let d = session.diagnostics

                GroupBox("Source & Optical Drive") {
                    Grid(alignment: .leading, horizontalSpacing: 14, verticalSpacing: 6) {
                        row("Source", d.sourceDescription)
                        if !d.scsiVendor.isEmpty || !d.scsiProduct.isEmpty {
                            row("SCSI Inquiry", "\(d.scsiVendor) \(d.scsiProduct) (Rev \(d.scsiRevision))")
                        }
                        if let ms = d.mediaStatus {
                            row("Disc Status", "\(ms.statusDescription) (code=\(ms.discStatusCode), session=\(ms.lastSessionState), erasable=\(ms.erasable ? "Yes" : "No"))")
                            row("Track Range", "\(ms.firstTrack) .. \(ms.lastTrack)  •  Total Recorded Sectors: \(ms.totalSectors)")
                        }
                        if let ver = d.tmpFSVersion {
                            row("Sony TmpFS", String(format: "v0x%04X  •  Anchor LBA: %@  •  VMGI LBA: %@",
                                                     ver,
                                                     d.tmpFSAnchorLBA.map { String(format: "0x%X", $0) } ?? "direct",
                                                     d.tmpFSVmgiLBA.map { String(format: "0x%X", $0) } ?? "-"))
                        }
                    }
                    .font(.callout)
                    .padding(6)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                if !d.tracks.isEmpty {
                    GroupBox("SCSI Track Table (READ TRACK INFORMATION)") {
                        VStack(alignment: .leading, spacing: 4) {
                            ForEach(d.tracks) { t in
                                Text(String(
                                    format: "Track %02d (Ses %d): Start=0x%06X  Size=%u  LRA=%@  NWA=%@%@",
                                    t.trackNumber,
                                    t.sessionNumber,
                                    t.trackStartAddress,
                                    t.trackSize,
                                    t.lraValid ? String(format: "0x%06X", t.lastRecordedAddress) : "n/a",
                                    t.nwaValid ? String(format: "0x%06X", t.nextWritableAddress) : "n/a",
                                    t.isBlank ? " [BLANK]" : ""
                                ))
                                .font(.system(.caption, design: .monospaced))
                                .textSelection(.enabled)
                            }
                        }
                        .padding(6)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }

                GroupBox("Parser Log") {
                    VStack(alignment: .leading, spacing: 4) {
                        if d.notes.isEmpty {
                            Text("No diagnostic notes.").foregroundStyle(.secondary)
                        } else {
                            ForEach(Array(d.notes.enumerated()), id: \.offset) { _, note in
                                Text("• \(note)")
                                    .font(.system(.caption, design: .monospaced))
                                    .textSelection(.enabled)
                            }
                        }
                    }
                    .padding(6)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        }
    }

    private var virtualFilesTab: some View {
        List(session.diagnostics.virtualFiles) { vf in
            HStack {
                Image(systemName: vf.isDirectory ? "folder.fill" : "doc.fill")
                    .foregroundStyle(vf.isDirectory ? .blue : .secondary)
                Text(vf.path)
                    .font(.system(.callout, design: .monospaced))
                Spacer()
                if !vf.isDirectory {
                    Text(String(format: "LBA 0x%06X", vf.startLBA))
                        .font(.system(.caption, design: .monospaced))
                        .foregroundStyle(.secondary)
                        .frame(width: 96, alignment: .trailing)
                    Text(ByteCountFormatter.string(fromByteCount: Int64(vf.sizeBytes), countStyle: .file))
                        .font(.caption.monospacedDigit())
                        .frame(width: 80, alignment: .trailing)
                }
            }
        }
    }

    private var hexViewerTab: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Sector LBA:")
                TextField("0x2C0", text: $sectorInput)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 140)
                    .onSubmit { readHexSector() }

                Button("Read Sector") { readHexSector() }
                    .buttonStyle(.borderedProminent)
                    .disabled(session.sectorReader == nil)

                Spacer()

                Group {
                    Button("0x10 (ISO)") { sectorInput = "0x10"; readHexSector() }
                    Button("0x100 (UDF)") { sectorInput = "0x100"; readHexSector() }
                    Button("0x2C0 (TmpFS)") { sectorInput = "0x2C0"; readHexSector() }
                    Button("0x300 (VMGI)") { sectorInput = "0x300"; readHexSector() }
                }
                .buttonStyle(.bordered)
                .controlSize(.small)
                .disabled(session.sectorReader == nil)
            }

            if let err = hexError {
                Text(err)
                    .font(.caption)
                    .foregroundStyle(.red)
            }

            ScrollView([.vertical, .horizontal]) {
                Text(hexDumpText)
                    .font(.system(size: 11, design: .monospaced))
                    .textSelection(.enabled)
                    .padding(8)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(Color(nsColor: .textBackgroundColor))
            .clipShape(RoundedRectangle(cornerRadius: 6))
            .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.secondary.opacity(0.25)))
        }
    }

    private func readHexSector() {
        hexError = nil
        guard let reader = session.sectorReader else {
            hexError = "Raw sector reading is only available for live optical drives and disc image files."
            return
        }
        let cleaned = sectorInput.trimmingCharacters(in: .whitespacesAndNewlines)
        let lbaValue: UInt32?
        if cleaned.lowercased().hasPrefix("0x") {
            lbaValue = UInt32(cleaned.dropFirst(2), radix: 16)
        } else {
            lbaValue = UInt32(cleaned, radix: 10)
        }
        guard let lba = lbaValue else {
            hexError = "Invalid LBA. Enter decimal (e.g. 704) or hex (e.g. 0x2C0)."
            return
        }
        do {
            let data = try reader.readSector(lba: lba)
            hexDumpText = formatHexDump(data, lba: lba)
        } catch {
            hexError = error.localizedDescription
        }
    }

    private func formatHexDump(_ data: Data, lba: UInt32) -> String {
        var lines: [String] = [String(format: "Sector LBA 0x%06X (%u) — %d bytes", lba, lba, data.count), ""]
        let bytes = [UInt8](data)
        for row in stride(from: 0, to: bytes.count, by: 16) {
            let end = min(row + 16, bytes.count)
            var hexPart = ""
            var asciiPart = ""
            for i in row..<end {
                hexPart += String(format: "%02X ", bytes[i])
                if i - row == 7 { hexPart += " " }
                let b = bytes[i]
                asciiPart += (b >= 32 && b <= 126) ? String(UnicodeScalar(b)) : "."
            }
            let paddedHex = hexPart.count < 50 ? hexPart + String(repeating: " ", count: 50 - hexPart.count) : hexPart
            lines.append("\(String(format: "%04X", row)): \(paddedHex) |\(asciiPart)|")
        }
        return lines.joined(separator: "\n")
    }

    @ViewBuilder
    private func row(_ label: String, _ value: String) -> some View {
        GridRow {
            Text(label)
                .foregroundStyle(.secondary)
                .frame(width: 110, alignment: .leading)
            Text(value)
                .textSelection(.enabled)
        }
    }
}
