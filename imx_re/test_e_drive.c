#include <windows.h>
#include <winioctl.h>
#include <stdio.h>
#include <stddef.h>

#pragma pack(push, 1)
typedef struct _SCSI_PASS_THROUGH_DIRECT {
    USHORT Length;
    UCHAR ScsiStatus;
    UCHAR PathId;
    UCHAR TargetId;
    UCHAR Lun;
    UCHAR CdbLength;
    UCHAR SenseInfoLength;
    UCHAR DataIn;
    ULONG DataTransferLength;
    ULONG TimeOutValue;
    PVOID DataBuffer;
    ULONG SenseInfoOffset;
    UCHAR Cdb[16];
} SCSI_PASS_THROUGH_DIRECT;
typedef struct {
    SCSI_PASS_THROUGH_DIRECT spt;
    ULONG Filler;
    UCHAR SenseBuf[32];
} SPTD_WITH_SENSE;
#pragma pack(pop)
#define IOCTL_SCSI_PASS_THROUGH_DIRECT 0x4D014

int main(void) {
    SetDllDirectoryA("D:\\imx_re\\xp_extract\\Program Files\\PIXELA\\ImageMixer");
    AddDllDirectory(L"D:\\imx_re\\xp_extract\\WINDOWS\\system32");

    HANDLE h = CreateFileA("\\\\.\\E:", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    printf("CreateFile(\\\\.\\E:) = %p err=%lu\n", h, GetLastError());
    if (h != INVALID_HANDLE_VALUE) {
        UCHAR inq[96] = {0};
        SPTD_WITH_SENSE s = {0};
        s.spt.Length = sizeof(SCSI_PASS_THROUGH_DIRECT);
        s.spt.CdbLength = 6;
        s.spt.SenseInfoLength = 24;
        s.spt.DataIn = 1;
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

    HMODULE hSony = LoadLibraryA("D:\\imx_re\\xp_extract\\WINDOWS\\system32\\sonypvi2.dll");
    printf("sonypvi2=%p\n", hSony);
    if (hSony) {
        typedef int (__stdcall *PfnOpen)(const char*, int, USHORT*);
        typedef int (__stdcall *PfnClose)(USHORT);
        typedef int (__stdcall *PfnDevInfo)(USHORT, void*);
        typedef int (__stdcall *PfnStatus)(USHORT, void*);
        PfnOpen dvrOpenEx = (PfnOpen)GetProcAddress(hSony, "dvrOpenEx");
        PfnClose dvrClose = (PfnClose)GetProcAddress(hSony, "dvrClose");
        PfnDevInfo dvrGetDeviceInfo = (PfnDevInfo)GetProcAddress(hSony, "dvrGetDeviceInfo");
        PfnStatus dvrMediaStatus = (PfnStatus)GetProcAddress(hSony, "dvrMediaStatus");
        USHORT dh = 0;
        int r = dvrOpenEx("E:", 0, &dh);
        printf("dvrOpenEx('E:', 0) = 0x%X handle=%u\n", r, dh);
        if (r == 0) {
            UCHAR info[64] = {0}, st[32] = {0};
            int r2 = dvrGetDeviceInfo(dh, info);
            int r3 = dvrMediaStatus(dh, st);
            printf("  dvrGetDeviceInfo=0x%X (bytes: %02X %02X %02X %02X %.20s) dvrMediaStatus=0x%X\n",
                   r2, info[0], info[1], info[2], info[3], info+4, r3);
            dvrClose(dh);
        }
    }

    HMODULE hMr = LoadLibraryA("PxDVDMRd.dll");
    printf("PxDVDMRd=%p\n", hMr);
    if (hMr) {
        typedef int (__cdecl *PInit)(void**);
        typedef int (__cdecl *PRead)(void*, const char*);
        typedef int (__cdecl *PTerm)(void*);
        PInit initFn = (PInit)GetProcAddress(hMr, "InitDVDMultiReader");
        PRead readFn = (PRead)GetProcAddress(hMr, "ReadInfomationFile");
        PTerm termFn = (PTerm)GetProcAddress(hMr, "TermDVDMultiReader");
        void* obj = NULL;
        printf("InitDVDMultiReader=%d\n", initFn(&obj));
        if (obj) {
            printf("ReadInfomationFile('E:')=0x%X\n", readFn(obj, "E:"));
            termFn(obj);
        }
    }
    return 0;
}
