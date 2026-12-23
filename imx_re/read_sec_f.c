#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <winioctl.h>
#include <ntddscsi.h>
#include <stddef.h>
#include <stdio.h>

typedef struct { SCSI_PASS_THROUGH_DIRECT s; ULONG pad; BYTE sense[32]; } SPTD_B;
static int ReadSec(HANDLE h, DWORD lba, BYTE *buf) {
    SPTD_B q; DWORD ret = 0; BOOL ok;
    memset(&q, 0, sizeof(q)); memset(buf, 0, 2048);
    q.s.Length = sizeof(SCSI_PASS_THROUGH_DIRECT);
    q.s.CdbLength = 10; q.s.SenseInfoLength = 32; q.s.SenseInfoOffset = offsetof(SPTD_B, sense);
    q.s.DataIn = SCSI_IOCTL_DATA_IN; q.s.DataTransferLength = 2048; q.s.DataBuffer = buf; q.s.TimeOutValue = 10;
    q.s.Cdb[0] = 0x28;
    q.s.Cdb[2] = (BYTE)(lba >> 24); q.s.Cdb[3] = (BYTE)(lba >> 16);
    q.s.Cdb[4] = (BYTE)(lba >> 8);  q.s.Cdb[5] = (BYTE)lba;
    q.s.Cdb[8] = 1;
    ok = DeviceIoControl(h, IOCTL_SCSI_PASS_THROUGH_DIRECT, &q, sizeof(q), &q, sizeof(q), &ret, NULL);
    if (!ok || q.s.ScsiStatus != 0) {
        printf("  LBA %lu fail ok=%d err=%lu scsi=%02X sense=%02X/%02X/%02X\n",
               lba, ok, GetLastError(), q.s.ScsiStatus, q.sense[2]&0xF, q.sense[12], q.sense[13]);
        return 0;
    }
    return 1;
}
int main(void) {
    HANDLE h = CreateFileA("\\\\.\\F:", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    DWORD lbas[] = {0, 16, 17, 18, 19, 32, 256, 257, 272};
    BYTE buf[2048];
    int i, j;
    printf("h=%p\n", h);
    if (h == INVALID_HANDLE_VALUE) return 1;
    for (i = 0; i < 9; i++) {
        if (ReadSec(h, lbas[i], buf)) {
            printf("  LBA %lu OK: %02X %02X %02X %02X %02X %02X '",
                   lbas[i], buf[0], buf[1], buf[2], buf[3], buf[4], buf[5]);
            for (j = 0; j < 32; j++) putchar((buf[j]>=32 && buf[j]<127) ? buf[j] : '.');
            printf("'\n");
        }
    }
    CloseHandle(h);
    return 0;
}
