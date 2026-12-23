#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <winioctl.h>
#include <ntddscsi.h>
#include <tlhelp32.h>
#include <intrin.h>
#include <stddef.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <ctype.h>
#include "imx_tmpfs.h"

#pragma intrinsic(_ReturnAddress)

#define REG_TARGET_PREFIX_A  "Software\\PIXELA_Win11"
#define REG_TARGET_PREFIX_W L"Software\\PIXELA_Win11"
#define MAX_TRACKED_KEYS     64
#define MAX_TRACKED_DVR      32
#define MAX_SONY_DEVS        8
#define MAX_RAW_DDX_HANDLES  32
#define MAX_VFILE_HANDLES    32
#define MAX_VFIND_HANDLES    16

static HMODULE          g_hSelf = NULL;
static HMODULE          g_hSonyPvi = NULL;
static char             g_selfPathA[MAX_PATH];
static WCHAR            g_selfPathW[MAX_PATH];
static char             g_winDirA[MAX_PATH];
static WCHAR            g_winDirW[MAX_PATH];
static char             g_appDirA[MAX_PATH];
static CRITICAL_SECTION g_cs;
static CRITICAL_SECTION g_ddxCs;
static WNDPROC          g_tooltipRealProc = NULL;

/* Tracks two-step opens like RegOpenKeyEx(HKLM, "SOFTWARE") -> RegOpenKeyEx(hSw, "PIXELA...") */
static HKEY g_trackedSoftwareKeys[MAX_TRACKED_KEYS];

/* Tracks open sonypvi2 handles -> drive letter ('E', etc.) */
typedef struct {
    USHORT handle;
    char   driveLetter;
    BOOL   active;
} DVR_HANDLE_ENTRY;
static DVR_HANDLE_ENTRY g_dvrHandles[MAX_TRACKED_DVR];

/* Dynamic Sony optical camcorder (DdxN) & TmpFS bridge state */
typedef struct {
    SCSI_PASS_THROUGH_DIRECT s;
    ULONG filler;
    UCHAR sense[32];
} SPTD_BUF;

typedef struct {
    BOOL      active;
    DWORD     gen;
    char      driveLetter;
    char      vendor[9];
    char      product[17];
    char      rev[5];
    HANDLE    hRawKeepalive;
    BOOL      tmpfsProbed;
    BOOL      hasTmpfs;
    int       nvfiles;
    TMP_VFILE vfiles[IMX_MAX_VFILES];
} SONY_DEV;

typedef struct {
    HANDLE h;
    int    devIdx;
    DWORD  gen;
} RAW_DDX_HANDLE;

typedef struct {
    int       devIdx;
    DWORD     gen;
    TMP_VFILE vf;
    ULONGLONG pos;
} VFILE_HANDLE;

typedef struct {
    int   devIdx;
    DWORD gen;
    int   nextPos; /* -1 = VIDEO_TS dir pending, 0..nvfiles-1 = vfiles */
    char  pat[MAX_PATH];
} VFIND_HANDLE;

static SONY_DEV       g_sonyDevs[MAX_SONY_DEVS];
static int            g_numSonyDevs = 0;
static BOOL           g_sonyScanned = FALSE;
static DWORD          g_lastSonyScanTick = 0;
static RAW_DDX_HANDLE g_rawDdxHandles[MAX_RAW_DDX_HANDLES];
static VFILE_HANDLE  *g_vfileHandles[MAX_VFILE_HANDLES];
static VFIND_HANDLE  *g_vfindHandles[MAX_VFIND_HANDLES];
static volatile LONG  g_activeRawDdx = 0;
static volatile LONG  g_activeVFiles = 0;
static volatile LONG  g_activeVFinds = 0;

/* Saved real API pointers */
typedef BOOL    (WINAPI *PFN_SetScrollInfo)(HWND, int, LPCSCROLLINFO, BOOL);
typedef BOOL    (WINAPI *PFN_FreeLibrary)(HMODULE);
typedef HMODULE (WINAPI *PFN_LoadLibraryA)(LPCSTR);
typedef HMODULE (WINAPI *PFN_LoadLibraryW)(LPCWSTR);
typedef HMODULE (WINAPI *PFN_LoadLibraryExA)(LPCSTR, HANDLE, DWORD);
typedef HMODULE (WINAPI *PFN_LoadLibraryExW)(LPCWSTR, HANDLE, DWORD);
typedef FARPROC (WINAPI *PFN_GetProcAddress)(HMODULE, LPCSTR);
typedef LONG    (WINAPI *PFN_RegOpenKeyExA)(HKEY, LPCSTR, DWORD, REGSAM, PHKEY);
typedef LONG    (WINAPI *PFN_RegOpenKeyExW)(HKEY, LPCWSTR, DWORD, REGSAM, PHKEY);
typedef LONG    (WINAPI *PFN_RegCreateKeyExA)(HKEY, LPCSTR, DWORD, LPSTR, DWORD, REGSAM, LPSECURITY_ATTRIBUTES, PHKEY, LPDWORD);
typedef LONG    (WINAPI *PFN_RegCreateKeyExW)(HKEY, LPCWSTR, DWORD, LPWSTR, DWORD, REGSAM, LPSECURITY_ATTRIBUTES, PHKEY, LPDWORD);
typedef LONG    (WINAPI *PFN_RegOpenKeyA)(HKEY, LPCSTR, PHKEY);
typedef LONG    (WINAPI *PFN_RegCloseKey)(HKEY);
typedef BOOL    (WINAPI *PFN_GetVolumeInfoA)(LPCSTR, LPSTR, DWORD, LPDWORD, LPDWORD, LPDWORD, LPSTR, DWORD);
typedef HANDLE  (WINAPI *PFN_CreateFileA)(LPCSTR, DWORD, DWORD, LPSECURITY_ATTRIBUTES, DWORD, DWORD, HANDLE);
typedef BOOL    (WINAPI *PFN_ReadFile)(HANDLE, LPVOID, DWORD, LPDWORD, LPOVERLAPPED);
typedef DWORD   (WINAPI *PFN_SetFilePointer)(HANDLE, LONG, PLONG, DWORD);
typedef DWORD   (WINAPI *PFN_GetFileSize)(HANDLE, LPDWORD);
typedef BOOL    (WINAPI *PFN_CloseHandle)(HANDLE);
typedef HANDLE  (WINAPI *PFN_FindFirstFileA)(LPCSTR, LPWIN32_FIND_DATAA);
typedef BOOL    (WINAPI *PFN_FindNextFileA)(HANDLE, LPWIN32_FIND_DATAA);
typedef BOOL    (WINAPI *PFN_FindClose)(HANDLE);
typedef DWORD   (WINAPI *PFN_GetFileAttributesA)(LPCSTR);
typedef BOOL    (WINAPI *PFN_CopyFileA)(LPCSTR, LPCSTR, BOOL);
typedef BOOL    (WINAPI *PFN_DeviceIoControl)(HANDLE, DWORD, LPVOID, DWORD, LPVOID, DWORD, LPDWORD, LPOVERLAPPED);
typedef int     (__stdcall *PFN_dvrOpen)(LPCSTR, USHORT*);
typedef int     (__stdcall *PFN_dvrOpenEx)(LPCSTR, int, USHORT*);
typedef int     (__stdcall *PFN_dvrClose)(USHORT);
typedef int     (__stdcall *PFN_dvrMediaStatus)(USHORT, PBYTE);

static PFN_SetScrollInfo      real_SetScrollInfo      = NULL;
static PFN_FreeLibrary        real_FreeLibrary        = NULL;
static PFN_LoadLibraryA       real_LoadLibraryA       = NULL;
static PFN_LoadLibraryW       real_LoadLibraryW       = NULL;
static PFN_LoadLibraryExA     real_LoadLibraryExA     = NULL;
static PFN_LoadLibraryExW     real_LoadLibraryExW     = NULL;
static PFN_GetProcAddress     real_GetProcAddress     = NULL;
static PFN_RegOpenKeyExA      real_RegOpenKeyExA      = NULL;
static PFN_RegOpenKeyExW      real_RegOpenKeyExW      = NULL;
static PFN_RegCreateKeyExA    real_RegCreateKeyExA    = NULL;
static PFN_RegCreateKeyExW    real_RegCreateKeyExW    = NULL;
static PFN_RegOpenKeyA        real_RegOpenKeyA        = NULL;
static PFN_RegCloseKey        real_RegCloseKey        = NULL;
static PFN_GetVolumeInfoA     real_GetVolumeInfoA     = NULL;
static PFN_CreateFileA        real_CreateFileA        = NULL;
static PFN_ReadFile           real_ReadFile           = NULL;
static PFN_SetFilePointer     real_SetFilePointer     = NULL;
static PFN_GetFileSize        real_GetFileSize        = NULL;
static PFN_CloseHandle        real_CloseHandle        = NULL;
static PFN_FindFirstFileA     real_FindFirstFileA     = NULL;
static PFN_FindNextFileA      real_FindNextFileA      = NULL;
static PFN_FindClose          real_FindClose          = NULL;
static PFN_GetFileAttributesA real_GetFileAttributesA = NULL;
static PFN_CopyFileA          real_CopyFileA          = NULL;
static PFN_DeviceIoControl    real_DeviceIoControl    = NULL;

static PFN_dvrOpen            real_dvrOpen            = NULL;
static PFN_dvrOpenEx          real_dvrOpenEx          = NULL;
static PFN_dvrClose           real_dvrClose           = NULL;
static PFN_dvrMediaStatus     real_dvrMediaStatus     = NULL;

static void RefreshAllModulesIAT(void);

static BOOL StartsWithI_A(const char *s, const char *prefix) {
    size_t n = strlen(prefix);
    return _strnicmp(s, prefix, n) == 0;
}

static BOOL StartsWithI_W(const WCHAR *s, const WCHAR *prefix) {
    size_t n = wcslen(prefix);
    return _wcsnicmp(s, prefix, n) == 0;
}

static BOOL IsSystemModule(HMODULE hMod) {
    char path[MAX_PATH];
    if (!hMod || hMod == g_hSelf) return TRUE;
    if (!GetModuleFileNameA(hMod, path, MAX_PATH)) return TRUE;
    return StartsWithI_A(path, g_winDirA);
}

static BOOL GetModuleSpan(HMODULE hMod, DWORD_PTR *outBase, DWORD_PTR *outEnd) {
    IMAGE_DOS_HEADER *dos;
    IMAGE_NT_HEADERS *nt;
    if (!hMod) return FALSE;
    dos = (IMAGE_DOS_HEADER *)hMod;
    if (dos->e_magic != IMAGE_DOS_SIGNATURE) return FALSE;
    nt = (IMAGE_NT_HEADERS *)((BYTE *)hMod + dos->e_lfanew);
    if (nt->Signature != IMAGE_NT_SIGNATURE) return FALSE;
    *outBase = (DWORD_PTR)hMod;
    *outEnd  = (DWORD_PTR)hMod + nt->OptionalHeader.SizeOfImage;
    return TRUE;
}

static void EnsureTooltipFallbackProc(void) {
    WNDCLASSA wc;
    if (g_tooltipRealProc) return;
    memset(&wc, 0, sizeof(wc));
    if (GetClassInfoA(NULL, "tooltips_class32", &wc) && wc.lpfnWndProc) {
        g_tooltipRealProc = wc.lpfnWndProc;
    } else {
        HMODULE hCc = GetModuleHandleA("comctl32.dll");
        if (hCc && GetClassInfoA(hCc, "tooltips_class32", &wc) && wc.lpfnWndProc) {
            g_tooltipRealProc = wc.lpfnWndProc;
        }
    }
}

