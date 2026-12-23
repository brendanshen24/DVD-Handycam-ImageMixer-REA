import SwiftUI
import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    var viewModel: AppViewModel?

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)

        // Support launching from CLI or tests with `--open <path>`
        let args = CommandLine.arguments
        if let idx = args.firstIndex(of: "--open"), idx + 1 < args.count {
            let path = args[idx + 1]
            let url = URL(fileURLWithPath: path)
            Task { @MainActor in
                try? await Task.sleep(nanoseconds: 150_000_000)
                self.viewModel?.openURL(url)
            }
        }
    }

    func application(_ application: NSApplication, open urls: [URL]) {
        guard let first = urls.first else { return }
        Task { @MainActor in
            self.viewModel?.openURL(first)
        }
    }

    func applicationWillTerminate(_ notification: Notification) {
        Task { @MainActor in
            self.viewModel?.cleanup()
        }
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        true
    }
}

@main
struct ImageMixerMacApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @StateObject private var viewModel = AppViewModel()

    var body: some Scene {
        WindowGroup("ImageMixer for Sony DVD Handycam") {
            ContentView(viewModel: viewModel)
                .frame(minWidth: 960, minHeight: 620)
                .onAppear {
                    appDelegate.viewModel = viewModel
                }
        }
        .defaultSize(width: 1180, height: 740)
        .commands {
            CommandGroup(replacing: .newItem) {
                Button("Open Disc Image (.iso / .img)…") {
                    viewModel.presentOpenImagePanel()
                }
                .keyboardShortcut("o", modifiers: [.command])

                Button("Open VIDEO_TS / DVD_RTAV Folder…") {
                    viewModel.presentOpenFolderPanel()
                }
                .keyboardShortcut("o", modifiers: [.command, .shift])

                Divider()

                Button("Export Selected Clips…") {
                    viewModel.openExportSheet()
                }
                .keyboardShortcut("e", modifiers: [.command])
                .disabled(viewModel.selectedClipIDs.isEmpty)

                Button("Save Raw Disc Image (.iso)…") {
                    viewModel.saveRawDiscImage()
                }
                .disabled(viewModel.session?.sectorReader == nil)

                Button("Export Raw VIDEO_TS / DVD_RTAV…") {
                    viewModel.exportRawVirtualFiles()
                }
                .disabled(viewModel.session?.fileSystem == nil)
            }

            CommandMenu("Disc") {
                Button("Refresh Optical Drives") {
                    viewModel.refreshDrives()
                }
                .keyboardShortcut("r", modifiers: [.command])

                Divider()

                Button("Disc Diagnostics & Sector Hex Viewer…") {
                    viewModel.showDiagnosticsSheet = true
                }
                .keyboardShortcut("i", modifiers: [.command])
                .disabled(viewModel.session == nil)

                Button("Close Current Disc") {
                    viewModel.closeCurrentSession()
                }
                .disabled(viewModel.session == nil)
            }
        }
    }
}
