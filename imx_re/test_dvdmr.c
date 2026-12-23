#include <windows.h>
#include <stdio.h>

typedef int (__cdecl *fn_InitDVD)(void);
typedef int (__cdecl *fn_Search)(char* buf, int len);
typedef int (__cdecl *fn_SearchList)(char* buf, int len, int* count);
typedef void* (__cdecl *fn_OpenDev)(const char* name);

typedef int (*fn_dvd_init)(void);
typedef int (*fn_dvd_enum)(void* cb);

int __cdecl my_enum_cb(const char* devName, const char* desc, int a, int b) {
    printf("  DVDRCTRL enum cb: a=%p b=%p str=%s\n", (void*)devName, (void*)desc, devName ? devName : "(null)");
    return 1;
}

int main() {
    SetDllDirectoryA("C:\\Program Files (x86)\\PIXELA\\ImageMixer");
    HMODULE hMR = LoadLibraryA("PxDVDMRd.dll");
    printf("PxDVDMRd=%p\n", hMR);
    fn_InitDVD initMR = (fn_InitDVD)GetProcAddress(hMR, "InitDVDMultiReader");
    fn_Search sDev = (fn_Search)GetProcAddress(hMR, "SearchDevice");
    fn_SearchList sList = (fn_SearchList)GetProcAddress(hMR, "SearchDriveList");
    fn_OpenDev openDev = (fn_OpenDev)GetProcAddress(hMR, "OpenDevice");
    printf("InitDVDMultiReader=%p -> ret=%d\n", initMR, initMR ? initMR() : -1);
    char buf[512] = {0};
    if (sDev) {
        int r = sDev(buf, sizeof(buf));
        printf("SearchDevice -> ret=%d (0x%x) buf='%s'\n", r, r, buf);
    }
    if (sList) {
        int cnt = 0;
        memset(buf, 0, sizeof(buf));
        int r = sList(buf, sizeof(buf), &cnt);
        printf("SearchDriveList -> ret=%d cnt=%d drives=", r, cnt);
        char* p = buf;
        for (int i=0; i<cnt && *p; i++) { printf("[%s] ", p); p += strlen(p)+1; }
        printf("\n");
    }
    HMODULE hDC = LoadLibraryA("DVDRCTRL.dll");
    fn_dvd_init dinit = (fn_dvd_init)GetProcAddress(hDC, "initializeModule");
    fn_dvd_enum denum = (fn_dvd_enum)GetProcAddress(hDC, "enumDevice");
    printf("DVDRCTRL=%p initializeModule=%p enumDevice=%p\n", hDC, dinit, denum);
    return 0;
}
