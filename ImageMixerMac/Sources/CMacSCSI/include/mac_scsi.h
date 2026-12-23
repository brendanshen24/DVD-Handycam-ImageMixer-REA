#ifndef MAC_SCSI_H
#define MAC_SCSI_H

#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

#define MAC_SCSI_MAX_DEVICES 16

typedef struct {
    uint64_t registryEntryID;
    char     vendor[16];
    char     product[32];
    char     revision[16];
    char     bsdName[64];       /* e.g. "disk4" if IOMedia exists, else "" */
    char     mountPath[512];    /* e.g. "/Volumes/SONY_DVD" if mounted, else "" */
    uint16_t usbVendorID;       /* e.g. 0x054C for Sony */
    uint16_t usbProductID;      /* e.g. 0x00C1 for DDX-A1000 */
    bool     isSonyHandycam;
    bool     hasMedia;
    bool     exclusiveAvailable;
} MacSCSIDeviceInfo;

typedef struct {
    int32_t  ioReturn;          /* kern_return_t / IOReturn */
    uint8_t  serviceResponse;   /* SCSIServiceResponse */
    uint8_t  taskStatus;        /* SCSITaskStatus (0 = GOOD, 2 = CHECK CONDITION) */
    uint8_t  senseKey;
    uint8_t  asc;
    uint8_t  ascq;
    uint64_t bytesTransferred;
} MacSCSICommandResult;

typedef struct MacSCSISession MacSCSISession;

/* Enumerate all MMC/optical drives visible to macOS IOKit. Returns count written. */
int mac_scsi_list_devices(MacSCSIDeviceInfo *outDevices, int maxDevices);

/* Open a session for a specific IORegistry entry ID.
   If attemptUnmount is true and the drive has a mounted volume blocking exclusive access,
   attempts a clean DiskArbitration unmount before ObtainExclusiveAccess. */
MacSCSISession *mac_scsi_open(uint64_t registryEntryID, bool attemptUnmount, int32_t *outError);

/* Close session and release exclusive access cleanly. */
void mac_scsi_close(MacSCSISession *session);

/* Query whether this session holds exclusive SCSITask access. */
bool mac_scsi_has_exclusive(MacSCSISession *session);

/* Non-exclusive MMCDeviceInterface helpers (work even without exclusive access). */
bool mac_scsi_inquiry(MacSCSISession *session, uint8_t *outBuf, uint32_t bufLen, MacSCSICommandResult *outRes);
bool mac_scsi_test_unit_ready(MacSCSISession *session, MacSCSICommandResult *outRes);
bool mac_scsi_read_disc_info(MacSCSISession *session, uint8_t *outBuf, uint16_t bufLen, MacSCSICommandResult *outRes);
bool mac_scsi_read_track_info(MacSCSISession *session, uint8_t addrType, uint32_t trackOrLba,
                              uint8_t *outBuf, uint16_t bufLen, MacSCSICommandResult *outRes);

/* Execute an arbitrary SCSI CDB (DATA_IN or NO_DATA) via SCSITaskDeviceInterface (requires exclusive access). */
bool mac_scsi_exec_cdb_in(MacSCSISession *session,
                          const uint8_t *cdb, uint8_t cdbLen,
                          uint8_t *outBuf, uint32_t bufLen,
                          uint32_t timeoutMs,
                          MacSCSICommandResult *outRes);

/* Read 2048-byte DVD/CD sectors via SCSI READ(10) (0x28), with automatic Unit Attention / Becoming Ready retries. */
bool mac_scsi_read_sectors(MacSCSISession *session,
                           uint32_t startLBA, uint16_t sectorCount,
                           uint8_t *outBuf,
                           MacSCSICommandResult *outRes);

/* Eject media (START STOP UNIT 0x1B LoEj=1, Start=0) or tray open. */
bool mac_scsi_eject(MacSCSISession *session, MacSCSICommandResult *outRes);

/* Cleanly unmount a BSD disk name (e.g. "disk4") via DiskArbitration so raw SCSI exclusive access can proceed. */
bool mac_scsi_unmount_bsd_disk(const char *bsdName, int timeoutSeconds);

/* Callback notification handle for optical drive plug/unplug events. */
typedef void (*MacSCSIChangeCallback)(void *context);
typedef struct MacSCSIMonitor MacSCSIMonitor;

MacSCSIMonitor *mac_scsi_monitor_start(MacSCSIChangeCallback callback, void *context);
void mac_scsi_monitor_stop(MacSCSIMonitor *monitor);

#ifdef __cplusplus
}
#endif

#endif /* MAC_SCSI_H */
