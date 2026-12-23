#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <winioctl.h>
#include <ntddscsi.h>
#include <stddef.h>
#include <stdio.h>

typedef int (__cdecl *PFN_Init)(void **);
typedef int (__cdecl *PFN_ReadInfo)(void *, const char *, void *, void *);
typedef int (__cdecl *PFN_SearchDriveList)(char *, int, int *);
typedef struct { SCSI_PASS_THROUGH_DIRECT s; ULONG pad; BYTE sense[32]; } SPTD_B;

static void ScsiCmd(HANDLE h, BYTE *cdb, BYTE cdbLen, BYTE *buf, DWORD len, const char *name) {
    SPTD_B q; DWORD ret = 0; BOOL ok; DWORD i;
    memset(&q, 0, sizeof(q)); memset(buf, 0, len);
    q.s.Length = sizeof(SCSI_PASS_THROUGH_DIRECT); q.s.CdbLength = cdbLen;
    q.s.SenseInfoLength = 32; q.s.SenseInfoOffset = offsetof(SPTD_B, sense);
    q.s.DataIn = len ? SCSI_IOCTL_DATA_IN : SCSI_IOCTL_DATA_UNSPECIFIED;
    q.s.DataTransferLength = len; q.s.DataBuffer = buf; q.s.TimeOutValue = 10;
    memcpy(q.s.Cdb, cdb, cdbLen);
    ok = DeviceIoControl(h, IOCTL_SCSI_PASS_THROUGH_DIRECT, &q, sizeof(q), &q, sizeof(q), &ret, NULL);
    printf("%-16s ok=%d err=%lu scsi=%02X sense=%02X/%02X/%02X: ",
           name, ok, GetLastError(), q.s.ScsiStatus, q.sense[2]&0xF, q.sense[12], q.sense[13]);
    for (i = 0; i < (len > 40 ? 40 : len); i++) printf("%02X", buf[i]);
    printf("\n");
}

int main(void) {
    HANDLE h = CreateFileA("\\\\.\\F:", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    if (h != INVALID_HANDLE_VALUE) {
        BYTE b[256];
        BYTE rti1[10] = {0x52, 0x01, 0,0,0,1, 0, 0, 64, 0}; // track 1
        BYTE rti2[10] = {0x52, 0x01, 0,0,0,2, 0, 0, 64, 0}; // track 2
        BYTE rfc[10]  = {0x23, 0,0,0,0,0,0, 0, 64, 0};
        ScsiCmd(h, rti1, 10, b, 64, "READ_TRACK_1");
        ScsiCmd(h, rti2, 10, b, 64, "READ_TRACK_2");
        ScsiCmd(h, rfc,  10, b, 64, "READ_FMT_CAP");
        // Scan LBAs where Track 1/DVD_RTAV or UDF Anchor might be
        {
            DWORD test_lbas[] = {256, 512, 640, 768, 1024, 2048, 0x110, 0x120, 0x200, 0x300, 0x400, 0x600};
            int i;
            for (i = 0; i < 12; i++) {
                DWORD lba = test_lbas[i];
                BYTE c28[10] = {0x28, 0, (BYTE)(lba>>24),(BYTE)(lba>>16),(BYTE)(lba>>8),(BYTE)lba, 0, 0, 1, 0};
                BYTE sec[2048]; SPTD_B q; DWORD ret = 0; BOOL ok;
                memset(&q, 0, sizeof(q)); memset(sec, 0, sizeof(sec));
                q.s.Length = sizeof(SCSI_PASS_THROUGH_DIRECT); q.s.CdbLength = 10;
                q.s.SenseInfoLength = 32; q.s.SenseInfoOffset = offsetof(SPTD_B, sense);
                q.s.DataIn = SCSI_IOCTL_DATA_IN; q.s.DataTransferLength = 2048; q.s.DataBuffer = sec; q.s.TimeOutValue = 10;
                memcpy(q.s.Cdb, c28, 10);
                ok = DeviceIoControl(h, IOCTL_SCSI_PASS_THROUGH_DIRECT, &q, sizeof(q), &q, sizeof(q), &ret, NULL);
                if (ok && q.s.ScsiStatus == 0) {
                    int nz = 0, k; for (k = 0; k < 2048; k++) if (sec[k]) { nz = 1; break; }
                    printf("  LBA 0x%X (%lu): nonzero=%d %02X%02X%02X%02X\n", lba, lba, nz, sec[0], sec[1], sec[2], sec[3]);
                } else {
                    printf("  LBA 0x%X (%lu): fail scsi=%02X sense=%02X/%02X/%02X\n",
                           lba, lba, q.s.ScsiStatus, q.sense[2]&0xF, q.sense[12], q.sense[13]);
                }
            }
        }
        CloseHandle(h);
    }
    return 0;
}
