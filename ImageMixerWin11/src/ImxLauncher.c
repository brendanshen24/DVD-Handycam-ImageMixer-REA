#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <shellapi.h>
#include <objbase.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

typedef HRESULT (__stdcall *PFN_DllRegisterServer)(void);

static const char *REG_ROOT = "Software\\PIXELA_Win11\\ImageMixer for Sony DVD Handycam";

static void RegSetStr(HKEY hKey, const char *name, const char *val) {
    RegSetValueExA(hKey, name, 0, REG_SZ, (const BYTE *)val, (DWORD)(strlen(val) + 1));
}

static void RegSetDW(HKEY hKey, const char *name, DWORD val) {
    RegSetValueExA(hKey, name, 0, REG_DWORD, (const BYTE *)&val, sizeof(val));
}

static void RegSetIfMissingStr(HKEY hKey, const char *name, const char *val) {
    if (RegQueryValueExA(hKey, name, NULL, NULL, NULL, NULL) != ERROR_SUCCESS) {
        RegSetStr(hKey, name, val);
    }
}

static void RegSetIfMissingDW(HKEY hKey, const char *name, DWORD val) {
    if (RegQueryValueExA(hKey, name, NULL, NULL, NULL, NULL) != ERROR_SUCCESS) {
        RegSetDW(hKey, name, val);
    }
}

static void SeedCtgSubkey(HKEY hRoot, const char *sub, const char *mask, const char *thumbL, const char *img, const char *thumbP) {
    HKEY hk = NULL;
    if (RegCreateKeyExA(hRoot, sub, 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hk, NULL) != ERROR_SUCCESS) return;
    RegSetIfMissingStr(hk, "USERMARGINXP", "200");
    RegSetIfMissingStr(hk, "CTGIMAGEPATH", "Data\\custom\\IMGDATA");
    RegSetIfMissingStr(hk, "BASEALPHAIMAGEPATH", mask);
    RegSetIfMissingStr(hk, "BASETHUMBLPATH", thumbL);
    RegSetIfMissingStr(hk, "BASEIMAGEPATH", img);
    RegSetIfMissingStr(hk, "PRINTMODE", "1");
    RegSetIfMissingStr(hk, "BASETHUMBPPATH", thumbP);
    RegSetIfMissingStr(hk, "USERMARGINCX", "0");
    RegSetIfMissingStr(hk, "USERMARGINYL", "200");
    RegSetIfMissingStr(hk, "USERMARGINCY", "0");
    RegSetIfMissingStr(hk, "USERMARGINXL", "200");
    RegSetIfMissingStr(hk, "CTGALPHAIMAGEPATH", "Data\\custom\\MASK");
    RegSetIfMissingStr(hk, "USERMARGINYP", "200");
    RegCloseKey(hk);
}

typedef struct { const char *name; DWORD val; } REG_DW_DEFAULT;
typedef struct { const char *name; const char *val; } REG_SZ_DEFAULT;

static void ApplyDefaultsDW(HKEY hk, const REG_DW_DEFAULT *items, size_t count) {
    size_t i;
    for (i = 0; i < count; i++) RegSetIfMissingDW(hk, items[i].name, items[i].val);
}

static void ApplyDefaultsStr(HKEY hk, const REG_SZ_DEFAULT *items, size_t count) {
    size_t i;
    for (i = 0; i < count; i++) RegSetIfMissingStr(hk, items[i].name, items[i].val);
}

