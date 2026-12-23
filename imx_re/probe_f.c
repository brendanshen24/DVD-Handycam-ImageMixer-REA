#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <winioctl.h>
#include <ntddscsi.h>
#include <stddef.h>
#include <stdio.h>

typedef int (__cdecl *PFN_InitDVDMultiReader)(void **);
typedef int (__cdecl *PFN_SearchDriveList)(char *, int, int *);
typedef int (__cdecl *PFN_SearchDevice)(char *, int, int *);
typedef int (__cdecl *PFN_TermDVDMultiReader)(void *);

typedef int (__stdcall *PFN_dvrOpenEx)(LPCSTR, int, USHORT *);
typedef int (__stdcall *PFN_dvrOpen)(LPCSTR, USHORT *);
typedef int (__stdcall *PFN_dvrClose)(USHORT);
typedef int (__stdcall *PFN_dvrMediaStatus)(USHORT, BYTE *);
typedef int (__stdcall *PFN_dvrGetDeviceInfo)(USHORT, BYTE *);

typedef int (__stdcall *PFN_EnumCb)(const char *, const char *, int, void *);
typedef int (__cdecl *PFN_enumDevice)(void *);

typedef struct { SCSI_PASS_THROUGH_DIRECT s; ULONG pad; BYTE sense[32]; } SPTD_B;

static void SendScsi(HANDLE h, BYTE *cdb, BYTE cdbLen, BYTE *buf, DWORD bufLen, const char *label) {
    SPTD_B q;
    DWORD ret = 0;
    BOOL ok;
    memset(&q, 0, sizeof(q));
    memset(buf, 0, bufLen);
    q.s.Length = sizeof(SCSI_PASS_THROUGH_DIRECT);
    q.s.CdbLength = cdbLen;
    q.s.SenseInfoLength = 32;
    q.s.SenseInfoOffset = offsetof(SPTD_B, sense);
    q.s.DataIn = bufLen ? SCSI_IOCTL_DATA_IN : SCSI_IOCTL_DATA_UNSPECIFIED;
    q.s.DataTransferLength = bufLen;
    q.s.DataBuffer = buf;
    q.s.TimeOutValue = 10;
    memcpy(q.s.Cdb, cdb, cdbLen);
    ok = DeviceIoControl(h, IOCTL_SCSI_PASS_THROUGH_DIRECT, &q, sizeof(q), &q, sizeof(q), &ret, NULL);
    printf("  SCSI %-14s ok=%d err=%lu scsi=%02X sense=%02X/%02X/%02X ret=%lu data=",
           label, ok, GetLastError(), q.s.ScsiStatus, q.sense[2]&0xF, q.sense[12], q.sense[13], ret);
    { DWORD i; for (i = 0; i < (bufLen > 36 ? 36 : bufLen); i++) printf("%02X", buf[i]); }
    printf("\n");
}

