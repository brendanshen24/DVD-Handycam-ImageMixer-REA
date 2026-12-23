import Foundation
import CMacSCSI

/// Discovers connected USB Sony DVD Handycams & optical drives via macOS IOKit and monitors hot-plug changes.
public final class OpticalDriveManager: @unchecked Sendable {
    private var monitor: OpaquePointer?
    private let onChangeHandler: (@Sendable () -> Void)?

    public init(onChange: (@Sendable () -> Void)? = nil) {
        self.onChangeHandler = onChange
    }

    deinit {
        stopMonitoring()
    }

    public static func discoverDrives() -> [OpticalDriveInfo] {
        var raw = [MacSCSIDeviceInfo](repeating: MacSCSIDeviceInfo(), count: Int(MAC_SCSI_MAX_DEVICES))
        let count = Int(raw.withUnsafeMutableBufferPointer { ptr in
            mac_scsi_list_devices(ptr.baseAddress, Int32(MAC_SCSI_MAX_DEVICES))
        })
        guard count > 0 else { return [] }

        return (0..<count).map { idx in
            let d = raw[idx]
            let vendor = withUnsafeBytes(of: d.vendor) { String(cString: $0.bindMemory(to: CChar.self).baseAddress!) }
            let product = withUnsafeBytes(of: d.product) { String(cString: $0.bindMemory(to: CChar.self).baseAddress!) }
            let revision = withUnsafeBytes(of: d.revision) { String(cString: $0.bindMemory(to: CChar.self).baseAddress!) }
            let bsdName = withUnsafeBytes(of: d.bsdName) { String(cString: $0.bindMemory(to: CChar.self).baseAddress!) }
            let mountPath = withUnsafeBytes(of: d.mountPath) { String(cString: $0.bindMemory(to: CChar.self).baseAddress!) }
            return OpticalDriveInfo(
                id: d.registryEntryID,
                vendor: vendor,
                product: product,
                revision: revision,
                bsdName: bsdName,
                mountPath: mountPath,
                usbVendorID: d.usbVendorID,
                usbProductID: d.usbProductID,
                isSonyHandycam: d.isSonyHandycam,
                hasMedia: d.hasMedia,
                exclusiveAvailable: d.exclusiveAvailable
            )
        }
    }

    public static func unmountDisk(bsdName: String, timeoutSeconds: Int = 5) -> Bool {
        bsdName.withCString { ptr in
            mac_scsi_unmount_bsd_disk(ptr, Int32(timeoutSeconds))
        }
    }

    public func startMonitoring() {
        guard monitor == nil else { return }
        let unmanaged = Unmanaged.passUnretained(self).toOpaque()
        monitor = mac_scsi_monitor_start({ ctx in
            guard let ctx = ctx else { return }
            let mgr = Unmanaged<OpticalDriveManager>.fromOpaque(ctx).takeUnretainedValue()
            mgr.onChangeHandler?()
        }, unmanaged)
    }

    public func stopMonitoring() {
        if let mon = monitor {
            mac_scsi_monitor_stop(mon)
            monitor = nil
        }
    }
}
