#include <windows.h>
#include <ntddscsi.h>
#include <stdio.h>

typedef struct {
    SCSI_PASS_THROUGH_DIRECT spt;
    ULONG Filler;
    UCHAR SenseBuf[32];
} SPTD_WITH_SENSE;

int main(void) {
    HANDLE h = CreateFileA("\\\\.\\E:", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    printf("h=%p err=%lu sizeof(SPTD)=%zu\n", h, GetLastError(), sizeof(SCSI_PASS_THROUGH_DIRECT));
    if (h != INVALID_HANDLE_VALUE) {
        UCHAR inq[96] = {0};
        SPTD_WITH_SENSE s = {0};
        s.spt.Length = sizeof(SCSI_PASS_THROUGH_DIRECT);
        s.spt.CdbLength = 6;
        s.spt.SenseInfoLength = sizeof(s.SenseBuf);
        s.spt.DataIn = SCSI_IOCTL_DATA_IN;
        s.spt.DataTransferLength = sizeof(inq);
        s.spt.TimeOutValue = 5;
        s.spt.DataBuffer = inq;
        s.spt.SenseInfoOffset = offsetof(SPTD_WITH_SENSE, SenseBuf);
        s.spt.Cdb[0] = 0x12;
        s.spt.Cdb[4] = sizeof(inq);
        DWORD br = 0;
        BOOL ok = DeviceIoControl(h, IOCTL_SCSI_PASS_THROUGH_DIRECT, &s, sizeof(s), &s, sizeof(s), &br, NULL);
        printf("SPTI INQUIRY ok=%d err=%lu scsiStat=%u type=%u vendor='%.8s' prod='%.16s'\n",
               ok, GetLastError(), s.spt.ScsiStatus, inq[0] & 0x1F, inq + 8, inq + 16);
        CloseHandle(h);
    }
    return 0;
}