/* ---- 1. Startup Perflib loop fix (ImageMix / ImxLay / Imxinput) ---- */
static void PatchDWORDChecked(DWORD addr, DWORD expected, DWORD replacement) {
    DWORD cur = 0, oldProt = 0;
    MEMORY_BASIC_INFORMATION mbi;
    if (!VirtualQuery((LPCVOID)addr, &mbi, sizeof(mbi)) || mbi.State != MEM_COMMIT) return;
    cur = *(volatile DWORD *)addr;
    if (cur == expected && VirtualProtect((LPVOID)addr, 4, PAGE_EXECUTE_READWRITE, &oldProt)) {
        *(volatile DWORD *)addr = replacement;
        VirtualProtect((LPVOID)addr, 4, oldProt, &oldProt);
        FlushInstructionCache(GetCurrentProcess(), (LPCVOID)addr, 4);
    }
}

static void ApplyPerflibSpeedup(void) {
    char exePath[MAX_PATH], *baseName;
    if (!GetModuleFileNameA(NULL, exePath, MAX_PATH)) return;
    baseName = strrchr(exePath, '\\');
    baseName = baseName ? (baseName + 1) : exePath;

    if (_stricmp(baseName, "ImageMix.exe") == 0) {
        PatchDWORDChecked(0x00401A4E, 0x00005000, 0x00200000);
        PatchDWORDChecked(0x00401AEA, 0x00000400, 0x00100000);
    } else if (_stricmp(baseName, "ImxLay.exe") == 0) {
        PatchDWORDChecked(0x0040A0B7, 0x00005000, 0x00200000);
        PatchDWORDChecked(0x0040A12D, 0x00000400, 0x00100000);
    } else if (_stricmp(baseName, "Imxinput.exe") == 0) {
        PatchDWORDChecked(0x0041DB2E, 0x00005000, 0x00200000);
        PatchDWORDChecked(0x0041DBCA, 0x00000400, 0x00100000);
    }
}

/* ---- 2. ScrollBar infinite loop fix ---- */
static BOOL WINAPI Hook_SetScrollInfo(HWND hwnd, int nBar, LPCSCROLLINFO lpsi, BOOL redraw) {
    SCROLLINFO copy;
    if (lpsi && lpsi->cbSize >= sizeof(SCROLLINFO) && (lpsi->fMask & SIF_RANGE)) {
        int range = lpsi->nMax - lpsi->nMin;
        if (lpsi->nMax <= lpsi->nMin ||
            ((lpsi->fMask & SIF_PAGE) && lpsi->nPage > (UINT)range)) {
            copy = *lpsi;
            copy.fMask |= SIF_DISABLENOSCROLL;
            return real_SetScrollInfo(hwnd, nBar, &copy, redraw);
        }
    }
    return real_SetScrollInfo(hwnd, nBar, lpsi, redraw);
}

/* ---- 3. MFC .pii plugin unload dangling WndProc / AfxOldWndProc423 fix ---- */
typedef struct {
    DWORD_PTR base;
    DWORD_PTR end;
} UNLOAD_SPAN;

static void SanitizeOneWindow(HWND hwnd, const UNLOAD_SPAN *span) {
    LONG_PTR wp = GetWindowLongA(hwnd, GWL_WNDPROC);
    HANDLE prop = GetPropA(hwnd, "AfxOldWndProc423");
    DWORD_PTR propVal = (DWORD_PTR)prop;
    WNDPROC fallback = DefWindowProcA;
    char cls[64];

    if (((DWORD_PTR)wp >= span->base && (DWORD_PTR)wp < span->end) ||
        (propVal >= span->base && propVal < span->end)) {
        EnsureTooltipFallbackProc();
        if (GetClassNameA(hwnd, cls, sizeof(cls)) && _stricmp(cls, "tooltips_class32") == 0 && g_tooltipRealProc) {
            DWORD_PTR tp = (DWORD_PTR)g_tooltipRealProc;
            if (!(tp >= span->base && tp < span->end)) {
                fallback = g_tooltipRealProc;
            }
        }
        if ((DWORD_PTR)wp >= span->base && (DWORD_PTR)wp < span->end) {
            SetWindowLongA(hwnd, GWL_WNDPROC, (LONG)(LONG_PTR)fallback);
        }
        if (propVal >= span->base && propVal < span->end) {
            SetPropA(hwnd, "AfxOldWndProc423", (HANDLE)fallback);
        }
    }
}

static BOOL CALLBACK SanitizeChildProc(HWND hwnd, LPARAM lParam) {
    SanitizeOneWindow(hwnd, (const UNLOAD_SPAN *)lParam);
    return TRUE;
}

static BOOL CALLBACK SanitizeTopProc(HWND hwnd, LPARAM lParam) {
    SanitizeOneWindow(hwnd, (const UNLOAD_SPAN *)lParam);
    EnumChildWindows(hwnd, SanitizeChildProc, lParam);
    return TRUE;
}

static BOOL WINAPI Hook_FreeLibrary(HMODULE hLibModule) {
    UNLOAD_SPAN span = {0, 0};
    BOOL tracked = FALSE;
    BOOL ret;

    if (hLibModule && !IsSystemModule(hLibModule)) {
        tracked = GetModuleSpan(hLibModule, &span.base, &span.end);
    }
    ret = real_FreeLibrary(hLibModule);
    if (tracked && span.base) {
        MEMORY_BASIC_INFORMATION mbi;
        if (!VirtualQuery((LPCVOID)span.base, &mbi, sizeof(mbi)) || mbi.State == MEM_FREE) {
            if (hLibModule == g_hSonyPvi) {
                g_hSonyPvi = NULL;
                real_dvrOpen = NULL;
                real_dvrOpenEx = NULL;
                real_dvrClose = NULL;
                real_dvrMediaStatus = NULL;
            }
            EnumThreadWindows(GetCurrentThreadId(), SanitizeTopProc, (LPARAM)&span);
        }
    }
    return ret;
}

/* ---- 4. Portable per-user registry redirection ---- */
static BOOL IsTrackedSoftwareKey(HKEY hKey) {
    int i;
    BOOL found = FALSE;
    EnterCriticalSection(&g_cs);
    for (i = 0; i < MAX_TRACKED_KEYS; i++) {
        if (g_trackedSoftwareKeys[i] == hKey) {
            found = TRUE;
            break;
        }
    }
    LeaveCriticalSection(&g_cs);
    return found;
}

static void TrackSoftwareKey(HKEY hKey) {
    int i;
    if (!hKey) return;
    EnterCriticalSection(&g_cs);
    for (i = 0; i < MAX_TRACKED_KEYS; i++) {
        if (g_trackedSoftwareKeys[i] == NULL || g_trackedSoftwareKeys[i] == hKey) {
            g_trackedSoftwareKeys[i] = hKey;
            break;
        }
    }
    LeaveCriticalSection(&g_cs);
}

static void UntrackSoftwareKey(HKEY hKey) {
    int i;
    EnterCriticalSection(&g_cs);
    for (i = 0; i < MAX_TRACKED_KEYS; i++) {
        if (g_trackedSoftwareKeys[i] == hKey) g_trackedSoftwareKeys[i] = NULL;
    }
    LeaveCriticalSection(&g_cs);
}

static BOOL IsSoftwareOnlyA(const char *sub) {
    return sub && (_stricmp(sub, "SOFTWARE") == 0 || _stricmp(sub, "SOFTWARE\\WOW6432Node") == 0);
}

static BOOL IsSoftwareOnlyW(const WCHAR *sub) {
    return sub && (_wcsicmp(sub, L"SOFTWARE") == 0 || _wcsicmp(sub, L"SOFTWARE\\WOW6432Node") == 0);
}

static BOOL RewritePixelaKeyA(HKEY hKey, LPCSTR lpSubKey, HKEY *outRoot, char *outBuf, size_t cap) {
    const char *tail = NULL;
    if (!lpSubKey) return FALSE;
    if (hKey == HKEY_LOCAL_MACHINE) {
        if (StartsWithI_A(lpSubKey, "SOFTWARE\\WOW6432Node\\PIXELA")) {
            tail = lpSubKey + strlen("SOFTWARE\\WOW6432Node\\PIXELA");
        } else if (StartsWithI_A(lpSubKey, "SOFTWARE\\PIXELA")) {
            tail = lpSubKey + strlen("SOFTWARE\\PIXELA");
        }
    } else if (hKey == HKEY_CURRENT_USER) {
        if (StartsWithI_A(lpSubKey, "Software\\PIXELA")) {
            tail = lpSubKey + strlen("Software\\PIXELA");
        }
    } else if (IsTrackedSoftwareKey(hKey)) {
        if (StartsWithI_A(lpSubKey, "WOW6432Node\\PIXELA")) {
            tail = lpSubKey + strlen("WOW6432Node\\PIXELA");
        } else if (StartsWithI_A(lpSubKey, "PIXELA")) {
            tail = lpSubKey + strlen("PIXELA");
        }
    }
    if (!tail || (*tail != '\0' && *tail != '\\')) return FALSE;
    *outRoot = HKEY_CURRENT_USER;
    _snprintf_s(outBuf, cap, _TRUNCATE, "%s%s", REG_TARGET_PREFIX_A, tail);
    return TRUE;
}

static BOOL RewritePixelaKeyW(HKEY hKey, LPCWSTR lpSubKey, HKEY *outRoot, WCHAR *outBuf, size_t cap) {
    const WCHAR *tail = NULL;
    if (!lpSubKey) return FALSE;
    if (hKey == HKEY_LOCAL_MACHINE) {
        if (StartsWithI_W(lpSubKey, L"SOFTWARE\\WOW6432Node\\PIXELA")) {
            tail = lpSubKey + wcslen(L"SOFTWARE\\WOW6432Node\\PIXELA");
        } else if (StartsWithI_W(lpSubKey, L"SOFTWARE\\PIXELA")) {
            tail = lpSubKey + wcslen(L"SOFTWARE\\PIXELA");
        }
    } else if (hKey == HKEY_CURRENT_USER) {
        if (StartsWithI_W(lpSubKey, L"Software\\PIXELA")) {
            tail = lpSubKey + wcslen(L"Software\\PIXELA");
        }
    } else if (IsTrackedSoftwareKey(hKey)) {
        if (StartsWithI_W(lpSubKey, L"WOW6432Node\\PIXELA")) {
            tail = lpSubKey + wcslen(L"WOW6432Node\\PIXELA");
        } else if (StartsWithI_W(lpSubKey, L"PIXELA")) {
            tail = lpSubKey + wcslen(L"PIXELA");
        }
    }
    if (!tail || (*tail != L'\0' && *tail != L'\\')) return FALSE;
    *outRoot = HKEY_CURRENT_USER;
    _snwprintf_s(outBuf, cap, _TRUNCATE, L"%s%s", REG_TARGET_PREFIX_W, tail);
    return TRUE;
}

