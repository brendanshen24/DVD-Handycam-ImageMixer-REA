#include <windows.h>
#include <stdio.h>

typedef int (__cdecl *fn_InitDVD)(void** handle);
typedef int (__cdecl *fn_TermDVD)(void* handle);
typedef int (__cdecl *fn_Search)(char* buf, int len);
typedef int (__cdecl *fn_SearchList)(char* buf, int len, int* count);
typedef int (__cdecl *fn_dvd_init)(void);
typedef int (__cdecl *fn_dvd_enum)(void* cb);

int __cdecl my_enum_cb(const char* devName, const char* desc, int a, int b) {
    printf("  DVDRCTRL cb: str1=%s a=%d b=%d\n", devName ? devName : "(null)", a, b);
    return 1;
}

int main() {
    setvbuf(stdout, NULL, _IONBF, 0);
    SetDllDirectoryA("C:\\Program Files (x86)\\PIXELA\\ImageMixer");
    HMODULE hMR = LoadLibraryA("PxDVDMRd.dll");
    fn_InitDVD initMR = (fn_InitDVD)GetProcAddress(hMR, "InitDVDMultiReader");
    fn_TermDVD termMR = (fn_TermDVD)GetProcAddress(hMR, "TermDVDMultiReader");
    fn_Search sDev = (fn_Search)GetProcAddress(hMR, "SearchDevice");
    fn_SearchList sList = (fn_SearchList)GetProcAddress(hMR, "SearchDriveList");

    void* mr = NULL;
    int r0 = initMR(&mr);
    printf("InitDVDMultiReader -> r=%d (0x%x) handle=%p\n", r0, r0, mr);
    char buf[512] = {0};
    int r1 = sDev(buf, sizeof(buf));
    printf("SearchDevice -> r=%d (0x%x) buf='%s'\n", r1, r1, buf);
    int cnt = 0;
    memset(buf, 0, sizeof(buf));
    int r2 = sList(buf, sizeof(buf), &cnt);
    printf("SearchDriveList -> r=%d (0x%x) cnt=%d\n", r2, r2, cnt);
    char* p = buf;
    for (int i=0; i<cnt && *p; i++) { printf("  drive[%d]='%s'\n", i, p); p += strlen(p)+1; }
    if (mr && termMR) printf("TermDVDMultiReader -> %d\n", termMR(mr));

    HMODULE hDC = LoadLibraryA("DVDRCTRL.dll");
    fn_dvd_init dinit = (fn_dvd_init)GetProcAddress(hDC, "initializeModule");
    fn_dvd_enum denum = (fn_dvd_enum)GetProcAddress(hDC, "enumDevice");
    int di = dinit();
    printf("DVDRCTRL initializeModule -> %d\n", di);
    if (di) {
        int de = denum((void*)my_enum_cb);
        printf("DVDRCTRL enumDevice -> %d\n", de);
    }

    typedef int (__stdcall *fn_CheckDrv)(void);
    HMODULE hVro = LoadLibraryA("VroToMpeg.dll");
    HMODULE hDat = LoadLibraryA("DVDDataC.dll");
    void* f1 = GetProcAddress(hVro, "_CheckDVD_Driver");
    void* f2 = GetProcAddress(hDat, "_CheckDVDDriver");
    printf("VroToMpeg!_CheckDVD_Driver=%p, DVDDataC!_CheckDVDDriver=%p\n", f1, f2);
    return 0;
}
