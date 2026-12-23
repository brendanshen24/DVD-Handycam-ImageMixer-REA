#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <dshow.h>
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "..\src\imx_tmpfs.h"

typedef DWORD (__cdecl *PFN_GetASPI32SupportInfo)(void);
typedef DWORD (__cdecl *PFN_SendASPI32Command)(void *);
typedef int   (__cdecl *PFN_InitDVDMultiReader)(void **);
typedef int   (__cdecl *PFN_SearchDevice)(char *, int, int *);
typedef int   (__cdecl *PFN_SearchDriveList)(char *, int, int *);
typedef int   (__cdecl *PFN_TermDVDMultiReader)(void *);

#pragma pack(push, 1)
typedef struct {
    BYTE  SRB_Cmd;
    BYTE  SRB_Status;
    BYTE  SRB_HaId;
    BYTE  SRB_Flags;
    DWORD SRB_Hdr_Rsvd;
    BYTE  HA_Count;
    BYTE  HA_SCSI_ID;
    BYTE  HA_ManagerId[16];
    BYTE  HA_Identifier[16];
    BYTE  HA_Unique[16];
    WORD  HA_Rsvd1;
} T_SRB_HAInquiry;

typedef struct {
    BYTE  SRB_Cmd;
    BYTE  SRB_Status;
    BYTE  SRB_HaId;
    BYTE  SRB_Flags;
    DWORD SRB_Hdr_Rsvd;
    BYTE  SRB_Target;
    BYTE  SRB_Lun;
    BYTE  SRB_DeviceType;
    BYTE  SRB_Rsvd1;
} T_SRB_GDEVBlock;

typedef struct {
    BYTE  SRB_Cmd;
    BYTE  SRB_Status;
    BYTE  SRB_HaId;
    BYTE  SRB_Flags;
    DWORD SRB_Hdr_Rsvd;
    BYTE  SRB_Target;
    BYTE  SRB_Lun;
    WORD  SRB_Rsvd1;
    DWORD SRB_BufLen;
    BYTE *SRB_BufPointer;
    BYTE  SRB_SenseLen;
    BYTE  SRB_CDBLen;
    BYTE  SRB_HaStat;
    BYTE  SRB_TargStat;
    VOID *SRB_PostProc;
    BYTE  SRB_Rsvd2[20];
    BYTE  CDBByte[16];
    BYTE  SenseArea[32];
} T_SRB_ExecSCSICmd;
#pragma pack(pop)

static LRESULT CALLBACK DummyPluginWndProc(HWND hwnd, UINT msg, WPARAM w, LPARAM l) {
    return DefWindowProcA(hwnd, msg, w, l);
}