static LONG WINAPI Hook_RegOpenKeyExA(HKEY hKey, LPCSTR lpSubKey, DWORD ulOptions, REGSAM samDesired, PHKEY phkResult) {
    HKEY redirRoot;
    char redirSub[512];
    LONG res;
    if (RewritePixelaKeyA(hKey, lpSubKey, &redirRoot, redirSub, sizeof(redirSub))) {
        return real_RegOpenKeyExA(redirRoot, redirSub, ulOptions, samDesired & ~(KEY_WOW64_64KEY), phkResult);
    }
    res = real_RegOpenKeyExA(hKey, lpSubKey, ulOptions, samDesired, phkResult);
    if (res == ERROR_ACCESS_DENIED && (samDesired & KEY_WRITE) && lpSubKey && !StartsWithI_A(lpSubKey, "SOFTWARE\\Microsoft")) {
        res = real_RegOpenKeyExA(hKey, lpSubKey, ulOptions, (samDesired & ~KEY_WRITE) | KEY_READ, phkResult);
    }
    if (res == ERROR_SUCCESS && phkResult && (hKey == HKEY_LOCAL_MACHINE || hKey == HKEY_CURRENT_USER) && IsSoftwareOnlyA(lpSubKey)) {
        TrackSoftwareKey(*phkResult);
    }
    return res;
}

static LONG WINAPI Hook_RegOpenKeyExW(HKEY hKey, LPCWSTR lpSubKey, DWORD ulOptions, REGSAM samDesired, PHKEY phkResult) {
    HKEY redirRoot;
    WCHAR redirSub[512];
    LONG res;
    if (RewritePixelaKeyW(hKey, lpSubKey, &redirRoot, redirSub, sizeof(redirSub))) {
        return real_RegOpenKeyExW(redirRoot, redirSub, ulOptions, samDesired & ~(KEY_WOW64_64KEY), phkResult);
    }
    res = real_RegOpenKeyExW(hKey, lpSubKey, ulOptions, samDesired, phkResult);
    if (res == ERROR_ACCESS_DENIED && (samDesired & KEY_WRITE) && lpSubKey && !StartsWithI_W(lpSubKey, L"SOFTWARE\\Microsoft")) {
        res = real_RegOpenKeyExW(hKey, lpSubKey, ulOptions, (samDesired & ~KEY_WRITE) | KEY_READ, phkResult);
    }
    if (res == ERROR_SUCCESS && phkResult && (hKey == HKEY_LOCAL_MACHINE || hKey == HKEY_CURRENT_USER) && IsSoftwareOnlyW(lpSubKey)) {
        TrackSoftwareKey(*phkResult);
    }
    return res;
}

static LONG WINAPI Hook_RegCreateKeyExA(HKEY hKey, LPCSTR lpSubKey, DWORD Reserved, LPSTR lpClass, DWORD dwOptions, REGSAM samDesired, LPSECURITY_ATTRIBUTES lpSecurityAttributes, PHKEY phkResult, LPDWORD lpdwDisposition) {
    HKEY redirRoot;
    char redirSub[512];
    LONG res;
    if (RewritePixelaKeyA(hKey, lpSubKey, &redirRoot, redirSub, sizeof(redirSub))) {
        return real_RegCreateKeyExA(redirRoot, redirSub, Reserved, lpClass, dwOptions, samDesired & ~(KEY_WOW64_64KEY), lpSecurityAttributes, phkResult, lpdwDisposition);
    }
    res = real_RegCreateKeyExA(hKey, lpSubKey, Reserved, lpClass, dwOptions, samDesired, lpSecurityAttributes, phkResult, lpdwDisposition);
    if (res == ERROR_ACCESS_DENIED && hKey == HKEY_CLASSES_ROOT && lpSubKey) {
        _snprintf_s(redirSub, sizeof(redirSub), _TRUNCATE, "Software\\Classes\\%s", lpSubKey);
        res = real_RegCreateKeyExA(HKEY_CURRENT_USER, redirSub, Reserved, lpClass, dwOptions, samDesired, lpSecurityAttributes, phkResult, lpdwDisposition);
    } else if (res == ERROR_ACCESS_DENIED && hKey == HKEY_LOCAL_MACHINE && lpSubKey) {
        res = real_RegOpenKeyExA(hKey, lpSubKey, 0, KEY_READ, phkResult);
        if (res == ERROR_SUCCESS && lpdwDisposition) *lpdwDisposition = REG_OPENED_EXISTING_KEY;
    }
    if (res == ERROR_SUCCESS && phkResult && (hKey == HKEY_LOCAL_MACHINE || hKey == HKEY_CURRENT_USER) && IsSoftwareOnlyA(lpSubKey)) {
        TrackSoftwareKey(*phkResult);
    }
    return res;
}

static LONG WINAPI Hook_RegCreateKeyExW(HKEY hKey, LPCWSTR lpSubKey, DWORD Reserved, LPWSTR lpClass, DWORD dwOptions, REGSAM samDesired, LPSECURITY_ATTRIBUTES lpSecurityAttributes, PHKEY phkResult, LPDWORD lpdwDisposition) {
    HKEY redirRoot;
    WCHAR redirSub[512];
    LONG res;
    if (RewritePixelaKeyW(hKey, lpSubKey, &redirRoot, redirSub, sizeof(redirSub))) {
        return real_RegCreateKeyExW(redirRoot, redirSub, Reserved, lpClass, dwOptions, samDesired & ~(KEY_WOW64_64KEY), lpSecurityAttributes, phkResult, lpdwDisposition);
    }
    res = real_RegCreateKeyExW(hKey, lpSubKey, Reserved, lpClass, dwOptions, samDesired, lpSecurityAttributes, phkResult, lpdwDisposition);
    if (res == ERROR_ACCESS_DENIED && hKey == HKEY_CLASSES_ROOT && lpSubKey) {
        _snwprintf_s(redirSub, _countof(redirSub), _TRUNCATE, L"Software\\Classes\\%s", lpSubKey);
        res = real_RegCreateKeyExW(HKEY_CURRENT_USER, redirSub, Reserved, lpClass, dwOptions, samDesired, lpSecurityAttributes, phkResult, lpdwDisposition);
    } else if (res == ERROR_ACCESS_DENIED && hKey == HKEY_LOCAL_MACHINE && lpSubKey) {
        res = real_RegOpenKeyExW(hKey, lpSubKey, 0, KEY_READ, phkResult);
        if (res == ERROR_SUCCESS && lpdwDisposition) *lpdwDisposition = REG_OPENED_EXISTING_KEY;
    }
    if (res == ERROR_SUCCESS && phkResult && (hKey == HKEY_LOCAL_MACHINE || hKey == HKEY_CURRENT_USER) && IsSoftwareOnlyW(lpSubKey)) {
        TrackSoftwareKey(*phkResult);
    }
    return res;
}

static LONG WINAPI Hook_RegOpenKeyA(HKEY hKey, LPCSTR lpSubKey, PHKEY phkResult) {
    return Hook_RegOpenKeyExA(hKey, lpSubKey, 0, KEY_READ | KEY_WRITE, phkResult);
}

static LONG WINAPI Hook_RegCloseKey(HKEY hKey) {
    UntrackSoftwareKey(hKey);
    return real_RegCloseKey(hKey);
}

/* ---- 5. Win10/11 UDF filesystem name spoof for DVDDataC.dll & VroToMpeg.dll ---- */
static BOOL IsAddressInModule(void *addr, const char *modName) {
    HMODULE hm = GetModuleHandleA(modName);
    DWORD_PTR b, e;
    if (!hm || !GetModuleSpan(hm, &b, &e)) return FALSE;
    return ((DWORD_PTR)addr >= b && (DWORD_PTR)addr < e);
}

static BOOL SptiExecIn(HANDLE hDev, const BYTE *cdb, BYTE cdbLen, DWORD xferLen, BYTE *buf) {
    SPTD_BUF req;
    DWORD br = 0;
    if (hDev == INVALID_HANDLE_VALUE || !real_DeviceIoControl) return FALSE;
    memset(&req, 0, sizeof(req));
    req.s.Length = sizeof(SCSI_PASS_THROUGH_DIRECT);
    req.s.CdbLength = cdbLen;
    req.s.SenseInfoLength = sizeof(req.sense);
    req.s.DataIn = SCSI_IOCTL_DATA_IN;
    req.s.DataTransferLength = xferLen;
    req.s.TimeOutValue = 15;
    req.s.DataBuffer = buf;
    req.s.SenseInfoOffset = offsetof(SPTD_BUF, sense);
    memcpy(req.s.Cdb, cdb, cdbLen);
    if (!real_DeviceIoControl(hDev, IOCTL_SCSI_PASS_THROUGH_DIRECT, &req, sizeof(req), &req, sizeof(req), &br, NULL)) {
        return FALSE;
    }
    return req.s.ScsiStatus == 0;
}

static BOOL SptiReadSectors(HANDLE hDev, DWORD lba, DWORD count, BYTE *buf) {
    BYTE cdb[10];
    cdb[0] = 0x28; cdb[1] = 0;
    cdb[2] = (BYTE)(lba >> 24); cdb[3] = (BYTE)(lba >> 16);
    cdb[4] = (BYTE)(lba >> 8);  cdb[5] = (BYTE)(lba);
    cdb[6] = 0;
    cdb[7] = (BYTE)(count >> 8); cdb[8] = (BYTE)(count);
    cdb[9] = 0;
    return SptiExecIn(hDev, cdb, 10, count * 2048u, buf);
}

