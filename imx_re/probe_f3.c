#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>

typedef int (__cdecl *PFN_Init)(void **);
typedef int (__cdecl *PFN_ReadInfo)(const char *, void *, void *);
typedef int (__cdecl *PFN_ReadInfoEx)(const char *, void *, int);
typedef int (__cdecl *PFN_GetDevInfo)(void *, void *);
typedef int (__cdecl *PFN_GetMediaFmt)(void *, void *);
typedef int (__cdecl *PFN_TestUnit)(void *);
typedef int (__cdecl *PFN_OpenDrive)(const char *, void **);

int main(void) {
    char app[] = "C:\\Users\\speak\\.gemini\\antigravity\\scratch\\ImageMixerWin11\\app";
    HMODULE hCompat, hPx, hDvc;
    SetDllDirectoryA(app);
    hCompat = LoadLibraryA("ImxCompat.dll");
    hPx = LoadLibraryA("PxDVDMRd.dll");
    printf("PxDVDMRd exports check:\n");
    {
        PFN_Init pInit = (PFN_Init)GetProcAddress(hPx, "InitDVDMultiReader");
        PFN_TestUnit pTur = (PFN_TestUnit)GetProcAddress(hPx, "TestUnitReady");
        PFN_GetDevInfo pGdi = (PFN_GetDevInfo)GetProcAddress(hPx, "GetDeviceInfo");
        PFN_GetMediaFmt pGmf = (PFN_GetMediaFmt)GetProcAddress(hPx, "GetMediaFormat");
        FARPROC pOpen = GetProcAddress(hPx, "OpenDrive");
        FARPROC pClose = GetProcAddress(hPx, "CloseDrive");
        FARPROC pRead = GetProcAddress(hPx, "ReadInfomationFile");
        void *obj = NULL;
        printf("Init=%p Open=%p Close=%p Read=%p TUR=%p GDI=%p GMF=%p\n",
               pInit, pOpen, pClose, pRead, pTur, pGdi, pGmf);
        // Check ReadInfomationFile on F: without debugger timing:
        DWORD t0 = GetTickCount();
        pInit(&obj);
        printf("Init -> obj=%p (%lums)\n", obj, GetTickCount() - t0);
    }
    return 0;
}