int main(void) {
    HMODULE hCompat, hPvi, hPx;
    char app[] = "C:\\Users\\speak\\.gemini\\antigravity\\scratch\\ImageMixerWin11\\app";
    SetDllDirectoryA(app);
    hCompat = LoadLibraryA("ImxCompat.dll");
    printf("ImxCompat=%p\n", hCompat);

    {
        HANDLE h = CreateFileA("\\\\.\\F:", GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
        printf("CreateFile(\\\\.\\F:, RW) = %p err=%lu\n", h, GetLastError());
        if (h != INVALID_HANDLE_VALUE) {
            BYTE b[256];
            BYTE c0[6] = {0x00,0,0,0,0,0};
            BYTE c12[6] = {0x12,0,0,0,64,0};
            BYTE c46[10] = {0x46,0,0,0,0,0,0,0,64,0};
            BYTE c51[10] = {0x51,0,0,0,0,0,0,0,64,0};
            BYTE c25[10] = {0x25,0,0,0,0,0,0,0,0,0};
            BYTE c43[10] = {0x43,0,0,0,0,0,0,0,64,0};
            SendScsi(h, c0, 6, b, 0, "TUR");
            SendScsi(h, c12, 6, b, 64, "INQUIRY");
            printf("    INQ str: '%.8s' '%.16s' '%.4s'\n", b+8, b+16, b+32);
            SendScsi(h, c46, 10, b, 64, "GET_CONFIG");
            SendScsi(h, c51, 10, b, 64, "READ_DISC_INFO");
            SendScsi(h, c43, 10, b, 64, "READ_TOC");
            SendScsi(h, c25, 10, b, 8, "READ_CAP");
            CloseHandle(h);
        }
    }

    hPvi = LoadLibraryA("sonypvi2.dll");
    printf("sonypvi2=%p\n", hPvi);
    if (hPvi) {
        PFN_dvrOpen pOpen = (PFN_dvrOpen)GetProcAddress(hPvi, "dvrOpen");
        PFN_dvrOpenEx pOpenEx = (PFN_dvrOpenEx)GetProcAddress(hPvi, "dvrOpenEx");
        PFN_dvrClose pClose = (PFN_dvrClose)GetProcAddress(hPvi, "dvrClose");
        PFN_dvrMediaStatus pMed = (PFN_dvrMediaStatus)GetProcAddress(hPvi, "dvrMediaStatus");
        PFN_dvrGetDeviceInfo pDev = (PFN_dvrGetDeviceInfo)GetProcAddress(hPvi, "dvrGetDeviceInfo");
        const char *names[] = {"F:", "F:\\", "\\\\.\\F:", "Ddx00", "E:"};
        int i;
        for (i = 0; i < 5; i++) {
            USHORT dh = 0xFFFF;
            int r = pOpenEx ? pOpenEx(names[i], 0, &dh) : (pOpen ? pOpen(names[i], &dh) : -1);
            printf("dvrOpenEx(%s,0) -> 0x%08X h=%u\n", names[i], r, dh);
            if (r == 0) {
                BYTE di[128] = {0}, ms[64] = {0};
                int r2 = pDev ? pDev(dh, di) : -1;
                int r3 = pMed ? pMed(dh, ms) : -1;
                int j;
                printf("  dvrGetDeviceInfo -> 0x%08X: ", r2);
                for (j = 0; j < 44; j++) printf("%02X", di[j]);
                printf(" ('%.8s' '%.16s')\n  dvrMediaStatus   -> 0x%08X: ", di+4, di+12, r3);
                for (j = 0; j < 20; j++) printf("%02X", ms[j]);
                printf("\n");
                if (pClose) pClose(dh);
            }
        }
    }

    hPx = LoadLibraryA("PxDVDMRd.dll");
    printf("PxDVDMRd=%p\n", hPx);
    if (hPx) {
        PFN_InitDVDMultiReader pInit = (PFN_InitDVDMultiReader)GetProcAddress(hPx, "InitDVDMultiReader");
        PFN_SearchDriveList pSDL = (PFN_SearchDriveList)GetProcAddress(hPx, "SearchDriveList");
        PFN_SearchDevice pSD = (PFN_SearchDevice)GetProcAddress(hPx, "SearchDevice");
        void *obj = NULL;
        char b1[512] = {0}, b2[512] = {0};
        int c1 = 0, c2 = 0, r1, r2;
        if (pInit) printf("InitDVDMultiReader -> %d obj=%p\n", pInit(&obj), obj);
        if (pSDL) {
            r1 = pSDL(b1, sizeof(b1), &c1);
            printf("SearchDriveList -> %d cnt=%d str='%s'\n", r1, c1, b1);
        }
        if (pSD) {
            r2 = pSD(b2, sizeof(b2), &c2);
            printf("SearchDevice    -> %d cnt=%d str='%s'\n", r2, c2, b2);
        }
    }
    return 0;
}
