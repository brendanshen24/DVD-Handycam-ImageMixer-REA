#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <winioctl.h>
#include <ntddscsi.h>
#include <stddef.h>
#include <stdio.h>

typedef struct { SCSI_PASS_THROUGH_DIRECT s; ULONG pad; BYTE sense[32]; } SPTD_B;
typedef int (__stdcall *PFN_dvrOpenEx)(LPCSTR, int, USHORT *);
typedef int (__stdcall *PFN_dvrClose)(USHORT);
typedef int (__stdcall *PFN_dvrRead)(USHORT, DWORD, DWORD, BYTE *, DWORD, DWORD);

static int ReadLba(HANDLE h, DWORD lba, BYTE *sec) {
    SPTD_B q; DWORD ret = 0; BOOL ok;
    memset(&q, 0, sizeof(q)); memset(sec, 0, 2048);
    q.s.Length = sizeof(SCSI_PASS_THROUGH_DIRECT); q.s.CdbLength = 10;
    q.s.SenseInfoLength = 32; q.s.SenseInfoOffset = offsetof(SPTD_B, sense);
    q.s.DataIn = SCSI_IOCTL_DATA_IN; q.s.DataTransferLength = 2048; q.s.DataBuffer = sec; q.s.TimeOutValue = 10;
    q.s.Cdb[0] = 0x28;
    q.s.Cdb[2] = (BYTE)(lba >> 24); q.s.Cdb[3] = (BYTE)(lba >> 16);
    q.s.Cdb[4] = (BYTE)(lba >> 8);  q.s.Cdb[5] = (BYTE)lba;
    q.s.Cdb[8] = 1;
    ok = DeviceIoControl(h, IOCTL_SCSI_PASS_THROUGH_DIRECT, &q, sizeof(q), &q, sizeof(q), &ret, NULL);
    return (ok && q.s.ScsiStatus == 0);
}

int main(void) {
    HANDLE h = CreateFileA("\\\\.\\F:", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    BYTE sec[2048];
    DWORD lba;
    if (h == INVALID_HANDLE_VALUE) { printf("open err=%lu\n", GetLastError()); return 1; }
    printf("Scanning LBAs 0..1100 for non-zero headers:\n");
    for (lba = 0; lba < 1100; lba++) {
        if (ReadLba(h, lba, sec)) {
            int i, nz = 0;
            for (i = 0; i < 2048; i++) if (sec[i]) { nz = 1; break; }
            if (nz) {
                WORD tag = *(WORD *)sec;
                printf("  LBA 0x%04lX (%4lu): tag=0x%04X head=%02X%02X%02X%02X '%c%c%c%c%c%c%c%c'\n",
                       lba, lba, tag, sec[0], sec[1], sec[2], sec[3],
                       (sec[0]>=32&&sec[0]<127)?sec[0]:'.', (sec[1]>=32&&sec[1]<127)?sec[1]:'.',
                       (sec[2]>=32&&sec[2]<127)?sec[2]:'.', (sec[3]>=32&&sec[3]<127)?sec[3]:'.',
                       (sec[4]>=32&&sec[4]<127)?sec[4]:'.', (sec[5]>=32&&sec[5]<127)?sec[5]:'.',
                       (sec[6]>=32&&sec[6]<127)?sec[6]:'.', (sec[7]>=32&&sec[7]<127)?sec[7]:'.');
                if (lba > 300 && lba < 760 && (tag == 0)) {
                    // skip printing too many consecutive blocks
                }
            }
        }
    }
    CloseHandle(h);
    return 0;
}
