#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>

typedef int (__cdecl *PFN_Init)(void **);
typedef int (__cdecl *PFN_SearchDriveList)(char *, int, int *);
typedef int (__stdcall *PFN_dvrOpenEx)(LPCSTR, int, USHORT *);
typedef int (__stdcall *PFN_dvrClose)(USHORT);
typedef int (__stdcall *PFN_Cb)(const char *, const char *, int, void *);
typedef int (__cdecl *PFN_enumDevice)(PFN_Cb);

static int __stdcall MyCb(const char *a, const char *b, int c, void *d) {
    printf("  enumDevice CB: a='%s' b='%s' c=%d (0x%X) d=%p\n", a?a:"(null)", b?b:"(null)", c, c, d);
    return 1;
}

int main(void) {
    HMODULE hCompat, hPx, hCtrl, hPvi;
    char app[] = "C:\\Users\\speak\\.gemini\\antigravity\\scratch\\ImageMixerWin11\\app";
    SetDllDirectoryA(app);
    hCompat = LoadLibraryA("ImxCompat.dll");
    hPvi = LoadLibraryA("sonypvi2.dll");
    {
        PFN_dvrOpenEx pOpenEx = (PFN_dvrOpenEx)GetProcAddress(hPvi, "dvrOpenEx");
        PFN_dvrClose pClose = (PFN_dvrClose)GetProcAddress(hPvi, "dvrClose");
        USHORT h = 0xFFFF;
        int r0 = pOpenEx("F:", 0, &h);
        printf("dvrOpenEx(F:, 0) = 0x%08X h=%u\n", r0, h);
        if (r0 == 0) pClose(h);
        h = 0xFFFF;
        int r1 = pOpenEx("F:", 1, &h);
        printf("dvrOpenEx(F:, 1) = 0x%08X h=%u\n", r1, h);
        if (r1 == 0) pClose(h);
    }
    hPx = LoadLibraryA("PxDVDMRd.dll");
    {
        PFN_Init pInit = (PFN_Init)GetProcAddress(hPx, "InitDVDMultiReader");
        PFN_SearchDriveList pSDL = (PFN_SearchDriveList)GetProcAddress(hPx, "SearchDriveList");
        void *obj = NULL;
        char buf[512] = {0};
        int cnt = 0, i;
        pInit(&obj);
        int rc = pSDL(buf, sizeof(buf), &cnt);
        printf("SearchDriveList rc=%d cnt=%d raw: ", rc, cnt);
        for (i = 0; i < 32; i++) printf("%02X(%c) ", (unsigned char)buf[i], buf[i]>=32?buf[i]:'.');
        printf("\n");
    }
    hCtrl = LoadLibraryA("DVDRCTRL.dll");
    {
        PFN_enumDevice pEnum = (PFN_enumDevice)GetProcAddress(hCtrl, "enumDevice");
        printf("enumDevice fn=%p\n", pEnum);
        if (pEnum) {
            int r = pEnum(MyCb);
            printf("enumDevice -> %d (0x%X)\n", r, r);
        }
    }
    return 0;
}