int main(int argc, char **argv) {
    char baseDir[MAX_PATH], appDir[MAX_PATH], *slash;
    char wnaspiPath[MAX_PATH], compatPath[MAX_PATH], pxPath[MAX_PATH], samplePath[MAX_PATH];
    HMODULE hCompat, hAspi, hMr, hDvdData, hVro;
    DWORD sup;
    BYTE haCount;
    HWND hDummy;
    SCROLLINFO si;
    HKEY hk = NULL, hkSw = NULL;
    char targetBuf[MAX_PATH] = "";
    DWORD cb = sizeof(targetBuf);
    LONG rc;

    (void)argc; (void)argv;
    GetModuleFileNameA(NULL, baseDir, MAX_PATH);
    /* test_compat.exe lives under <root>\build\test_compat.exe */
    slash = strrchr(baseDir, '\\'); if (slash) *slash = '\0';
    slash = strrchr(baseDir, '\\'); if (slash) *slash = '\0';
    _snprintf_s(appDir, sizeof(appDir), _TRUNCATE, "%s\\app", baseDir);

    printf("[1] Checking ImxCompat.dll hooks...\n");
    _snprintf_s(compatPath, sizeof(compatPath), _TRUNCATE, "%s\\ImxCompat.dll", appDir);
    hCompat = LoadLibraryA(compatPath);
    assert(hCompat != NULL);
    assert(GetProcAddress(hCompat, "ImxCompatInit") != NULL);

    /* Registry redirection: direct HKLM, direct HKCU, and 2-step HKLM\SOFTWARE -> PIXELA */
    rc = RegOpenKeyExA(HKEY_LOCAL_MACHINE, "SOFTWARE\\PIXELA\\ImageMixer for Sony DVD Handycam", 0, KEY_READ, &hk);
    assert(rc == ERROR_SUCCESS);
    assert(RegQueryValueExA(hk, "TARGETDIR", NULL, NULL, (LPBYTE)targetBuf, &cb) == ERROR_SUCCESS);
    assert(_stricmp(targetBuf, appDir) == 0);
    RegCloseKey(hk);

    hk = NULL; cb = sizeof(targetBuf); memset(targetBuf, 0, sizeof(targetBuf));
    rc = RegOpenKeyExA(HKEY_CURRENT_USER, "Software\\PIXELA\\ImageMixer for Sony DVD Handycam", 0, KEY_READ, &hk);
    assert(rc == ERROR_SUCCESS);
    assert(RegQueryValueExA(hk, "TARGETDIR", NULL, NULL, (LPBYTE)targetBuf, &cb) == ERROR_SUCCESS);
    assert(_stricmp(targetBuf, appDir) == 0);
    RegCloseKey(hk);

    hk = NULL;
    rc = RegOpenKeyExA(HKEY_LOCAL_MACHINE, "SOFTWARE", 0, KEY_READ, &hkSw);
    assert(rc == ERROR_SUCCESS);
    rc = RegCreateKeyExA(hkSw, "PIXELA\\ImageMixer for Sony DVD Handycam", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hk, NULL);
    assert(rc == ERROR_SUCCESS);
    cb = sizeof(targetBuf);
    memset(targetBuf, 0, sizeof(targetBuf));
    assert(RegQueryValueExA(hk, "TARGETDIR", NULL, NULL, (LPBYTE)targetBuf, &cb) == ERROR_SUCCESS);
    assert(_stricmp(targetBuf, appDir) == 0);
    RegCloseKey(hk);
    RegCloseKey(hkSw);
    printf("  Registry redirection OK (TARGETDIR=%s)\n", targetBuf);

    /* SetScrollInfo SIF_DISABLENOSCROLL test */
    hDummy = CreateWindowExA(0, "STATIC", "s", WS_POPUP | WS_VSCROLL, 0, 0, 100, 100, NULL, NULL, NULL, NULL);
    assert(hDummy != NULL);
    memset(&si, 0, sizeof(si));
    si.cbSize = sizeof(si);
    si.fMask = SIF_ALL;
    si.nMin = 0; si.nMax = 0; si.nPage = 0;
    SetScrollInfo(hDummy, SB_VERT, &si, FALSE);
    assert(IsWindow(hDummy));
    DestroyWindow(hDummy);
    printf("  SetScrollInfo non-crash / SIF_DISABLENOSCROLL hook OK\n");

    printf("[2] Checking wnaspi32.dll SPTI bridge...\n");
    _snprintf_s(wnaspiPath, sizeof(wnaspiPath), _TRUNCATE, "%s\\wnaspi32.dll", appDir);
    hAspi = LoadLibraryA(wnaspiPath);
    assert(hAspi != NULL);
    {
        PFN_GetASPI32SupportInfo pSup = (PFN_GetASPI32SupportInfo)GetProcAddress(hAspi, "GetASPI32SupportInfo");
        PFN_SendASPI32Command pCmd = (PFN_SendASPI32Command)GetProcAddress(hAspi, "SendASPI32Command");
        assert(pSup && pCmd);
        sup = pSup();
        assert(((sup >> 8) & 0xFF) == 1); /* SS_COMP */
        haCount = (BYTE)(sup & 0xFF);
        printf("  GetASPI32SupportInfo=0x%04lX (haCount=%u)\n", sup, haCount);
        if (haCount > 0) {
            T_SRB_HAInquiry ha = {0};
            T_SRB_GDEVBlock gd = {0};
            T_SRB_ExecSCSICmd ex = {0};
            BYTE inq[64] = {0};
            HANDLE hEv = CreateEventA(NULL, FALSE, FALSE, NULL);
            ha.SRB_Cmd = 0; ha.SRB_HaId = 0;
            assert(pCmd(&ha) == 1 && ha.HA_Count == haCount);

            gd.SRB_Cmd = 1; gd.SRB_HaId = 0; gd.SRB_Target = 0; gd.SRB_Lun = 0;
            assert(pCmd(&gd) == 1 && gd.SRB_DeviceType == 5);

            ex.SRB_Cmd = 2; ex.SRB_HaId = 0; ex.SRB_Flags = 0x08 | 0x40;
            ex.SRB_Target = 0; ex.SRB_Lun = 0;
            ex.SRB_BufLen = sizeof(inq); ex.SRB_BufPointer = inq;
            ex.SRB_SenseLen = 14; ex.SRB_CDBLen = 6; ex.SRB_PostProc = hEv;
            ex.CDBByte[0] = 0x12; ex.CDBByte[4] = sizeof(inq);
            assert(pCmd(&ex) == 1);
            assert(WaitForSingleObject(hEv, 1000) == WAIT_OBJECT_0);
            CloseHandle(hEv);
            printf("  ASPI INQUIRY OK: vendor='%.8s' prod='%.16s'\n", inq + 8, inq + 16);
        }
    }

    printf("[3] Checking core PIXELA DLLs & PxDVDMRd...\n");
    SetDllDirectoryA(appDir);
    _snprintf_s(pxPath, sizeof(pxPath), _TRUNCATE, "%s\\PxDVDMRd.dll", appDir);
    hMr = LoadLibraryA(pxPath);
    assert(hMr != NULL);
    {
        PFN_InitDVDMultiReader initFn = (PFN_InitDVDMultiReader)GetProcAddress(hMr, "InitDVDMultiReader");
        PFN_SearchDevice devFn = (PFN_SearchDevice)GetProcAddress(hMr, "SearchDevice");
        PFN_SearchDriveList searchFn = (PFN_SearchDriveList)GetProcAddress(hMr, "SearchDriveList");
        PFN_TermDVDMultiReader termFn = (PFN_TermDVDMultiReader)GetProcAddress(hMr, "TermDVDMultiReader");
        void *obj = NULL;
        char drvBuf[512] = {0}, devBuf[512] = {0};
        int cnt = 0, devCnt = -1;
        assert(initFn(&obj) == 0 && obj != NULL);
        assert(searchFn(drvBuf, sizeof(drvBuf), &cnt) == 0);
        if (devFn && devFn(devBuf, sizeof(devBuf), &devCnt) == 0 && _stricmp(devBuf, "Ddx0") == 0) {
            BYTE hdr[16] = {0};
            DWORD nr = 0;
            HANDLE hIfo = CreateFileA("\\\\.\\Ddx0\\VIDEO_TS\\VTS_01_0.IFO", GENERIC_READ, FILE_SHARE_READ, NULL, OPEN_EXISTING, 0, NULL);
            if (hIfo != INVALID_HANDLE_VALUE) {
                assert(GetFileSize(hIfo, NULL) >= 2048);
                assert(ReadFile(hIfo, hdr, 12, &nr, NULL) && nr == 12);
                assert(memcmp(hdr, "DVDVIDEO-VTS", 12) == 0);
                CloseHandle(hIfo);
                printf("  Live Sony Ddx0 IFO read verified (DVDVIDEO-VTS)\n");
            }
        }
        termFn(obj);
        printf("  PxDVDMRd Init+SearchDriveList OK (cnt=%d first='%s' dev='%s')\n", cnt, drvBuf, devBuf);
    }
    hDvdData = LoadLibraryA("DVDDataC.dll");
    hVro = LoadLibraryA("VroToMpeg.dll");
    assert(hDvdData != NULL && hVro != NULL);
    printf("  Delphi DVDDataC.dll & VroToMpeg.dll loaded OK\n");

    printf("[4] Checking DirectShow RenderFile on VideoSample\\Sample1.mpg...\n");
    _snprintf_s(samplePath, sizeof(samplePath), _TRUNCATE, "%s\\VideoSample\\Sample1.mpg", appDir);
    if (GetFileAttributesA(samplePath) != INVALID_FILE_ATTRIBUTES) {
        WCHAR wSample[MAX_PATH];
        IGraphBuilder *pGraph = NULL;
        HRESULT hr;
        MultiByteToWideChar(CP_ACP, 0, samplePath, -1, wSample, MAX_PATH);
        CoInitialize(NULL);
        hr = CoCreateInstance(&CLSID_FilterGraph, NULL, CLSCTX_INPROC_SERVER, &IID_IGraphBuilder, (void **)&pGraph);
        assert(SUCCEEDED(hr) && pGraph != NULL);
        hr = pGraph->lpVtbl->RenderFile(pGraph, wSample, NULL);
        printf("  RenderFile(Sample1.mpg) hr=0x%08lX\n", hr);
        assert(hr == S_OK);
        pGraph->lpVtbl->Release(pGraph);
        CoUninitialize();
    }

    printf("[5] Checking Ddx path/TmpFS parser & non-existent Ddx hooks...\n");
    {
        int idx = -1;
        const char *rel = NULL;
        BYTE dvdv[2048];
        TMP_VFILE vf[8];
        WIN32_FIND_DATAA wfd;
        assert(ImxMatchDdxPathA("\\\\.\\Ddx0", &idx, &rel) && idx == 0 && *rel == '\0');
        assert(ImxMatchDdxPathA("\\\\.\\ddx12\\VIDEO_TS\\VTS_01_0.IFO", &idx, &rel) && idx == 12 &&
               _stricmp(rel, "\\VIDEO_TS\\VTS_01_0.IFO") == 0);
        assert(!ImxMatchDdxPathA("\\\\.\\Ddx", &idx, &rel));
        assert(!ImxMatchDdxPathA("\\\\.\\Ddx0x", &idx, &rel));
        assert(ImxWildcardMatchI("VIDEO_TS\\*.IFO", "video_ts\\VTS_01_0.ifo"));
        assert(!ImxWildcardMatchI("VIDEO_TS\\*.IFO", "VIDEO_TS\\VTS_01_1.VOB"));

        memset(dvdv, 0, sizeof(dvdv));
        memcpy(dvdv, "DVDV-TMPVMGI", 12);
        dvdv[0x24] = 2;
        dvdv[0x62] = 0x02; /* tblOff = 0x200 */
        dvdv[0x202] = 0x30; dvdv[0x206] = 0x08; dvdv[0x20A] = 0x30; dvdv[0x20B] = 0xA0;
        dvdv[0x20D] = 0x01; dvdv[0x217] = 0x10;
        dvdv[0x281] = 0x08; dvdv[0x282] = 0x33; dvdv[0x285] = 0x08; dvdv[0x286] = 0x6D;
        dvdv[0x289] = 0x08; dvdv[0x28A] = 0x33; dvdv[0x28B] = 0xA0;
        dvdv[0x28E] = 0x10; dvdv[0x297] = 0x07;
        assert(ImxParseTmpVmgi(dvdv, vf, 8) == 6);
        assert(_stricmp(vf[0].name, "VIDEO_TS\\VTS_01_0.IFO") == 0 && vf[0].startLba == 0x3000 && vf[0].sizeBytes == 16 * 2048ULL);
        assert(_stricmp(vf[2].name, "VIDEO_TS\\VTS_01_1.VOB") == 0 && vf[2].startLba == 0x30A0 && vf[2].sizeBytes == 0x10000ULL * 2048ULL);
        assert(_stricmp(vf[5].name, "VIDEO_TS\\VTS_02_1.VOB") == 0 && vf[5].startLba == 0x833A0);
        dvdv[0] = 'X';
        assert(ImxParseTmpVmgi(dvdv, vf, 8) == 0);

        assert(CreateFileA("\\\\.\\Ddx99\\VIDEO_TS\\VTS_01_0.IFO", GENERIC_READ, FILE_SHARE_READ, NULL, OPEN_EXISTING, 0, NULL) == INVALID_HANDLE_VALUE);
        assert(FindFirstFileA("\\\\.\\Ddx99\\VIDEO_TS\\*.*", &wfd) == INVALID_HANDLE_VALUE);
        assert(GetFileAttributesA("\\\\.\\Ddx99") == INVALID_FILE_ATTRIBUTES);
        printf("  TmpFS parser & Ddx hooks OK\n");
    }

    (void)DummyPluginWndProc;
    printf("ALL_TESTS_PASSED\n");
    return 0;
}