static void EnsurePortableConfig(const char *appDir) {
    static const REG_DW_DEFAULT kRootDW[] = {
        {"APLICATION TYPE", 1}, {"THUMBNAIL COUNT", 3}, {"DV QUALITY", 1}, {"DVC FLAG", 1},
        {"DVALUBME CAPTURE MODE", 2010}, {"DVALBUM PREVIEW SELECT", 1}, {"DVALBUM SLIDESHOW SELECT", 1},
        {"DVALBUM SLIDESHOW TIME", 5}, {"DVALBUM PREVIEW MOVIESIZE", 1}, {"DVALBUM PREVIEW VOLUME", 100},
        {"DVALBUM IMPORTFILE COPY ADD", 1}, {"DVALBUM MOVIE FREE SPACE", 500}, {"DVALBUM TRIM", 1},
        {"DVALBUM INTERLESS", 1}, {"DVALBUM ASPECT", 1}, {"DV DECK WAIT 1", 3000}, {"DV DECK WAIT 2", 500},
        {"DV DECK WAIT 3", 3000}, {"DVALBUM EXPORT FILE TYPE", 0}, {"DVALBUM DVCAPTURE COUNT", 0},
        {"DVALBUM SOURCE CHANGE MODE", 0}, {"DVALBUM PRINT SELECT", 1}, {"DVALBUM TOOLHINT", 0},
        {"DVALBUM DVCAPTURE THUMBNAIL", 1}, {"DVALBUM PRINT PREVIEW", 1}, {"DVALBUM JPEG CODEC", 0},
        {"DVALBUM SLIDESHOW LOOP", 1}, {"DVALBUM SLIDESHOW FITSIZE", 0}, {"USB OPTION M1RESO", 0},
        {"USB OPTION M2RESO", 0}, {"USB CAPWAIT VALUE1", 2000}, {"USB CAPWAIT VALUE2", 500},
        {"USB OPTION M1MODE", 0}, {"USB OPTION M2MODE", 1}, {"USB OPTION M1BITRATE", 2},
        {"USB OPTION M2BITRATE", 6}, {"USB OPTION BUFSIZE", 0}, {"REC CONTRL", 0}, {"REC CONTRL1", 0},
        {"REC CONTRL2", 0}, {"REC CONTRL3", 0}, {"REC CONTRL4", 0}, {"REC CONTROL", 0}, {"REC CONTROL1", 0},
        {"REC CONTROL2", 0}, {"REC CONTROL3", 0}, {"REC CONTROL4", 0}, {"message", 1}, {"Start message", 0}
    };
    static const REG_SZ_DEFAULT kRootStr[] = {
        {"DVALBUM DVCAPTURE PREFIX", "Cap"}, {"DVALBUM CONVERT PREFIX", "Cnv"},
        {"INSTALL_LANGID", "1033"}, {"VERSION", "1.5.7.0E for Sony"},
        {"URL IMAGEMIXER", "http://www.imagemixer.com"}, {"IMAGE STATION URL", "http://www.imagestation.com"},
        {"Sony Digital Imaging Video", "Sony Digital Imaging Video"},
        {"Sony Digital Imaging Video2", "Sony Digital Imaging Video2"},
        {"AUDIO_FRIENDLY_NAME_MAIN", "Sony Digital Imaging Audio"},
        {"AUDIO_FRIENDLY_NAME_SUB", "Sony Digital Imaging Audio"},
        {"LASTALBUM", ""}, {"USER", ""}, {"COMPANY", ""}, {"SERIAL", ""}
    };
    static const REG_SZ_DEFAULT kPlgStr[] = {
        {"EFFECTFRAMEALPHAPATH", "Data\\Frame\\Mask"}, {"EFFECTFRAMEIMAGEPATH", "Data\\Frame\\Image"},
        {"EFFECTFRAMETHUMBPATH", "Data\\Frame\\Thumb"}, {"EFFECTDESIGNIMAGEPATH", "Data\\Mask\\Image"},
        {"EFFECTDESIGNTHUMBPATH", "Data\\Mask\\Thumb\\Grade"}, {"EFFECTCUTIMAGEPATH", "Data\\Mask\\Image"},
        {"EFFECTCUTTHUMBPATH", "Data\\Mask\\Thumb\\Cut"}, {"STARTUPTIPHELP", "1"},
        {"SIZEWIDTH", "0"}, {"SIZEUNIT", "0"}, {"LAYOUTGRIDUNIT", "0"}, {"LAYOUTGRIDWIDTH", "0"},
        {"LAYOUTHEAVYGRIDINTERVAL", "0"}, {"STARTUPLAYOUTGRID", "0"}, {"STARTUPLAYOUTKAYLINE", "0"},
        {"MOVEUNIT1", "0"}, {"MOVEUNIT2", "0"}, {"MOVEWIDTH1", "1"}, {"MOVEWIDTH2", "1"}
    };
    static const struct { const char *sub; const char *m; const char *tl; const char *im; const char *tp; } kCtg[] = {
        {"CtgPlg000", "Data\\custom\\MASK", "Data\\custom\\THUMB\\L", "Data\\custom\\IMGDATA", "Data\\custom\\THUMB\\P"},
        {"CtgPlg016", "DATA\\POSTCARD\\MASK", "DATA\\POSTCARD\\THUMB\\L", "DATA\\POSTCARD\\IMGDATA", "DATA\\POSTCARD\\THUMB\\P"},
        {"CtgPlg019", "DATA\\TITLE\\MASK", "DATA\\TITLE\\THUMB\\L", "DATA\\TITLE\\IMGDATA", "DATA\\TITLE\\THUMB\\P"},
        {"CtgPlg021", "Data\\VHSA4\\Mask", "Data\\VHSA4\\Thumb\\L", "Data\\VHSA4\\Imgdata", "Data\\VHSA4\\Thumb\\P"},
        {"CtgPlg022", "Data\\8mmA4\\Mask", "Data\\8mmA4\\Thumb\\L", "Data\\8mmA4\\Imgdata", "Data\\8mmA4\\Thumb\\P"},
        {"CtgPlg023", "Data\\MOA4\\Mask", "Data\\MOA4\\Thumb\\L", "Data\\MOA4\\Imgdata", "Data\\MOA4\\Thumb\\P"},
        {"CtgPlg024", "Data\\MDA4\\Mask", "Data\\MDA4\\Thumb\\L", "Data\\MDA4\\Imgdata", "Data\\MDA4\\Thumb\\P"},
        {"CtgPlg028", "Data\\DVA4\\Mask", "Data\\DVA4\\Thumb\\L", "Data\\DVA4\\Imgdata", "Data\\DVA4\\Thumb\\P"},
        {"CtgPlg029", "Data\\CdrA4\\Mask", "Data\\CdrA4\\Thumb\\L", "Data\\CdrA4\\Imgdata", "Data\\CdrA4\\Thumb\\P"},
        {"CtgPlg071", "Data\\VHSLE\\Mask", "Data\\VHSLE\\Thumb\\L", "Data\\VHSLE\\Imgdata", "Data\\VHSLE\\Thumb\\P"},
        {"CtgPlg072", "Data\\8mmLE\\Mask", "Data\\8mmLE\\Thumb\\L", "Data\\8mmLE\\Imgdata", "Data\\8mmLE\\Thumb\\P"},
        {"CtgPlg073", "Data\\MOLE\\Mask", "Data\\MOLE\\Thumb\\L", "Data\\MOLE\\Imgdata", "Data\\MOLE\\Thumb\\P"},
        {"CtgPlg074", "Data\\MDLE\\Mask", "Data\\MDLE\\Thumb\\L", "Data\\MDLE\\Imgdata", "Data\\MDLE\\Thumb\\P"},
        {"CtgPlg078", "Data\\DVLE\\Mask", "Data\\DVLE\\Thumb\\L", "Data\\DVLE\\Imgdata", "Data\\DVLE\\Thumb\\P"},
        {"CtgPlg079", "Data\\CdrLE\\Mask", "Data\\CdrLE\\Thumb\\L", "Data\\CdrLE\\Imgdata", "Data\\CdrLE\\Thumb\\P"}
    };
    char capDir[MAX_PATH], cnvDir[MAX_PATH], mfPath[MAX_PATH], appDrive[MAX_PATH];
    char ppgPath[MAX_PATH], vcdPath[MAX_PATH], tempDir[MAX_PATH];
    HKEY hk = NULL, hkSub = NULL;
    size_t i;

    _snprintf_s(capDir, sizeof(capDir), _TRUNCATE, "%s\\Capture", appDir);
    _snprintf_s(cnvDir, sizeof(cnvDir), _TRUNCATE, "%s\\Convert", appDir);
    _snprintf_s(mfPath, sizeof(mfPath), _TRUNCATE, "%s\\ImageMixer.mf", appDir);
    _snprintf_s(appDrive, sizeof(appDrive), _TRUNCATE, "%s\\", appDir);
    _snprintf_s(ppgPath, sizeof(ppgPath), _TRUNCATE, "%s\\PPGFOLDER1\\CtgPlg019.ppg", appDir);
    _snprintf_s(vcdPath, sizeof(vcdPath), _TRUNCATE, "%s\\IMxVCDDVD.exe", appDir);
    if (!GetTempPathA(sizeof(tempDir), tempDir)) strcpy_s(tempDir, sizeof(tempDir), appDir);
    if (strlen(tempDir) > 3 && tempDir[strlen(tempDir) - 1] == '\\') tempDir[strlen(tempDir) - 1] = '\0';

    CreateDirectoryA(capDir, NULL);
    CreateDirectoryA(cnvDir, NULL);

    /* Keep ImageMixer.mf album paths aligned with the current Capture directory */
    {
        FILE *f = NULL;
        if (fopen_s(&f, mfPath, "rb") == 0 && f) {
            char line[MAX_PATH], rewritten[4096] = "", candidate[MAX_PATH];
            BOOL changed = FALSE;
            while (fgets(line, sizeof(line), f)) {
                size_t n = strlen(line);
                while (n > 0 && (line[n - 1] == '\r' || line[n - 1] == '\n')) line[--n] = '\0';
                if (n > 0 && GetFileAttributesA(line) == INVALID_FILE_ATTRIBUTES) {
                    const char *base = strrchr(line, '\\');
                    base = base ? (base + 1) : line;
                    _snprintf_s(candidate, sizeof(candidate), _TRUNCATE, "%s\\%s", capDir, base);
                    if (GetFileAttributesA(candidate) != INVALID_FILE_ATTRIBUTES) {
                        strcpy_s(line, sizeof(line), candidate);
                        changed = TRUE;
                    }
                }
                if (n > 0) {
                    strcat_s(rewritten, sizeof(rewritten), line);
                    strcat_s(rewritten, sizeof(rewritten), "\r\n");
                }
            }
            fclose(f);
            if (changed && fopen_s(&f, mfPath, "wb") == 0 && f) {
                fwrite(rewritten, 1, strlen(rewritten), f);
                fclose(f);
            }
        }
    }

    /* Ensure Software\PIXELA_Win11\ImageMixer\1.5.7.0 exists */
    if (RegCreateKeyExA(HKEY_CURRENT_USER, "Software\\PIXELA_Win11\\ImageMixer\\1.5.7.0", 0, NULL, 0, KEY_WRITE, NULL, &hk, NULL) == ERROR_SUCCESS) {
        RegCloseKey(hk);
    }

    if (RegCreateKeyExA(HKEY_CURRENT_USER, REG_ROOT, 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hk, NULL) == ERROR_SUCCESS) {
        /* Always keep portable paths aligned with current deployment directory */
        RegSetStr(hk, "TARGETDIR", appDir);
        RegSetStr(hk, "DVALBUM CAPTURE PATH", capDir);
        RegSetStr(hk, "DVALBUM CURRENT PATH", cnvDir);
        RegSetStr(hk, "DVALBUM PATH", mfPath);

        ApplyDefaultsDW(hk, kRootDW, _countof(kRootDW));
        ApplyDefaultsStr(hk, kRootStr, _countof(kRootStr));

        if (RegCreateKeyExA(hk, "Option Value", 0, NULL, 0, KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            RegSetStr(hkSub, "SETUP DRIVE", appDrive);
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "PlgCommon", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            RegSetStr(hkSub, "DEFAULTPPG", ppgPath);
            ApplyDefaultsStr(hkSub, kPlgStr, _countof(kPlgStr));
            RegSetIfMissingDW(hkSub, "SHADOWMOVEMENT", 3);
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "VCD", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            static const REG_DW_DEFAULT kVcdDW[] = {{"DVD SIZE", 1}, {"VIDEOFORMAT", 0}, {"CD SIZE", 0}, {"FOCUS COLOR", 16711680}, {"GUIDE", 1}, {"HENBAI", 1}};
            static const REG_SZ_DEFAULT kVcdStr[] = {{"DVD VER UP", "http://www.imagemixer.com/"}, {"CD IMAGE", ""}, {"CD ALBUM", ""}};
            RegSetStr(hkSub, "APP PATH", vcdPath);
            RegSetIfMissingStr(hkSub, "TEMP DIRECTORY", tempDir);
            ApplyDefaultsDW(hkSub, kVcdDW, _countof(kVcdDW));
            ApplyDefaultsStr(hkSub, kVcdStr, _countof(kVcdStr));
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "ImxLay", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            RegSetIfMissingStr(hkSub, "Closed Files", "");
            RegSetIfMissingStr(hkSub, "CommandLine", "");
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "DV Filters", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            static const REG_SZ_DEFAULT kDvF[] = {{"TRIM", "0"}, {"ASPECT", "0"}, {"INTERLESS", "0"}};
            ApplyDefaultsStr(hkSub, kDvF, _countof(kDvF));
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "EasyVCD", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            RegSetIfMissingStr(hkSub, "DVALBUM DVCAPTURE PREFIX", "Cap");
            RegSetStr(hkSub, "DVALBUM CAPTURE PATH", capDir);
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "EasyVCD\\USB01", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            static const REG_DW_DEFAULT kEuDW[] = {{"USB CAPWAIT VALUE1", 2000}, {"USB CAPWAIT VALUE2", 500}, {"USB THUMBNAIL", 0}, {"USB MPG CONVERT", 0}};
            static const REG_SZ_DEFAULT kEuStr[] = {
                {"Sony Digital Imaging Video", "Sony Digital Imaging Video2"},
                {"Sony Digital Imaging Video2", "Sony Digital Imaging Video"},
                {"AUDIO_FRIENDLY_NAME_MAIN", "Sony Digital Imaging Audio"},
                {"AUDIO_FRIENDLY_NAME_SUB", "Sony Digital Imaging Audio"}
            };
            ApplyDefaultsDW(hkSub, kEuDW, _countof(kEuDW));
            ApplyDefaultsStr(hkSub, kEuStr, _countof(kEuStr));
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "Input", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            RegSetIfMissingStr(hkSub, "DVALBUM DVCAPTURE PREFIX", "Cap");
            RegSetStr(hkSub, "DVALBUM CAPTURE PATH", capDir);
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "Input\\DscControl00", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            RegSetIfMissingDW(hkSub, "THUMBNAIL COUNT", 3);
            RegSetIfMissingDW(hkSub, "DV QUALITY", 1);
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "Input\\DVControl00", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            static const REG_DW_DEFAULT kDvCtrl[] = {
                {"DV DECK WAIT 1", 3000}, {"DV DECK WAIT 2", 500}, {"DV DECK WAIT 3", 3000},
                {"DV QUALITY", 1}, {"DVALBUM DVCAPTURE COUNT", 0}, {"DVALBUM DVCAPTURE THUMBNAIL", 1},
                {"DVALBUM TRIM", 1}, {"DVALBUM INTERLESS", 1}, {"DVALBUM ASPECT", 1},
                {"DVALBUM MOVIE FREE SPACE", 500}, {"REC CONTRL", 0}, {"REC CONTRL1", 0},
                {"REC CONTRL2", 0}, {"REC CONTRL3", 0}, {"REC CONTRL4", 0}
            };
            ApplyDefaultsDW(hkSub, kDvCtrl, _countof(kDvCtrl));
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "Input\\USBControl01", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            static const REG_DW_DEFAULT kUsbCtrlDW[] = {
                {"USB READ INT", 31}, {"USB WRITE INT", 1001}, {"USB RECOG INT", 3000},
                {"USB CAPTOUT VALUE", 20000}, {"USB CAPWAIT VALUE1", 5000}, {"USB CAPWAIT VALUE2", 1000}
            };
            static const REG_SZ_DEFAULT kUsbCtrlStr[] = {
                {"VIDEO_FRIENDLY_NAME_2", "Sony Digital Imaging Video"},
                {"Sony Digital Imaging Video", "Sony Digital Imaging Video2"},
                {"Sony Digital Imaging Video2", "Sony Digital Imaging Video"},
                {"AUDIO_FRIENDLY_NAME_MAIN", "Sony Digital Imaging Audio"},
                {"AUDIO_FRIENDLY_NAME_SUB", "Sony Digital Imaging Audio"}
            };
            ApplyDefaultsDW(hkSub, kUsbCtrlDW, _countof(kUsbCtrlDW));
            ApplyDefaultsStr(hkSub, kUsbCtrlStr, _countof(kUsbCtrlStr));
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "Input\\DVDControl00", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            RegSetIfMissingStr(hkSub, "WORK FOLDER", tempDir);
            RegSetIfMissingStr(hkSub, "URL DVD HANDYCAM", "");
            RegCloseKey(hkSub);
        }
        if (RegCreateKeyExA(hk, "Input\\FileControl00", 0, NULL, 0, KEY_READ | KEY_WRITE, NULL, &hkSub, NULL) == ERROR_SUCCESS) {
            RegSetIfMissingDW(hkSub, "THUMBNAIL COUNT", 3);
            RegSetIfMissingDW(hkSub, "DV QUALITY", 1);
            RegCloseKey(hkSub);
        }

        for (i = 0; i < _countof(kCtg); i++) {
            SeedCtgSubkey(hk, kCtg[i].sub, kCtg[i].m, kCtg[i].tl, kCtg[i].im, kCtg[i].tp);
        }
        RegCloseKey(hk);
    }
}

static void EnsureDirectShowRegisteredPerUser(const char *appDir, BOOL forceReg) {
    /* ImxPsSpl.ax CLSID {D01C6B98-...} check: read registered InprocServer32 for CLSID of MPEG2 Splitter PIXELA */
    static const char *kAxFiles[] = {
        "ImxPsSpl.ax", "MPGVIDEO.AX", "px_ac3dec.ax",
        "NInFilter.ax", "PixeDump.ax", "BMPCapture.ax", "mpg2sppx.ax",
        "mpegEncFilter.ax", "PSMulPlx.ax"
    };
    char expectedSplitter[MAX_PATH], curVal[MAX_PATH];
    DWORD cb = sizeof(curVal);
    HKEY hkClasses = NULL, hkClsid = NULL;
    size_t i;

    _snprintf_s(expectedSplitter, sizeof(expectedSplitter), _TRUNCATE, "%s\\ImxPsSpl.ax", appDir);
    if (!forceReg &&
        RegOpenKeyExA(HKEY_CURRENT_USER, "Software\\Classes\\CLSID\\{5388DC4A-A182-4DDC-A8CF-A32B634CE5DA}\\InprocServer32", 0, KEY_READ, &hkClsid) == ERROR_SUCCESS) {
        if (RegQueryValueExA(hkClsid, NULL, NULL, NULL, (LPBYTE)curVal, &cb) == ERROR_SUCCESS &&
            _stricmp(curVal, expectedSplitter) == 0) {
            RegCloseKey(hkClsid);
            return;
        }
        RegCloseKey(hkClsid);
    }

    if (RegOpenKeyExA(HKEY_CURRENT_USER, "Software\\Classes", 0, KEY_ALL_ACCESS, &hkClasses) != ERROR_SUCCESS) {
        return;
    }

    SetDllDirectoryA(appDir);
    if (RegOverridePredefKey(HKEY_CLASSES_ROOT, hkClasses) == ERROR_SUCCESS) {
        CoInitialize(NULL);
        for (i = 0; i < _countof(kAxFiles); i++) {
            char axPath[MAX_PATH];
            HMODULE hm;
            _snprintf_s(axPath, sizeof(axPath), _TRUNCATE, "%s\\%s", appDir, kAxFiles[i]);
            if (GetFileAttributesA(axPath) == INVALID_FILE_ATTRIBUTES) continue;
            hm = LoadLibraryA(axPath);
            if (hm) {
                PFN_DllRegisterServer regFn = (PFN_DllRegisterServer)GetProcAddress(hm, "DllRegisterServer");
                if (regFn) regFn();
                FreeLibrary(hm);
            }
        }
        CoUninitialize();
        RegOverridePredefKey(HKEY_CLASSES_ROOT, NULL);
    }
    SetDllDirectoryA(NULL);
    RegCloseKey(hkClasses);

    /* Also update Software\PIXELA\... marker for tests? Already tracked in PIXELA_Win11 */
}

static BOOL LaunchClean(const char *appDir, const char *exeName, const char *extraArgs) {
    char exePath[MAX_PATH], cmdLine[2048];
    STARTUPINFOA si;
    PROCESS_INFORMATION pi;

    _snprintf_s(exePath, sizeof(exePath), _TRUNCATE, "%s\\%s", appDir, exeName);
    if (extraArgs && *extraArgs) {
        _snprintf_s(cmdLine, sizeof(cmdLine), _TRUNCATE, "\"%s\" %s", exePath, extraArgs);
    } else {
        _snprintf_s(cmdLine, sizeof(cmdLine), _TRUNCATE, "\"%s\"", exePath);
    }

    memset(&si, 0, sizeof(si));
    si.cb = sizeof(si);
    memset(&pi, 0, sizeof(pi));

    if (!CreateProcessA(exePath, cmdLine, NULL, NULL, FALSE, 0, NULL, appDir, &si, &pi)) {
        MessageBoxA(NULL, "Failed to launch ImageMixer executable.", "ImageMixer Win11", MB_ICONERROR);
        return FALSE;
    }

    CloseHandle(pi.hThread);
    CloseHandle(pi.hProcess);
    return TRUE;
}

int WINAPI WinMain(HINSTANCE hInst, HINSTANCE hPrev, LPSTR lpCmdLine, int nCmdShow) {
    char baseDir[MAX_PATH], appDir[MAX_PATH], *slash;
    const char *targetExe = "ImageMix.exe";
    char extraArgs[1024] = "";
    BOOL forceReg = FALSE;
    BOOL setupOnly = FALSE;
    int argc = 0, i;
    LPWSTR *argv;

    (void)hInst; (void)hPrev; (void)lpCmdLine; (void)nCmdShow;

    GetModuleFileNameA(NULL, baseDir, MAX_PATH);
    slash = strrchr(baseDir, '\\');
    if (slash) *slash = '\0';
    _snprintf_s(appDir, sizeof(appDir), _TRUNCATE, "%s\\app", baseDir);
    if (GetFileAttributesA(appDir) == INVALID_FILE_ATTRIBUTES) {
        strcpy_s(appDir, sizeof(appDir), baseDir);
    }

    argv = CommandLineToArgvW(GetCommandLineW(), &argc);
    for (i = 1; i < argc; i++) {
        if (_wcsicmp(argv[i], L"--register") == 0) {
            forceReg = TRUE;
        } else if (_wcsicmp(argv[i], L"--setup-only") == 0) {
            forceReg = TRUE;
            setupOnly = TRUE;
        } else if (_wcsicmp(argv[i], L"--app") == 0 && i + 1 < argc) {
            i++;
            if (_wcsicmp(argv[i], L"Imxinput") == 0 || _wcsicmp(argv[i], L"Imxinput.exe") == 0) targetExe = "Imxinput.exe";
            else if (_wcsicmp(argv[i], L"PartialMovieEdit") == 0 || _wcsicmp(argv[i], L"PartialMovieEdit.exe") == 0) targetExe = "PartialMovieEdit.exe";
            else if (_wcsicmp(argv[i], L"ImxLay") == 0 || _wcsicmp(argv[i], L"ImxLay.exe") == 0) targetExe = "ImxLay.exe";
            else if (_wcsicmp(argv[i], L"IMxVCDDVD") == 0 || _wcsicmp(argv[i], L"IMxVCDDVD.exe") == 0) targetExe = "IMxVCDDVD.exe";
            else if (_wcsicmp(argv[i], L"ImageMix") == 0 || _wcsicmp(argv[i], L"ImageMix.exe") == 0) targetExe = "ImageMix.exe";
        } else {
            char argA[512];
            WideCharToMultiByte(CP_ACP, 0, argv[i], -1, argA, sizeof(argA), NULL, NULL);
            if (extraArgs[0]) strcat_s(extraArgs, sizeof(extraArgs), " ");
            strcat_s(extraArgs, sizeof(extraArgs), "\"");
            strcat_s(extraArgs, sizeof(extraArgs), argA);
            strcat_s(extraArgs, sizeof(extraArgs), "\"");
        }
    }
    if (argv) LocalFree(argv);

    EnsurePortableConfig(appDir);
    EnsureDirectShowRegisteredPerUser(appDir, forceReg);

    if (setupOnly) return 0;
    return LaunchClean(appDir, targetExe, extraArgs) ? 0 : 1;
}