static HANDLE OpenOpticalRawHandle(char drv, DWORD access) {
    char devPath[16];
    HANDLE h;
    _snprintf_s(devPath, sizeof(devPath), _TRUNCATE, "\\\\.\\%c:", drv);
    h = real_CreateFileA(devPath, access, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    if (h == INVALID_HANDLE_VALUE && GetLastError() == ERROR_ACCESS_DENIED && (access & GENERIC_WRITE)) {
        h = real_CreateFileA(devPath, access & ~GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    }
    return h;
}

static int FindExistingSonyDevByDrive(char drv) {
    int i;
    for (i = 0; i < g_numSonyDevs; i++) {
        if (g_sonyDevs[i].active && g_sonyDevs[i].driveLetter == drv) return i;
    }
    return -1;
}

static void RefreshSonyDevices(BOOL force) {
    DWORD now = GetTickCount();
    char drives[256];
    DWORD len;
    const char *p;
    int i;

    EnterCriticalSection(&g_ddxCs);
    if (!force && g_sonyScanned && (now - g_lastSonyScanTick) < 3000) {
        LeaveCriticalSection(&g_ddxCs);
        return;
    }

    /* Validate existing keepalive handles first; keep valid Sony ones open to preserve 0ms re-opens */
    for (i = 0; i < g_numSonyDevs; i++) {
        char root[8];
        BYTE inq[36];
        BYTE cdb[6] = { 0x12, 0, 0, 0, sizeof(inq), 0 };
        if (!g_sonyDevs[i].active) continue;
        _snprintf_s(root, sizeof(root), _TRUNCATE, "%c:\\", g_sonyDevs[i].driveLetter);
        if (GetDriveTypeA(root) != DRIVE_CDROM || !SptiExecIn(g_sonyDevs[i].hRawKeepalive, cdb, 6, sizeof(inq), inq)) {
            if (g_sonyDevs[i].hRawKeepalive != INVALID_HANDLE_VALUE) {
                real_CloseHandle(g_sonyDevs[i].hRawKeepalive);
                g_sonyDevs[i].hRawKeepalive = INVALID_HANDLE_VALUE;
            }
            g_sonyDevs[i].active = FALSE;
            g_sonyDevs[i].tmpfsProbed = FALSE;
            g_sonyDevs[i].hasTmpfs = FALSE;
            g_sonyDevs[i].nvfiles = 0;
            g_sonyDevs[i].gen++;
        }
    }
    /* Compact active entries */
    {
        int w = 0;
        for (i = 0; i < g_numSonyDevs; i++) {
            if (g_sonyDevs[i].active) {
                if (w != i) g_sonyDevs[w] = g_sonyDevs[i];
                w++;
            }
        }
        for (i = w; i < MAX_SONY_DEVS; i++) {
            memset(&g_sonyDevs[i], 0, sizeof(SONY_DEV));
            g_sonyDevs[i].hRawKeepalive = INVALID_HANDLE_VALUE;
        }
        g_numSonyDevs = w;
    }

    len = GetLogicalDriveStringsA(sizeof(drives) - 1, drives);
    for (p = drives; len > 0 && *p && g_numSonyDevs < MAX_SONY_DEVS; p += strlen(p) + 1) {
        char drv;
        HANDLE h;
        BYTE inq[36];
        BYTE cdb[6] = { 0x12, 0, 0, 0, sizeof(inq), 0 };
        if (GetDriveTypeA(p) != DRIVE_CDROM) continue;
        drv = (char)toupper((unsigned char)p[0]);
        if (FindExistingSonyDevByDrive(drv) >= 0) continue;

        h = OpenOpticalRawHandle(drv, GENERIC_READ | GENERIC_WRITE);
        if (h == INVALID_HANDLE_VALUE) continue;
        memset(inq, 0, sizeof(inq));
        if (SptiExecIn(h, cdb, 6, sizeof(inq), inq) && memcmp(inq + 8, "SONY", 4) == 0) {
            SONY_DEV *d = &g_sonyDevs[g_numSonyDevs];
            DWORD prevGen = d->gen;
            memset(d, 0, sizeof(*d));
            d->active = TRUE;
            d->gen = prevGen + 1;
            d->driveLetter = drv;
            memcpy(d->vendor, inq + 8, 8);
            memcpy(d->product, inq + 16, 16);
            memcpy(d->rev, inq + 32, 4);
            d->hRawKeepalive = h;
            g_numSonyDevs++;
        } else {
            real_CloseHandle(h);
        }
    }
    g_sonyScanned = TRUE;
    g_lastSonyScanTick = GetTickCount();
    LeaveCriticalSection(&g_ddxCs);
}

static char GetSonyDriveLetter(int idx) {
    char drv = 0;
    if (idx < 0 || idx >= MAX_SONY_DEVS) return 0;
    if (idx == 0) RefreshSonyDevices(FALSE);
    EnterCriticalSection(&g_ddxCs);
    if (idx < g_numSonyDevs && g_sonyDevs[idx].active) {
        drv = g_sonyDevs[idx].driveLetter;
    }
    LeaveCriticalSection(&g_ddxCs);
    return drv;
}

static void CloseKeepaliveForDev(int idx) {
    EnterCriticalSection(&g_ddxCs);
    if (idx >= 0 && idx < g_numSonyDevs && g_sonyDevs[idx].active) {
        if (g_sonyDevs[idx].hRawKeepalive != INVALID_HANDLE_VALUE) {
            real_CloseHandle(g_sonyDevs[idx].hRawKeepalive);
            g_sonyDevs[idx].hRawKeepalive = INVALID_HANDLE_VALUE;
        }
        g_sonyDevs[idx].tmpfsProbed = FALSE;
        g_sonyDevs[idx].hasTmpfs = FALSE;
        g_sonyDevs[idx].nvfiles = 0;
        g_sonyDevs[idx].gen++;
    }
    LeaveCriticalSection(&g_ddxCs);
}

static HANDLE GetKeepaliveRawHandle(int idx, DWORD gen) {
    HANDLE h = INVALID_HANDLE_VALUE;
    EnterCriticalSection(&g_ddxCs);
    if (idx >= 0 && idx < g_numSonyDevs && g_sonyDevs[idx].active &&
        (gen == 0 || g_sonyDevs[idx].gen == gen)) {
        if (g_sonyDevs[idx].hRawKeepalive == INVALID_HANDLE_VALUE) {
            g_sonyDevs[idx].hRawKeepalive = OpenOpticalRawHandle(g_sonyDevs[idx].driveLetter, GENERIC_READ | GENERIC_WRITE);
        }
        h = g_sonyDevs[idx].hRawKeepalive;
    }
    LeaveCriticalSection(&g_ddxCs);
    return h;
}

static BOOL EnsureSonyTmpFs(int idx, BOOL forceReprobe) {
    HANDLE h = INVALID_HANDLE_VALUE;
    BYTE sec[2048], dvdv[2048];
    TMP_VFILE parsed[IMX_MAX_VFILES];
    int n = 0;
    BOOL hasTmp = FALSE;
    DWORD gen = 0;

    if (idx < 0 || idx >= MAX_SONY_DEVS) return FALSE;
    EnterCriticalSection(&g_ddxCs);
    if (idx >= g_numSonyDevs || !g_sonyDevs[idx].active) {
        LeaveCriticalSection(&g_ddxCs);
        return FALSE;
    }
    if (!forceReprobe && g_sonyDevs[idx].tmpfsProbed) {
        hasTmp = g_sonyDevs[idx].hasTmpfs;
        LeaveCriticalSection(&g_ddxCs);
        return hasTmp;
    }
    gen = g_sonyDevs[idx].gen;
    if (g_sonyDevs[idx].hRawKeepalive == INVALID_HANDLE_VALUE) {
        g_sonyDevs[idx].hRawKeepalive = OpenOpticalRawHandle(g_sonyDevs[idx].driveLetter, GENERIC_READ | GENERIC_WRITE);
    }
    h = g_sonyDevs[idx].hRawKeepalive;
    LeaveCriticalSection(&g_ddxCs);

    if (h != INVALID_HANDLE_VALUE) {
        DWORD priLba = 0, bakLba = 0;
        memset(dvdv, 0, sizeof(dvdv));
        if (SptiReadSectors(h, 0x2C0, 1, sec) || SptiReadSectors(h, 0x2E0, 1, sec)) {
            if (memcmp(sec, "TMPVMGI-ANCP", 12) == 0) {
                priLba = ImxBe32(sec + 0x10);
                bakLba = ImxBe32(sec + 0x14);
            } else if (memcmp(sec, "DVDV-TMPVMGI", 12) == 0) {
                /* Direct DVDV-TMPVMGI layout (e.g. DVD+RW) */
                memcpy(dvdv, sec, sizeof(dvdv));
            }
        }
        if (dvdv[0] == 0 && priLba) {
            if (!SptiReadSectors(h, priLba, 1, dvdv) && bakLba) {
                SptiReadSectors(h, bakLba, 1, dvdv);
            }
        }
        n = ImxParseTmpVmgi(dvdv, parsed, IMX_MAX_VFILES);
        hasTmp = (n > 0);
    }

    EnterCriticalSection(&g_ddxCs);
    if (idx < g_numSonyDevs && g_sonyDevs[idx].active && g_sonyDevs[idx].gen == gen) {
        g_sonyDevs[idx].tmpfsProbed = TRUE;
        g_sonyDevs[idx].hasTmpfs = hasTmp;
        g_sonyDevs[idx].nvfiles = n;
        if (n > 0) memcpy(g_sonyDevs[idx].vfiles, parsed, (size_t)n * sizeof(TMP_VFILE));
    }
    LeaveCriticalSection(&g_ddxCs);
    return hasTmp;
}

static BOOL MapDdxToDrivePath(char drv, const char *rel, char *outPath, size_t outCap) {
    if (!drv) return FALSE;
    while (*rel == '\\' || *rel == '/') rel++;
    if (*rel) {
        _snprintf_s(outPath, outCap, _TRUNCATE, "%c:\\%s", drv, rel);
    } else {
        _snprintf_s(outPath, outCap, _TRUNCATE, "%c:\\", drv);
    }
    return TRUE;
}

static void NormalizeSlashBack(const char *in, char *out, size_t outCap) {
    size_t i = 0;
    while (*in == '\\' || *in == '/') in++;
    while (*in && i + 1 < outCap) {
        out[i++] = (*in == '/') ? '\\' : *in;
        in++;
    }
    out[i] = '\0';
}

static void FillFindDataForVFile(LPWIN32_FIND_DATAA fd, const TMP_VFILE *vf) {
    const char *base = strrchr(vf->name, '\\');
    const char *fname = base ? base + 1 : vf->name;
    memset(fd, 0, sizeof(*fd));
    fd->dwFileAttributes = FILE_ATTRIBUTE_READONLY;
    fd->nFileSizeHigh = (DWORD)(vf->sizeBytes >> 32);
    fd->nFileSizeLow = (DWORD)(vf->sizeBytes & 0xFFFFFFFFu);
    strcpy_s(fd->cFileName, MAX_PATH, fname);
    strcpy_s(fd->cAlternateFileName, 14, fname);
}

static void RegisterRawDdxHandle(HANDLE h, int devIdx, DWORD gen) {
    int i;
    if (h == INVALID_HANDLE_VALUE || !h) return;
    EnterCriticalSection(&g_ddxCs);
    for (i = 0; i < MAX_RAW_DDX_HANDLES; i++) {
        if (g_rawDdxHandles[i].h == NULL || g_rawDdxHandles[i].h == h) {
            if (g_rawDdxHandles[i].h == NULL) InterlockedIncrement(&g_activeRawDdx);
            g_rawDdxHandles[i].h = h;
            g_rawDdxHandles[i].devIdx = devIdx;
            g_rawDdxHandles[i].gen = gen;
            break;
        }
    }
    LeaveCriticalSection(&g_ddxCs);
}

static int LookupRawDdxHandle(HANDLE h, BOOL remove) {
    int i, found = -1;
    if (InterlockedCompareExchange(&g_activeRawDdx, 0, 0) == 0) return -1;
    EnterCriticalSection(&g_ddxCs);
    for (i = 0; i < MAX_RAW_DDX_HANDLES; i++) {
        if (g_rawDdxHandles[i].h == h) {
            found = g_rawDdxHandles[i].devIdx;
            if (remove) {
                g_rawDdxHandles[i].h = NULL;
                InterlockedDecrement(&g_activeRawDdx);
            }
            break;
        }
    }
    LeaveCriticalSection(&g_ddxCs);
    return found;
}

static VFILE_HANDLE *FindVFileSlot(HANDLE h, BOOL remove) {
    int i;
    VFILE_HANDLE *res = NULL;
    if (InterlockedCompareExchange(&g_activeVFiles, 0, 0) == 0) return NULL;
    EnterCriticalSection(&g_ddxCs);
    for (i = 0; i < MAX_VFILE_HANDLES; i++) {
        if (g_vfileHandles[i] == (VFILE_HANDLE *)h) {
            res = g_vfileHandles[i];
            if (remove) {
                g_vfileHandles[i] = NULL;
                InterlockedDecrement(&g_activeVFiles);
            }
            break;
        }
    }
    LeaveCriticalSection(&g_ddxCs);
    return res;
}

static VFIND_HANDLE *FindVFindSlot(HANDLE h, BOOL remove) {
    int i;
    VFIND_HANDLE *res = NULL;
    if (InterlockedCompareExchange(&g_activeVFinds, 0, 0) == 0) return NULL;
    EnterCriticalSection(&g_ddxCs);
    for (i = 0; i < MAX_VFIND_HANDLES; i++) {
        if (g_vfindHandles[i] == (VFIND_HANDLE *)h) {
            res = g_vfindHandles[i];
            if (remove) {
                g_vfindHandles[i] = NULL;
                InterlockedDecrement(&g_activeVFinds);
            }
            break;
        }
    }
    LeaveCriticalSection(&g_ddxCs);
    return res;
}

static BOOL AdvanceVFind(VFIND_HANDLE *vfh, LPWIN32_FIND_DATAA fd) {
    BOOL found = FALSE;
    EnterCriticalSection(&g_ddxCs);
    if (vfh->devIdx >= 0 && vfh->devIdx < g_numSonyDevs &&
        g_sonyDevs[vfh->devIdx].active && g_sonyDevs[vfh->devIdx].gen == vfh->gen) {
        SONY_DEV *d = &g_sonyDevs[vfh->devIdx];
        if (vfh->nextPos < 0) {
            vfh->nextPos = 0;
            if (ImxWildcardMatchI(vfh->pat, "VIDEO_TS")) {
                memset(fd, 0, sizeof(*fd));
                fd->dwFileAttributes = FILE_ATTRIBUTE_DIRECTORY | FILE_ATTRIBUTE_READONLY;
                strcpy_s(fd->cFileName, MAX_PATH, "VIDEO_TS");
                strcpy_s(fd->cAlternateFileName, 14, "VIDEO_TS");
                found = TRUE;
            }
        }
        while (!found && vfh->nextPos < d->nvfiles) {
            const TMP_VFILE *vf = &d->vfiles[vfh->nextPos++];
            if (ImxWildcardMatchI(vfh->pat, vf->name)) {
                FillFindDataForVFile(fd, vf);
                found = TRUE;
            }
        }
    }
    LeaveCriticalSection(&g_ddxCs);
    return found;
}

static BOOL WINAPI Hook_GetVolumeInformationA(
    LPCSTR lpRootPathName,
    LPSTR lpVolumeNameBuffer, DWORD nVolumeNameSize,
    LPDWORD lpVolumeSerialNumber, LPDWORD lpMaximumComponentLength,
    LPDWORD lpFileSystemFlags,
    LPSTR lpFileSystemNameBuffer, DWORD nFileSystemNameSize)
{
    void *retAddr = _ReturnAddress();
    int idx = -1;
    const char *sub = NULL;
    BOOL ok;

    if (ImxMatchDdxPathA(lpRootPathName, &idx, &sub)) {
        char drv = GetSonyDriveLetter(idx);
        char root[8];
        if (!drv) {
            SetLastError(ERROR_PATH_NOT_FOUND);
            return FALSE;
        }
        _snprintf_s(root, sizeof(root), _TRUNCATE, "%c:\\", drv);
        ok = real_GetVolumeInfoA(root, lpVolumeNameBuffer, nVolumeNameSize,
                                 lpVolumeSerialNumber, lpMaximumComponentLength,
                                 lpFileSystemFlags, lpFileSystemNameBuffer, nFileSystemNameSize);
        if (!ok && EnsureSonyTmpFs(idx, FALSE)) {
            if (lpVolumeNameBuffer && nVolumeNameSize > 0)
                strcpy_s(lpVolumeNameBuffer, nVolumeNameSize, "DVD_VIDEO_TMP");
            if (lpVolumeSerialNumber) *lpVolumeSerialNumber = 0x534F4E59u;
            if (lpMaximumComponentLength) *lpMaximumComponentLength = 255;
            if (lpFileSystemFlags) *lpFileSystemFlags = FILE_READ_ONLY_VOLUME;
            if (lpFileSystemNameBuffer && nFileSystemNameSize > 0)
                strcpy_s(lpFileSystemNameBuffer, nFileSystemNameSize, "CDFS");
            SetLastError(NO_ERROR);
            return TRUE;
        }
    } else {
        ok = real_GetVolumeInfoA(lpRootPathName, lpVolumeNameBuffer, nVolumeNameSize,
                                 lpVolumeSerialNumber, lpMaximumComponentLength,
                                 lpFileSystemFlags, lpFileSystemNameBuffer, nFileSystemNameSize);
    }
    if (ok && lpFileSystemNameBuffer && nFileSystemNameSize >= 7) {
        if (IsAddressInModule(retAddr, "DVDDataC.dll") ||
            IsAddressInModule(retAddr, "VroToMpeg.dll")) {
            if (_stricmp(lpFileSystemNameBuffer, "UDF") == 0) {
                strcpy_s(lpFileSystemNameBuffer, nFileSystemNameSize, "UDFFS2");
            }
        }
    }
    return ok;
}

static HANDLE WINAPI Hook_CreateFileA(
    LPCSTR lpFileName, DWORD dwDesiredAccess, DWORD dwShareMode,
    LPSECURITY_ATTRIBUTES lpSecurityAttributes, DWORD dwCreationDisposition,
    DWORD dwFlagsAndAttributes, HANDLE hTemplateFile)
{
    int idx = -1;
    const char *sub = NULL;
    if (ImxMatchDdxPathA(lpFileName, &idx, &sub)) {
        char drv = GetSonyDriveLetter(idx);
        char rel[MAX_PATH];
        DWORD gen = 0;
        if (!drv) {
            SetLastError(ERROR_FILE_NOT_FOUND);
            return INVALID_HANDLE_VALUE;
        }
        if (*sub == '\0') {
            HANDLE hRaw = OpenOpticalRawHandle(drv, dwDesiredAccess);
            if (hRaw != INVALID_HANDLE_VALUE) {
                EnterCriticalSection(&g_ddxCs);
                gen = g_sonyDevs[idx].gen;
                LeaveCriticalSection(&g_ddxCs);
                RegisterRawDdxHandle(hRaw, idx, gen);
            }
            return hRaw;
        }
        NormalizeSlashBack(sub, rel, sizeof(rel));
        if (rel[0] == '\0') {
            SetLastError(ERROR_ACCESS_DENIED);
            return INVALID_HANDLE_VALUE;
        }
        if (EnsureSonyTmpFs(idx, FALSE)) {
            TMP_VFILE match;
            BOOL found = FALSE;
            int i;
            if ((dwDesiredAccess & GENERIC_WRITE) ||
                (dwCreationDisposition != OPEN_EXISTING && dwCreationDisposition != OPEN_ALWAYS)) {
                SetLastError(ERROR_ACCESS_DENIED);
                return INVALID_HANDLE_VALUE;
            }
            EnterCriticalSection(&g_ddxCs);
            if (idx < g_numSonyDevs && g_sonyDevs[idx].active) {
                gen = g_sonyDevs[idx].gen;
                for (i = 0; i < g_sonyDevs[idx].nvfiles; i++) {
                    if (_stricmp(g_sonyDevs[idx].vfiles[i].name, rel) == 0) {
                        match = g_sonyDevs[idx].vfiles[i];
                        found = TRUE;
                        break;
                    }
                }
            }
            LeaveCriticalSection(&g_ddxCs);
            if (!found) {
                SetLastError(ERROR_FILE_NOT_FOUND);
                return INVALID_HANDLE_VALUE;
            }
            {
                VFILE_HANDLE *vh = (VFILE_HANDLE *)HeapAlloc(GetProcessHeap(), HEAP_ZERO_MEMORY, sizeof(VFILE_HANDLE));
                BOOL registered = FALSE;
                if (!vh) { SetLastError(ERROR_NOT_ENOUGH_MEMORY); return INVALID_HANDLE_VALUE; }
                vh->devIdx = idx;
                vh->gen = gen;
                vh->vf = match;
                vh->pos = 0;
                EnterCriticalSection(&g_ddxCs);
                for (i = 0; i < MAX_VFILE_HANDLES; i++) {
                    if (g_vfileHandles[i] == NULL) {
                        g_vfileHandles[i] = vh;
                        InterlockedIncrement(&g_activeVFiles);
                        registered = TRUE;
                        break;
                    }
                }
                LeaveCriticalSection(&g_ddxCs);
                if (!registered) {
                    HeapFree(GetProcessHeap(), 0, vh);
                    SetLastError(ERROR_TOO_MANY_OPEN_FILES);
                    return INVALID_HANDLE_VALUE;
                }
                SetLastError(NO_ERROR);
                return (HANDLE)vh;
            }
        } else {
            char mapped[MAX_PATH];
            MapDdxToDrivePath(drv, rel, mapped, sizeof(mapped));
            return real_CreateFileA(mapped, dwDesiredAccess, dwShareMode, lpSecurityAttributes,
                                    dwCreationDisposition, dwFlagsAndAttributes, hTemplateFile);
        }
    }
    return real_CreateFileA(lpFileName, dwDesiredAccess, dwShareMode, lpSecurityAttributes,
                            dwCreationDisposition, dwFlagsAndAttributes, hTemplateFile);
}

static DWORD WINAPI Hook_GetFileSize(HANDLE hFile, LPDWORD lpFileSizeHigh) {
    VFILE_HANDLE *vh = FindVFileSlot(hFile, FALSE);
    if (vh) {
        ULONGLONG sz;
        EnterCriticalSection(&g_ddxCs);
        sz = vh->vf.sizeBytes;
        LeaveCriticalSection(&g_ddxCs);
        if (lpFileSizeHigh) *lpFileSizeHigh = (DWORD)(sz >> 32);
        SetLastError(NO_ERROR);
        return (DWORD)(sz & 0xFFFFFFFFu);
    }
    return real_GetFileSize(hFile, lpFileSizeHigh);
}

static DWORD WINAPI Hook_SetFilePointer(HANDLE hFile, LONG lDistanceToMove, PLONG lpDistanceToMoveHigh, DWORD dwMoveMethod) {
    VFILE_HANDLE *vh = FindVFileSlot(hFile, FALSE);
    if (vh) {
        LONGLONG delta, base = 0, nextPos;
        EnterCriticalSection(&g_ddxCs);
        if (lpDistanceToMoveHigh) {
            delta = ((LONGLONG)*lpDistanceToMoveHigh << 32) | (ULONG)lDistanceToMove;
        } else if (dwMoveMethod == FILE_BEGIN) {
            delta = (LONGLONG)(ULONG)lDistanceToMove;
        } else {
            delta = (LONGLONG)lDistanceToMove;
        }
        if (dwMoveMethod == FILE_CURRENT) base = (LONGLONG)vh->pos;
        else if (dwMoveMethod == FILE_END) base = (LONGLONG)vh->vf.sizeBytes;
        nextPos = base + delta;
        if (nextPos < 0) {
            LeaveCriticalSection(&g_ddxCs);
            SetLastError(ERROR_NEGATIVE_SEEK);
            return INVALID_SET_FILE_POINTER;
        }
        vh->pos = (ULONGLONG)nextPos;
        LeaveCriticalSection(&g_ddxCs);
        if (lpDistanceToMoveHigh) *lpDistanceToMoveHigh = (LONG)((ULONGLONG)nextPos >> 32);
        SetLastError(NO_ERROR);
        return (DWORD)((ULONGLONG)nextPos & 0xFFFFFFFFu);
    }
    return real_SetFilePointer(hFile, lDistanceToMove, lpDistanceToMoveHigh, dwMoveMethod);
}

static BOOL WINAPI Hook_ReadFile(HANDLE hFile, LPVOID lpBuffer, DWORD nNumberOfBytesToRead, LPDWORD lpNumberOfBytesRead, LPOVERLAPPED lpOverlapped) {
    VFILE_HANDLE *vh = FindVFileSlot(hFile, FALSE);
    if (vh) {
        ULONGLONG curPos, fileSize;
        DWORD startLba, devGen, done = 0, rem;
        int devIdx;
        HANDLE hRaw;
        BYTE sec[2048];
        if (lpNumberOfBytesRead) *lpNumberOfBytesRead = 0;
        if (!lpBuffer && nNumberOfBytesToRead > 0) {
            SetLastError(ERROR_INVALID_PARAMETER);
            return FALSE;
        }
        EnterCriticalSection(&g_ddxCs);
        devIdx = vh->devIdx;
        devGen = vh->gen;
        startLba = vh->vf.startLba;
        fileSize = vh->vf.sizeBytes;
        curPos = lpOverlapped ? (((ULONGLONG)lpOverlapped->OffsetHigh << 32) | lpOverlapped->Offset) : vh->pos;
        LeaveCriticalSection(&g_ddxCs);

        hRaw = GetKeepaliveRawHandle(devIdx, devGen);
        if (hRaw == INVALID_HANDLE_VALUE) {
            SetLastError(ERROR_NOT_READY);
            return FALSE;
        }
        if (curPos >= fileSize || nNumberOfBytesToRead == 0) {
            SetLastError(NO_ERROR);
            return TRUE;
        }
        {
            ULONGLONG avail = fileSize - curPos;
            rem = (avail < (ULONGLONG)nNumberOfBytesToRead) ? (DWORD)avail : nNumberOfBytesToRead;
        }
        while (done < rem) {
            DWORD lba = startLba + (DWORD)((curPos + done) / 2048ULL);
            DWORD off = (DWORD)((curPos + done) % 2048ULL);
            DWORD chunk = 2048u - off;
            if (chunk > rem - done) chunk = rem - done;
            if (off == 0 && (rem - done) >= 2048u) {
                DWORD secs = (rem - done) / 2048u;
                if (secs > 16u) secs = 16u;
                if (!SptiReadSectors(hRaw, lba, secs, (BYTE *)lpBuffer + done)) {
                    SetLastError(ERROR_CRC);
                    if (lpNumberOfBytesRead) *lpNumberOfBytesRead = done;
                    return FALSE;
                }
                done += secs * 2048u;
            } else {
                if (!SptiReadSectors(hRaw, lba, 1, sec)) {
                    SetLastError(ERROR_CRC);
                    if (lpNumberOfBytesRead) *lpNumberOfBytesRead = done;
                    return FALSE;
                }
                memcpy((BYTE *)lpBuffer + done, sec + off, chunk);
                done += chunk;
            }
        }
        if (!lpOverlapped) {
            EnterCriticalSection(&g_ddxCs);
            vh->pos = curPos + done;
            LeaveCriticalSection(&g_ddxCs);
        }
        if (lpNumberOfBytesRead) *lpNumberOfBytesRead = done;
        SetLastError(NO_ERROR);
        return TRUE;
    }
    return real_ReadFile(hFile, lpBuffer, nNumberOfBytesToRead, lpNumberOfBytesRead, lpOverlapped);
}

static BOOL WINAPI Hook_CloseHandle(HANDLE hObject) {
    VFILE_HANDLE *vh = FindVFileSlot(hObject, TRUE);
    if (vh) {
        HeapFree(GetProcessHeap(), 0, vh);
        return TRUE;
    }
    LookupRawDdxHandle(hObject, TRUE);
    return real_CloseHandle(hObject);
}

static HANDLE WINAPI Hook_FindFirstFileA(LPCSTR lpFileName, LPWIN32_FIND_DATAA lpFindFileData) {
    int idx = -1;
    const char *sub = NULL;
    if (ImxMatchDdxPathA(lpFileName, &idx, &sub)) {
        char drv = GetSonyDriveLetter(idx);
        char pat[MAX_PATH];
        if (!drv || !lpFindFileData) {
            SetLastError(ERROR_FILE_NOT_FOUND);
            return INVALID_HANDLE_VALUE;
        }
        NormalizeSlashBack(sub, pat, sizeof(pat));
        if (EnsureSonyTmpFs(idx, FALSE)) {
            VFIND_HANDLE *vfh = (VFIND_HANDLE *)HeapAlloc(GetProcessHeap(), HEAP_ZERO_MEMORY, sizeof(VFIND_HANDLE));
            int i;
            BOOL registered = FALSE;
            if (!vfh) { SetLastError(ERROR_NOT_ENOUGH_MEMORY); return INVALID_HANDLE_VALUE; }
            EnterCriticalSection(&g_ddxCs);
            vfh->devIdx = idx;
            vfh->gen = g_sonyDevs[idx].gen;
            vfh->nextPos = -1;
            strcpy_s(vfh->pat, MAX_PATH, pat);
            LeaveCriticalSection(&g_ddxCs);
            if (!AdvanceVFind(vfh, lpFindFileData)) {
                HeapFree(GetProcessHeap(), 0, vfh);
                SetLastError(ERROR_FILE_NOT_FOUND);
                return INVALID_HANDLE_VALUE;
            }
            EnterCriticalSection(&g_ddxCs);
            for (i = 0; i < MAX_VFIND_HANDLES; i++) {
                if (g_vfindHandles[i] == NULL) {
                    g_vfindHandles[i] = vfh;
                    InterlockedIncrement(&g_activeVFinds);
                    registered = TRUE;
                    break;
                }
            }
            LeaveCriticalSection(&g_ddxCs);
            if (!registered) {
                HeapFree(GetProcessHeap(), 0, vfh);
                SetLastError(ERROR_TOO_MANY_OPEN_FILES);
                return INVALID_HANDLE_VALUE;
            }
            SetLastError(NO_ERROR);
            return (HANDLE)vfh;
        } else {
            char mapped[MAX_PATH];
            MapDdxToDrivePath(drv, pat, mapped, sizeof(mapped));
            return real_FindFirstFileA(mapped, lpFindFileData);
        }
    }
    return real_FindFirstFileA(lpFileName, lpFindFileData);
}

static BOOL WINAPI Hook_FindNextFileA(HANDLE hFindFile, LPWIN32_FIND_DATAA lpFindFileData) {
    VFIND_HANDLE *vfh = FindVFindSlot(hFindFile, FALSE);
    if (vfh) {
        if (!lpFindFileData) { SetLastError(ERROR_INVALID_PARAMETER); return FALSE; }
        if (AdvanceVFind(vfh, lpFindFileData)) {
            SetLastError(NO_ERROR);
            return TRUE;
        }
        SetLastError(ERROR_NO_MORE_FILES);
        return FALSE;
    }
    return real_FindNextFileA(hFindFile, lpFindFileData);
}

static BOOL WINAPI Hook_FindClose(HANDLE hFindFile) {
    VFIND_HANDLE *vfh = FindVFindSlot(hFindFile, TRUE);
    if (vfh) {
        HeapFree(GetProcessHeap(), 0, vfh);
        return TRUE;
    }
    return real_FindClose(hFindFile);
}

static DWORD WINAPI Hook_GetFileAttributesA(LPCSTR lpFileName) {
    int idx = -1;
    const char *sub = NULL;
    if (ImxMatchDdxPathA(lpFileName, &idx, &sub)) {
        char drv = GetSonyDriveLetter(idx);
        char rel[MAX_PATH];
        if (!drv) {
            SetLastError(ERROR_PATH_NOT_FOUND);
            return INVALID_FILE_ATTRIBUTES;
        }
        NormalizeSlashBack(sub, rel, sizeof(rel));
        if (EnsureSonyTmpFs(idx, FALSE)) {
            int i;
            DWORD attr = INVALID_FILE_ATTRIBUTES;
            if (rel[0] == '\0' || _stricmp(rel, "VIDEO_TS") == 0) {
                return FILE_ATTRIBUTE_DIRECTORY | FILE_ATTRIBUTE_READONLY;
            }
            EnterCriticalSection(&g_ddxCs);
            if (idx < g_numSonyDevs && g_sonyDevs[idx].active) {
                for (i = 0; i < g_sonyDevs[idx].nvfiles; i++) {
                    if (_stricmp(g_sonyDevs[idx].vfiles[i].name, rel) == 0) {
                        attr = FILE_ATTRIBUTE_READONLY;
                        break;
                    }
                }
            }
            LeaveCriticalSection(&g_ddxCs);
            if (attr == INVALID_FILE_ATTRIBUTES) SetLastError(ERROR_FILE_NOT_FOUND);
            return attr;
        } else {
            char mapped[MAX_PATH];
            MapDdxToDrivePath(drv, rel, mapped, sizeof(mapped));
            return real_GetFileAttributesA(mapped);
        }
    }
    return real_GetFileAttributesA(lpFileName);
}

static BOOL WINAPI Hook_CopyFileA(LPCSTR lpExistingFileName, LPCSTR lpNewFileName, BOOL bFailIfExists) {
    int idx = -1;
    const char *sub = NULL;
    if (ImxMatchDdxPathA(lpExistingFileName, &idx, &sub)) {
        char drv = GetSonyDriveLetter(idx);
        char rel[MAX_PATH];
        if (!drv) {
            SetLastError(ERROR_FILE_NOT_FOUND);
            return FALSE;
        }
        NormalizeSlashBack(sub, rel, sizeof(rel));
        if (EnsureSonyTmpFs(idx, FALSE)) {
            HANDLE hSrc, hDst;
            BYTE *buf;
            DWORD nr = 0, nw = 0;
            BOOL ok = TRUE;
            DWORD err = 0;
            hSrc = Hook_CreateFileA(lpExistingFileName, GENERIC_READ, FILE_SHARE_READ, NULL, OPEN_EXISTING, 0, NULL);
            if (hSrc == INVALID_HANDLE_VALUE) return FALSE;
            hDst = real_CreateFileA(lpNewFileName, GENERIC_WRITE, 0, NULL,
                                    bFailIfExists ? CREATE_NEW : CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
            if (hDst == INVALID_HANDLE_VALUE) {
                err = GetLastError();
                Hook_CloseHandle(hSrc);
                SetLastError(err);
                return FALSE;
            }
            buf = (BYTE *)HeapAlloc(GetProcessHeap(), 0, 32768);
            if (!buf) {
                Hook_CloseHandle(hSrc);
                real_CloseHandle(hDst);
                DeleteFileA(lpNewFileName);
                SetLastError(ERROR_NOT_ENOUGH_MEMORY);
                return FALSE;
            }
            for (;;) {
                if (!Hook_ReadFile(hSrc, buf, 32768, &nr, NULL)) {
                    err = GetLastError();
                    ok = FALSE;
                    break;
                }
                if (nr == 0) break;
                if (!WriteFile(hDst, buf, nr, &nw, NULL) || nw != nr) {
                    err = GetLastError();
                    ok = FALSE;
                    break;
                }
            }
            HeapFree(GetProcessHeap(), 0, buf);
            Hook_CloseHandle(hSrc);
            real_CloseHandle(hDst);
            if (!ok) {
                DeleteFileA(lpNewFileName);
                SetLastError(err ? err : ERROR_READ_FAULT);
            }
            return ok;
        } else {
            char mapped[MAX_PATH];
            MapDdxToDrivePath(drv, rel, mapped, sizeof(mapped));
            return real_CopyFileA(mapped, lpNewFileName, bFailIfExists);
        }
    }
    return real_CopyFileA(lpExistingFileName, lpNewFileName, bFailIfExists);
}

static BOOL WINAPI Hook_DeviceIoControl(
    HANDLE hDevice, DWORD dwIoControlCode,
    LPVOID lpInBuffer, DWORD nInBufferSize,
    LPVOID lpOutBuffer, DWORD nOutBufferSize,
    LPDWORD lpBytesReturned, LPOVERLAPPED lpOverlapped)
{
    int devIdx = LookupRawDdxHandle(hDevice, FALSE);
    if (devIdx >= 0) {
        if ((dwIoControlCode == 0xD0566258u || dwIoControlCode == 0xD0566250u) &&
            lpOutBuffer && nOutBufferSize >= 0x24u) {
            BYTE *o = (BYTE *)lpOutBuffer;
            memset(o, 0, nOutBufferSize);
            EnterCriticalSection(&g_ddxCs);
            if (devIdx < g_numSonyDevs && g_sonyDevs[devIdx].active) {
                memcpy(o + 0x08, g_sonyDevs[devIdx].vendor, 8);
                memcpy(o + 0x10, g_sonyDevs[devIdx].product, 16);
                memcpy(o + 0x20, g_sonyDevs[devIdx].rev, 4);
            }
            LeaveCriticalSection(&g_ddxCs);
            if (lpBytesReturned) *lpBytesReturned = (nOutBufferSize < 0x3Au) ? nOutBufferSize : 0x3Au;
            SetLastError(NO_ERROR);
            return TRUE;
        }
        if (dwIoControlCode == 0xD056E24Cu && lpOutBuffer && nOutBufferSize >= 4u) {
            WORD *w = (WORD *)lpOutBuffer;
            BOOL hasTmp = EnsureSonyTmpFs(devIdx, TRUE);
            w[0] = hasTmp ? 1 : 0;
            w[1] = 0;
            if (lpBytesReturned) *lpBytesReturned = 4u;
            SetLastError(NO_ERROR);
            return TRUE;
        }
        if (dwIoControlCode == 0xD056E248u && lpOutBuffer && nOutBufferSize >= 0x20u) {
            memset(lpOutBuffer, 0, nOutBufferSize);
            memcpy(lpOutBuffer, "DVD_VIDEO_TMP", 13);
            if (lpBytesReturned) *lpBytesReturned = 0x20u;
            SetLastError(NO_ERROR);
            return TRUE;
        }
        if (dwIoControlCode == 0xD0562244u && lpOutBuffer && nOutBufferSize >= 0x12u) {
            BYTE cdb[6] = { 0x03, 0, 0, 0, 0x12, 0 };
            memset(lpOutBuffer, 0, 0x12);
            SptiExecIn(hDevice, cdb, 6, 0x12, (BYTE *)lpOutBuffer);
            if (lpBytesReturned) *lpBytesReturned = 0x12u;
            SetLastError(NO_ERROR);
            return TRUE;
        }
        if (dwIoControlCode == 0xD056620Cu && lpOutBuffer && nOutBufferSize >= 0x16u) {
            BYTE cdb[12] = { 0xAD, 0, 0, 0, 0, 0, 0, 0, 0, 0x16, 0, 0 };
            if (SptiExecIn(hDevice, cdb, 12, 0x16, (BYTE *)lpOutBuffer)) {
                if (lpBytesReturned) *lpBytesReturned = 0x16u;
                SetLastError(NO_ERROR);
                return TRUE;
            }
        }
        if (dwIoControlCode == 0xD0566210u && lpOutBuffer && nOutBufferSize >= 0x22u) {
            BYTE cdb[10] = { 0x51, 0, 0, 0, 0, 0, 0, 0, 0x22, 0 };
            if (SptiExecIn(hDevice, cdb, 10, 0x22, (BYTE *)lpOutBuffer)) {
                if (lpBytesReturned) *lpBytesReturned = 0x22u;
                SetLastError(NO_ERROR);
                return TRUE;
            }
        }
        if (dwIoControlCode == 0xD0566214u && lpInBuffer && nInBufferSize >= 4u && lpOutBuffer && nOutBufferSize >= 0x24u) {
            DWORD trk = *(const DWORD *)lpInBuffer;
            BYTE cdb[10] = {
                0x52, 0x01,
                (BYTE)(trk >> 24), (BYTE)(trk >> 16), (BYTE)(trk >> 8), (BYTE)trk,
                0, 0, 0x24, 0
            };
            if (SptiExecIn(hDevice, cdb, 10, 0x24, (BYTE *)lpOutBuffer)) {
                if (lpBytesReturned) *lpBytesReturned = 0x24u;
                SetLastError(NO_ERROR);
                return TRUE;
            }
        }
        if (dwIoControlCode == IOCTL_STORAGE_EJECT_MEDIA || dwIoControlCode == IOCTL_DISK_EJECT_MEDIA) {
            CloseKeepaliveForDev(devIdx);
        }
    }

    {
        BOOL ok = real_DeviceIoControl(hDevice, dwIoControlCode, lpInBuffer, nInBufferSize,
                                       lpOutBuffer, nOutBufferSize, lpBytesReturned, lpOverlapped);
        if (!ok && devIdx >= 0 && (dwIoControlCode == FSCTL_LOCK_VOLUME || dwIoControlCode == FSCTL_UNLOCK_VOLUME)) {
            /* Keepalive shared raw handle makes exclusive FSCTL_LOCK_VOLUME return sharing/access error */
            if (lpBytesReturned) *lpBytesReturned = 0;
            SetLastError(NO_ERROR);
            return TRUE;
        }
        return ok;
    }
}

/* ---- 6. sonypvi2.dll ISO/optical DVD media status fallback ---- */
static void RecordDvrHandle(USHORT h, LPCSTR devName) {
    int i;
    char drv = 0;
    if (devName) {
        if (isalpha((unsigned char)devName[0]) && devName[1] == ':') {
            drv = (char)toupper((unsigned char)devName[0]);
        } else if (_strnicmp(devName, "Ddx", 3) == 0 && isdigit((unsigned char)devName[3])) {
            drv = GetSonyDriveLetter(atoi(devName + 3));
        } else {
            int idx = -1;
            const char *sub = NULL;
            if (ImxMatchDdxPathA(devName, &idx, &sub)) drv = GetSonyDriveLetter(idx);
        }
    }
    EnterCriticalSection(&g_cs);
    for (i = 0; i < MAX_TRACKED_DVR; i++) {
        if (!g_dvrHandles[i].active || g_dvrHandles[i].handle == h) {
            g_dvrHandles[i].handle = h;
            g_dvrHandles[i].driveLetter = drv;
            g_dvrHandles[i].active = (drv != 0);
            break;
        }
    }
    LeaveCriticalSection(&g_cs);
}

static int __stdcall Hook_dvrOpen(LPCSTR name, USHORT *outH) {
    int r = real_dvrOpen ? real_dvrOpen(name, outH) : -1;
    if (r == 0 && outH) RecordDvrHandle(*outH, name);
    return r;
}

static int __stdcall Hook_dvrOpenEx(LPCSTR name, int mode, USHORT *outH) {
    int r = real_dvrOpenEx ? real_dvrOpenEx(name, mode, outH) : -1;
    if (r == 0 && outH) RecordDvrHandle(*outH, name);
    return r;
}

static int __stdcall Hook_dvrClose(USHORT h) {
    int i;
    EnterCriticalSection(&g_cs);
    for (i = 0; i < MAX_TRACKED_DVR; i++) {
        if (g_dvrHandles[i].active && g_dvrHandles[i].handle == h) g_dvrHandles[i].active = FALSE;
    }
    LeaveCriticalSection(&g_cs);
    return real_dvrClose ? real_dvrClose(h) : -1;
}

static int __stdcall Hook_dvrMediaStatus(USHORT h, PBYTE buf) {
    int r = real_dvrMediaStatus ? real_dvrMediaStatus(h, buf) : -1;
    char drv = 0;
    int i;
    if (r == 0 || !buf) return r;

    EnterCriticalSection(&g_cs);
    for (i = 0; i < MAX_TRACKED_DVR; i++) {
        if (g_dvrHandles[i].active && g_dvrHandles[i].handle == h) {
            drv = g_dvrHandles[i].driveLetter;
            break;
        }
    }
    LeaveCriticalSection(&g_cs);

    if (drv) {
        char pathVR[MAX_PATH], pathVTS[MAX_PATH], root[8];
        _snprintf_s(root, sizeof(root), _TRUNCATE, "%c:\\", drv);
        _snprintf_s(pathVR, sizeof(pathVR), _TRUNCATE, "%c:\\DVD_RTAV\\VR_MANGR.IFO", drv);
        _snprintf_s(pathVTS, sizeof(pathVTS), _TRUNCATE, "%c:\\VIDEO_TS\\VIDEO_TS.IFO", drv);
        BOOL isVR = (GetFileAttributesA(pathVR) != INVALID_FILE_ATTRIBUTES);
        BOOL isVTS = (!isVR && GetFileAttributesA(pathVTS) != INVALID_FILE_ATTRIBUTES);
        if (isVR || isVTS) {
            ULARGE_INTEGER avail, total, freeB;
            DWORD sectors = 0x230000;
            if (GetDiskFreeSpaceExA(root, &avail, &total, &freeB) && total.QuadPart > 0) {
                sectors = (DWORD)(total.QuadPart / 2048);
            }
            memset(buf, 0, 20);
            buf[1] = isVR ? 0x13 : 0x10;
            buf[2] = 2; /* finalized / complete */
            buf[3] = 2;
            buf[4] = 2;
            *(DWORD *)(buf + 8) = sectors;
            return 0;
        }
    }
    return r;
}

/* ---- 7. Dynamic DLL load & GetProcAddress interception ---- */
static void CaptureSonyPvi(HMODULE hSony) {
    if (!hSony || !real_GetProcAddress) return;
    if (g_hSonyPvi != hSony) {
        g_hSonyPvi = hSony;
        real_dvrOpen        = (PFN_dvrOpen)real_GetProcAddress(hSony, "dvrOpen");
        real_dvrOpenEx      = (PFN_dvrOpenEx)real_GetProcAddress(hSony, "dvrOpenEx");
        real_dvrClose       = (PFN_dvrClose)real_GetProcAddress(hSony, "dvrClose");
        real_dvrMediaStatus = (PFN_dvrMediaStatus)real_GetProcAddress(hSony, "dvrMediaStatus");
    }
}

static HMODULE WINAPI Hook_LoadLibraryA(LPCSTR name) {
    HMODULE h = real_LoadLibraryA(name);
    if (h) RefreshAllModulesIAT();
    return h;
}
static HMODULE WINAPI Hook_LoadLibraryW(LPCWSTR name) {
    HMODULE h = real_LoadLibraryW(name);
    if (h) RefreshAllModulesIAT();
    return h;
}
static HMODULE WINAPI Hook_LoadLibraryExA(LPCSTR name, HANDLE hFile, DWORD flags) {
    HMODULE h = real_LoadLibraryExA(name, hFile, flags);
    if (h && !(flags & LOAD_LIBRARY_AS_DATAFILE)) RefreshAllModulesIAT();
    return h;
}
static HMODULE WINAPI Hook_LoadLibraryExW(LPCWSTR name, HANDLE hFile, DWORD flags) {
    HMODULE h = real_LoadLibraryExW(name, hFile, flags);
    if (h && !(flags & LOAD_LIBRARY_AS_DATAFILE)) RefreshAllModulesIAT();
    return h;
}

static FARPROC LookupHookProc(FARPROC p, LPCSTR lpProcName);

static FARPROC WINAPI Hook_GetProcAddress(HMODULE hMod, LPCSTR lpProcName) {
    FARPROC p = real_GetProcAddress(hMod, lpProcName);
    if (!p || ((DWORD_PTR)lpProcName >> 16) == 0) return p;

    if (hMod == GetModuleHandleA("sonypvi2.dll")) {
        CaptureSonyPvi(hMod);
        if (strcmp(lpProcName, "dvrOpen") == 0) return (FARPROC)Hook_dvrOpen;
        if (strcmp(lpProcName, "dvrOpenEx") == 0) return (FARPROC)Hook_dvrOpenEx;
        if (strcmp(lpProcName, "dvrClose") == 0) return (FARPROC)Hook_dvrClose;
        if (strcmp(lpProcName, "dvrMediaStatus") == 0) return (FARPROC)Hook_dvrMediaStatus;
    } else {
        return LookupHookProc(p, lpProcName);
    }
    return p;
}

/* ---- IAT Hook Table & Scanner ---- */
typedef struct {
    const char *dll;
    const char *func;
    void       *hookFn;
    void      **realPtr;
} IAT_ENTRY;

static const IAT_ENTRY g_hooks[] = {
    { "USER32.dll",   "SetScrollInfo",         (void *)Hook_SetScrollInfo,         (void **)&real_SetScrollInfo      },
    { "KERNEL32.dll", "FreeLibrary",           (void *)Hook_FreeLibrary,           (void **)&real_FreeLibrary        },
    { "KERNEL32.dll", "LoadLibraryA",          (void *)Hook_LoadLibraryA,          (void **)&real_LoadLibraryA       },
    { "KERNEL32.dll", "LoadLibraryW",          (void *)Hook_LoadLibraryW,          (void **)&real_LoadLibraryW       },
    { "KERNEL32.dll", "LoadLibraryExA",        (void *)Hook_LoadLibraryExA,        (void **)&real_LoadLibraryExA     },
    { "KERNEL32.dll", "LoadLibraryExW",        (void *)Hook_LoadLibraryExW,        (void **)&real_LoadLibraryExW     },
    { "KERNEL32.dll", "GetProcAddress",        (void *)Hook_GetProcAddress,        (void **)&real_GetProcAddress     },
    { "KERNEL32.dll", "GetVolumeInformationA", (void *)Hook_GetVolumeInformationA, (void **)&real_GetVolumeInfoA     },
    { "KERNEL32.dll", "CreateFileA",           (void *)Hook_CreateFileA,           (void **)&real_CreateFileA        },
    { "KERNEL32.dll", "ReadFile",              (void *)Hook_ReadFile,              (void **)&real_ReadFile           },
    { "KERNEL32.dll", "SetFilePointer",        (void *)Hook_SetFilePointer,        (void **)&real_SetFilePointer     },
    { "KERNEL32.dll", "GetFileSize",           (void *)Hook_GetFileSize,           (void **)&real_GetFileSize        },
    { "KERNEL32.dll", "CloseHandle",           (void *)Hook_CloseHandle,           (void **)&real_CloseHandle        },
    { "KERNEL32.dll", "FindFirstFileA",        (void *)Hook_FindFirstFileA,        (void **)&real_FindFirstFileA     },
    { "KERNEL32.dll", "FindNextFileA",         (void *)Hook_FindNextFileA,         (void **)&real_FindNextFileA      },
    { "KERNEL32.dll", "FindClose",             (void *)Hook_FindClose,             (void **)&real_FindClose          },
    { "KERNEL32.dll", "GetFileAttributesA",    (void *)Hook_GetFileAttributesA,    (void **)&real_GetFileAttributesA },
    { "KERNEL32.dll", "CopyFileA",             (void *)Hook_CopyFileA,             (void **)&real_CopyFileA          },
    { "KERNEL32.dll", "DeviceIoControl",       (void *)Hook_DeviceIoControl,       (void **)&real_DeviceIoControl    },
    { "ADVAPI32.dll", "RegOpenKeyExA",         (void *)Hook_RegOpenKeyExA,         (void **)&real_RegOpenKeyExA      },
    { "ADVAPI32.dll", "RegOpenKeyExW",         (void *)Hook_RegOpenKeyExW,         (void **)&real_RegOpenKeyExW      },
    { "ADVAPI32.dll", "RegCreateKeyExA",       (void *)Hook_RegCreateKeyExA,       (void **)&real_RegCreateKeyExA    },
    { "ADVAPI32.dll", "RegCreateKeyExW",       (void *)Hook_RegCreateKeyExW,       (void **)&real_RegCreateKeyExW    },
    { "ADVAPI32.dll", "RegOpenKeyA",           (void *)Hook_RegOpenKeyA,           (void **)&real_RegOpenKeyA        },
    { "ADVAPI32.dll", "RegCloseKey",           (void *)Hook_RegCloseKey,           (void **)&real_RegCloseKey        },
};

static FARPROC LookupHookProc(FARPROC p, LPCSTR lpProcName) {
    size_t i;
    for (i = 0; i < _countof(g_hooks); i++) {
        if (p == (FARPROC)*g_hooks[i].realPtr && strcmp(lpProcName, g_hooks[i].func) == 0) {
            return (FARPROC)g_hooks[i].hookFn;
        }
    }
    return p;
}

static void PatchModuleIAT(HMODULE hMod) {
    IMAGE_DOS_HEADER *dos = (IMAGE_DOS_HEADER *)hMod;
    IMAGE_NT_HEADERS *nt;
    DWORD impRva;
    IMAGE_IMPORT_DESCRIPTOR *imp;
    DWORD_PTR base = (DWORD_PTR)hMod;

    if (!hMod || IsSystemModule(hMod)) return;
    if (dos->e_magic != IMAGE_DOS_SIGNATURE) return;
    nt = (IMAGE_NT_HEADERS *)(base + dos->e_lfanew);
    if (nt->Signature != IMAGE_NT_SIGNATURE) return;
    impRva = nt->OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT].VirtualAddress;
    if (!impRva) return;

    imp = (IMAGE_IMPORT_DESCRIPTOR *)(base + impRva);
    for (; imp->Name; imp++) {
        const char *modDll = (const char *)(base + imp->Name);
        IMAGE_THUNK_DATA *ilt = (IMAGE_THUNK_DATA *)(base + (imp->OriginalFirstThunk ? imp->OriginalFirstThunk : imp->FirstThunk));
        IMAGE_THUNK_DATA *iat = (IMAGE_THUNK_DATA *)(base + imp->FirstThunk);

        for (; iat->u1.Function; ilt++, iat++) {
            size_t i;
            const char *fnName = NULL;
            if (!IMAGE_SNAP_BY_ORDINAL(ilt->u1.Ordinal) && imp->OriginalFirstThunk) {
                IMAGE_IMPORT_BY_NAME *ibn = (IMAGE_IMPORT_BY_NAME *)(base + ilt->u1.AddressOfData);
                fnName = (const char *)ibn->Name;
            }
            for (i = 0; i < _countof(g_hooks); i++) {
                if (_stricmp(modDll, g_hooks[i].dll) != 0) continue;
                BOOL match = FALSE;
                if (fnName) {
                    match = (strcmp(fnName, g_hooks[i].func) == 0);
                } else if (*g_hooks[i].realPtr && (DWORD_PTR)iat->u1.Function == (DWORD_PTR)*g_hooks[i].realPtr) {
                    match = TRUE;
                }
                if (match && (DWORD_PTR)iat->u1.Function != (DWORD_PTR)g_hooks[i].hookFn) {
                    DWORD oldProt = 0;
                    if (VirtualProtect(&iat->u1.Function, sizeof(DWORD_PTR), PAGE_READWRITE, &oldProt)) {
                        iat->u1.Function = (DWORD_PTR)g_hooks[i].hookFn;
                        VirtualProtect(&iat->u1.Function, sizeof(DWORD_PTR), oldProt, &oldProt);
                    }
                }
            }
        }
    }
}

static void RefreshAllModulesIAT(void) {
    HANDLE snap = CreateToolhelp32Snapshot(TH32CS_SNAPMODULE, GetCurrentProcessId());
    MODULEENTRY32 me;
    if (snap == INVALID_HANDLE_VALUE) return;
    EnterCriticalSection(&g_cs);
    me.dwSize = sizeof(me);
    if (Module32First(snap, &me)) {
        do {
            PatchModuleIAT(me.hModule);
        } while (Module32Next(snap, &me));
    }
    LeaveCriticalSection(&g_cs);
    CloseHandle(snap);
}

static void InitRealPointers(void) {
    HMODULE hK32  = GetModuleHandleA("kernel32.dll");
    HMODULE hU32  = GetModuleHandleA("user32.dll");
    HMODULE hAdv  = GetModuleHandleA("advapi32.dll");
    size_t i;

    /* Load user32/advapi32 if test harness didn't already pull them in */
    if (!hU32) hU32 = LoadLibraryA("user32.dll");
    if (!hAdv) hAdv = LoadLibraryA("advapi32.dll");

    for (i = 0; i < _countof(g_hooks); i++) {
        HMODULE hm = NULL;
        if (_stricmp(g_hooks[i].dll, "KERNEL32.dll") == 0) hm = hK32;
        else if (_stricmp(g_hooks[i].dll, "USER32.dll") == 0) hm = hU32;
        else if (_stricmp(g_hooks[i].dll, "ADVAPI32.dll") == 0) hm = hAdv;
        if (hm) {
            *g_hooks[i].realPtr = (void *)GetProcAddress(hm, g_hooks[i].func);
        }
    }
}

__declspec(dllexport) void __cdecl ImxCompatInit(void) {
    /* Exported anchor so static PE import tables can reference ImxCompatInit cleanly */
    RefreshAllModulesIAT();
}

BOOL WINAPI DllMain(HINSTANCE hInst, DWORD reason, LPVOID reserved) {
    (void)reserved;
    if (reason == DLL_PROCESS_ATTACH) {
        char *slash;
        g_hSelf = hInst;
        DisableThreadLibraryCalls(hInst);
        InitializeCriticalSection(&g_cs);
        InitializeCriticalSection(&g_ddxCs);
        {
            int i;
            for (i = 0; i < MAX_SONY_DEVS; i++) g_sonyDevs[i].hRawKeepalive = INVALID_HANDLE_VALUE;
        }
        GetModuleFileNameA(hInst, g_selfPathA, MAX_PATH);
        GetModuleFileNameW(hInst, g_selfPathW, MAX_PATH);
        strcpy_s(g_appDirA, MAX_PATH, g_selfPathA);
        slash = strrchr(g_appDirA, '\\');
        if (slash) *slash = '\0';

        GetWindowsDirectoryA(g_winDirA, MAX_PATH);
        GetWindowsDirectoryW(g_winDirW, MAX_PATH);
        /* Note: don't skip if user ever placed scratch inside C:\Windows (never happens), ensure trailing '\' */
        strcat_s(g_winDirA, MAX_PATH, "\\");
        wcscat_s(g_winDirW, MAX_PATH, L"\\");

        InitRealPointers();
        ApplyPerflibSpeedup();
        RefreshAllModulesIAT();
    } else if (reason == DLL_PROCESS_DETACH) {
        int i;
        for (i = 0; i < MAX_SONY_DEVS; i++) CloseKeepaliveForDev(i);
        DeleteCriticalSection(&g_ddxCs);
        DeleteCriticalSection(&g_cs);
    }
    return TRUE;
}
