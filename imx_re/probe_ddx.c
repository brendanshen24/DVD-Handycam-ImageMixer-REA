#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <winioctl.h>
#include <ntddscsi.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

typedef struct {
    SCSI_PASS_THROUGH_DIRECT s;
    ULONG filler;
    UCHAR sense[32];
} SPTDB;

static DWORD be32(const BYTE *p) {
    return ((DWORD)p[0] << 24) | ((DWORD)p[1] << 16) | ((DWORD)p[2] << 8) | p[3];
}
static WORD be16(const BYTE *p) {
    return ((WORD)p[0] << 8) | p[1];
}

static int spti_cdb(HANDLE hDev, const BYTE *cdb, BYTE cdbLen, DWORD xferLen, BYTE *buf) {
    SPTDB req;
    DWORD br = 0;
    memset(&req, 0, sizeof(req));
    req.s.Length = sizeof(SCSI_PASS_THROUGH_DIRECT);
    req.s.CdbLength = cdbLen;
    req.s.SenseInfoLength = sizeof(req.sense);
    req.s.DataIn = SCSI_IOCTL_DATA_IN;
    req.s.DataTransferLength = xferLen;
    req.s.TimeOutValue = 15;
    req.s.DataBuffer = buf;
    req.s.SenseInfoOffset = offsetof(SPTDB, sense);
    memcpy(req.s.Cdb, cdb, cdbLen);
    if (!DeviceIoControl(hDev, IOCTL_SCSI_PASS_THROUGH_DIRECT, &req, sizeof(req), &req, sizeof(req), &br, NULL))
        return 0;
    return req.s.ScsiStatus == 0;
}

static int spti_read_sectors(HANDLE hDev, DWORD lba, DWORD count, BYTE *buf) {
    BYTE cdb[10] = { 0x28, 0, (BYTE)(lba>>24), (BYTE)(lba>>16), (BYTE)(lba>>8), (BYTE)lba, 0, (BYTE)(count>>8), (BYTE)count, 0 };
    return spti_cdb(hDev, cdb, 10, count * 2048, buf);
}

typedef struct {
    char name[32];
    DWORD start_lba;
    DWORD size_bytes;
} TMP_VFILE;

static TMP_VFILE g_vfiles[256];
static int g_nvfiles = 0;
static char g_sony_dev[16] = "\\\\.\\F:";
static char g_sony_vol[16] = "\\\\.\\F:";

static HANDLE g_hSonyRaw = INVALID_HANDLE_VALUE;
static HANDLE get_raw_handle(void) {
    if (g_hSonyRaw == INVALID_HANDLE_VALUE) {
        g_hSonyRaw = CreateFileA(g_sony_dev, GENERIC_READ | GENERIC_WRITE,
            FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    }
    return g_hSonyRaw;
}

static void load_tmpfs(void) {
    BYTE sec[2048], dvdv[2048];
    HANDLE h = get_raw_handle();
    if (h == INVALID_HANDLE_VALUE) return;
    DWORD dvdv_lba = 0;
    if (spti_read_sectors(h, 0x2C0, 1, sec) && memcmp(sec, "TMPVMGI-ANCP", 12) == 0) {
        dvdv_lba = be32(sec + 0x10);
    } else if (spti_read_sectors(h, 0x2E0, 1, sec) && memcmp(sec, "TMPVMGI-ANCP", 12) == 0) {
        dvdv_lba = be32(sec + 0x10);
    }
    if (dvdv_lba && spti_read_sectors(h, dvdv_lba, 1, dvdv) && memcmp(dvdv, "DVDV-TMPVMGI", 12) == 0) {
        int n = dvdv[0x24];
        DWORD tbl_off = be32(dvdv + 0x60);
        if (tbl_off + (DWORD)n * 0x80 <= 2048) {
            g_nvfiles = 0;
            for (int i = 0; i < n && g_nvfiles + 4 < 256; i++) {
                const BYTE *e = dvdv + tbl_off + i * 0x80;
                WORD ifo_secs = be16(e + 0x16);
                sprintf(g_vfiles[g_nvfiles].name, "VIDEO_TS\\VTS_%02d_0.IFO", i + 1);
                g_vfiles[g_nvfiles].start_lba = be32(e + 0x00);
                g_vfiles[g_nvfiles].size_bytes = (DWORD)ifo_secs * 2048;
                g_nvfiles++;

                sprintf(g_vfiles[g_nvfiles].name, "VIDEO_TS\\VTS_%02d_0.BUP", i + 1);
                g_vfiles[g_nvfiles].start_lba = be32(e + 0x04);
                g_vfiles[g_nvfiles].size_bytes = (DWORD)ifo_secs * 2048;
                g_nvfiles++;

                sprintf(g_vfiles[g_nvfiles].name, "VIDEO_TS\\VTS_%02d_1.VOB", i + 1);
                g_vfiles[g_nvfiles].start_lba = be32(e + 0x08);
                g_vfiles[g_nvfiles].size_bytes = be32(e + 0x0C) * 2048;
                g_nvfiles++;
            }
        }
    }
}

typedef struct {
    DWORD magic;
    int vidx;
    DWORD pos;
} VFILE_HDL;

static int is_vhandle(HANDLE h) {
    if (!h || h == INVALID_HANDLE_VALUE || ((ULONG_PTR)h & 3) || (ULONG_PTR)h < 0x10000) return 0;
    __try { return ((VFILE_HDL*)h)->magic == 0x56464444; } __except(1) { return 0; }
}

static const char* match_ddx_path(const char *p, int *idx_out, const char **sub_out) {
    if (!p) return NULL;
    if (_strnicmp(p, "\\\\.\\Ddx", 7) == 0) {
        const char *q = p + 7;
        int n = 0;
        if (!(*q >= '0' && *q <= '9')) return NULL;
        while (*q >= '0' && *q <= '9') { n = n * 10 + (*q - '0'); q++; }
        *idx_out = n;
        *sub_out = q;
        return q;
    }
    return NULL;
}

static int find_vfile(const char *rel) {
    if (*rel == '\\' || *rel == '/') rel++;
    for (int i = 0; i < g_nvfiles; i++) {
        if (_stricmp(g_vfiles[i].name, rel) == 0) return i;
    }
    return -1;
}

static HANDLE WINAPI Hook_CreateFileA(LPCSTR fn, DWORD acc, DWORD share, LPSECURITY_ATTRIBUTES sa, DWORD disp, DWORD flags, HANDLE tmpl) {
    int idx = -1;
    const char *sub = NULL;
    if (match_ddx_path(fn, &idx, &sub)) {
        DWORD dt0 = GetTickCount();
        if (idx != 0) { SetLastError(ERROR_FILE_NOT_FOUND); return INVALID_HANDLE_VALUE; }
        if (*sub == '\0') {
            HANDLE hr = CreateFileA(g_sony_dev, acc, FILE_SHARE_READ | FILE_SHARE_WRITE, sa, disp, flags, tmpl);
            printf("  [CF t=%lu] '%s' acc=0x%lX sh=0x%lX -> h=%p err=%lu (%lums)\n",
                dt0, fn, acc, share, hr, GetLastError(), GetTickCount()-dt0);
            return hr;
        }
        if (g_nvfiles == 0) load_tmpfs();
        int vi = find_vfile(sub);
        if (vi >= 0) {
            VFILE_HDL *vh = (VFILE_HDL*)HeapAlloc(GetProcessHeap(), HEAP_ZERO_MEMORY, sizeof(VFILE_HDL));
            vh->magic = 0x56464444;
            vh->vidx = vi;
            vh->pos = 0;
            printf("  [CF t=%lu] '%s' -> VFILE[%d] size=%lu\n", dt0, fn, vi, g_vfiles[vi].size_bytes);
            return (HANDLE)vh;
        }
        printf("  [CF t=%lu] '%s' -> MISS vfile!\n", dt0, fn);
        SetLastError(ERROR_FILE_NOT_FOUND);
        return INVALID_HANDLE_VALUE;
    }
    return CreateFileA(fn, acc, share, sa, disp, flags, tmpl);
}

static DWORD WINAPI Hook_GetFileSize(HANDLE h, LPDWORD hi) {
    if (is_vhandle(h)) {
        VFILE_HDL *vh = (VFILE_HDL*)h;
        if (hi) *hi = 0;
        return g_vfiles[vh->vidx].size_bytes;
    }
    return GetFileSize(h, hi);
}

static DWORD WINAPI Hook_SetFilePointer(HANDLE h, LONG dist, PLONG hi, DWORD method) {
    if (is_vhandle(h)) {
        VFILE_HDL *vh = (VFILE_HDL*)h;
        LONGLONG np = vh->pos;
        if (method == FILE_BEGIN) np = (ULONG)dist;
        else if (method == FILE_CURRENT) np += dist;
        else if (method == FILE_END) np = (LONGLONG)g_vfiles[vh->vidx].size_bytes + dist;
        if (np < 0) np = 0;
        vh->pos = (DWORD)np;
        if (hi) *hi = 0;
        return vh->pos;
    }
    return SetFilePointer(h, dist, hi, method);
}

static BOOL WINAPI Hook_ReadFile(HANDLE h, LPVOID buf, DWORD n, LPDWORD br, LPOVERLAPPED ov) {
    if (is_vhandle(h)) {
        VFILE_HDL *vh = (VFILE_HDL*)h;
        HANDLE hRaw = get_raw_handle();
        DWORD sz = g_vfiles[vh->vidx].size_bytes;
        DWORD rem = (vh->pos < sz) ? (sz - vh->pos) : 0;
        if (n > rem) n = rem;
        DWORD done = 0;
        BYTE sec[2048];
        while (done < n) {
            DWORD lba = g_vfiles[vh->vidx].start_lba + (vh->pos / 2048);
            DWORD off = vh->pos % 2048;
            DWORD chunk = 2048 - off;
            if (chunk > n - done) chunk = n - done;
            if (off == 0 && (n - done) >= 2048) {
                DWORD secs = (n - done) / 2048;
                if (secs > 32) secs = 32;
                if (!spti_read_sectors(hRaw, lba, secs, (BYTE*)buf + done)) break;
                done += secs * 2048;
                vh->pos += secs * 2048;
            } else {
                if (!spti_read_sectors(hRaw, lba, 1, sec)) break;
                memcpy((BYTE*)buf + done, sec + off, chunk);
                done += chunk;
                vh->pos += chunk;
            }
        }
        printf("  [RF] vidx=%d req=%lu done=%lu\n", vh->vidx, n, done);
        if (br) *br = done;
        return TRUE;
    }
    return ReadFile(h, buf, n, br, ov);
}

static BOOL WINAPI Hook_CloseHandle(HANDLE h) {
    if (is_vhandle(h)) {
        HeapFree(GetProcessHeap(), 0, h);
        return TRUE;
    }
    return CloseHandle(h);
}

static HANDLE WINAPI Hook_FindFirstFileA(LPCSTR fn, LPWIN32_FIND_DATAA fd) {
    int idx = -1;
    const char *sub = NULL;
    if (match_ddx_path(fn, &idx, &sub)) {
        printf("  [FFF] fn='%s' idx=%d sub='%s'\n", fn, idx, sub);
        if (idx != 0) { SetLastError(ERROR_FILE_NOT_FOUND); return INVALID_HANDLE_VALUE; }
        if (g_nvfiles == 0) load_tmpfs();
        int vi = find_vfile(sub);
        if (vi >= 0) {
            memset(fd, 0, sizeof(*fd));
            fd->dwFileAttributes = FILE_ATTRIBUTE_READONLY;
            fd->nFileSizeLow = g_vfiles[vi].size_bytes;
            const char *base = strrchr(g_vfiles[vi].name, '\\');
            strcpy(fd->cFileName, base ? base + 1 : g_vfiles[vi].name);
            return (HANDLE)0x56464645;
        }
        SetLastError(ERROR_FILE_NOT_FOUND);
        return INVALID_HANDLE_VALUE;
    }
    return FindFirstFileA(fn, fd);
}

static BOOL WINAPI Hook_FindClose(HANDLE h) {
    if (h == (HANDLE)0x56464645) return TRUE;
    return FindClose(h);
}

static HANDLE g_hSonyOpen = INVALID_HANDLE_VALUE;
static BOOL WINAPI Hook_DeviceIoControl(HANDLE h, DWORD code, LPVOID inb, DWORD insz, LPVOID outb, DWORD outsz, LPDWORD br, LPOVERLAPPED ov) {
    if (code == 0xD0566258 && outb && outsz >= 0x24) {
        BYTE *o = (BYTE*)outb;
        memset(o, 0, outsz);
        memcpy(o + 0x08, "SONY    ", 8);
        memcpy(o + 0x10, "DDX-A1000       ", 16);
        memcpy(o + 0x20, "R1.0", 4);
        if (br) *br = (outsz < 0x3A) ? outsz : 0x3A;
        SetLastError(0);
        printf("  [IOCTL] 0xD0566258 -> OK (SONY DDX-A1000)\n");
        return TRUE;
    }
    if (code == 0xD056E24C && outb && outsz >= 4) {
        WORD *w = (WORD*)outb;
        if (g_nvfiles == 0) load_tmpfs();
        w[0] = (g_nvfiles > 0) ? 1 : 0;
        w[1] = 0;
        if (br) *br = 4;
        SetLastError(0);
        printf("  [IOCTL] 0xD056E24C -> w[0]=%u w[1]=%u\n", w[0], w[1]);
        return TRUE;
    }
    if (code == 0xD056E248 && outb && outsz >= 0x20) {
        memset(outb, 0, outsz);
        memcpy(outb, "DVD_VIDEO_TMP", 13);
        if (br) *br = 0x20;
        SetLastError(0);
        printf("  [IOCTL] 0xD056E248 -> OK\n");
        return TRUE;
    }
    if (code == 0xD0562244 && outb && outsz >= 0x12) {
        BYTE cdb[6] = { 0x03, 0, 0, 0, 0x12, 0 };
        memset(outb, 0, 0x12);
        spti_cdb(h, cdb, 6, 0x12, (BYTE*)outb);
        if (br) *br = 0x12;
        SetLastError(0);
        return TRUE;
    }
    if (code == 0xD056620C && outb && outsz >= 0x16) {
        BYTE cdb[12] = { 0xAD, 0, 0, 0, 0, 0, 0, 0, 0, 0x16, 0, 0 };
        if (spti_cdb(h, cdb, 12, 0x16, (BYTE*)outb)) {
            if (br) *br = 0x16;
            SetLastError(0);
            return TRUE;
        }
    }
    if (code == 0xD0566210 && outb && outsz >= 0x22) {
        BYTE cdb[10] = { 0x51, 0, 0, 0, 0, 0, 0, 0, 0x22, 0 };
        if (spti_cdb(h, cdb, 10, 0x22, (BYTE*)outb)) {
            if (br) *br = 0x22;
            SetLastError(0);
            return TRUE;
        }
    }
    if (code == 0xD0566214 && inb && insz >= 4 && outb && outsz >= 0x24) {
        DWORD trk = *(DWORD*)inb;
        BYTE cdb[10] = { 0x52, 0x01, (BYTE)(trk>>24), (BYTE)(trk>>16), (BYTE)(trk>>8), (BYTE)trk, 0, 0, 0x24, 0 };
        if (spti_cdb(h, cdb, 10, 0x24, (BYTE*)outb)) {
            if (br) *br = 0x24;
            SetLastError(0);
            return TRUE;
        }
    }
    BOOL ok = DeviceIoControl(h, code, inb, insz, outb, outsz, br, ov);
    if (!ok && (code == 0x90018 || code == 0x9001C)) {
        // FSCTL_LOCK_VOLUME / FSCTL_UNLOCK_VOLUME can fail when our shared keepalive handle is open
        if (br) *br = 0;
        SetLastError(0);
        return TRUE;
    }
    if (!ok && (code & 0xFFFF0000) == 0xD0560000) {
        printf("  [IOCTL] unhandled SONY 0x%08lX err=%lu\n", code, GetLastError());
    }
    return ok;
}

static void patch_iat(HMODULE mod, const char *dll, const char *fn, void *hook) {
    if (!mod) return;
    PIMAGE_DOS_HEADER dos = (PIMAGE_DOS_HEADER)mod;
    PIMAGE_NT_HEADERS nt = (PIMAGE_NT_HEADERS)((BYTE*)mod + dos->e_lfanew);
    PIMAGE_IMPORT_DESCRIPTOR imp = (PIMAGE_IMPORT_DESCRIPTOR)((BYTE*)mod + nt->OptionalHeader.DataDirectory[IMAGE_DIRECTORY_ENTRY_IMPORT].VirtualAddress);
    for (; imp->Name; imp++) {
        const char *dn = (const char*)((BYTE*)mod + imp->Name);
        if (_stricmp(dn, dll) != 0) continue;
        PIMAGE_THUNK_DATA oft = (PIMAGE_THUNK_DATA)((BYTE*)mod + imp->OriginalFirstThunk);
        PIMAGE_THUNK_DATA ft  = (PIMAGE_THUNK_DATA)((BYTE*)mod + imp->FirstThunk);
        for (; oft->u1.AddressOfData; oft++, ft++) {
            if (IMAGE_SNAP_BY_ORDINAL(oft->u1.Ordinal)) continue;
            PIMAGE_IMPORT_BY_NAME ibn = (PIMAGE_IMPORT_BY_NAME)((BYTE*)mod + oft->u1.AddressOfData);
            if (strcmp((char*)ibn->Name, fn) == 0) {
                DWORD old;
                VirtualProtect(&ft->u1.Function, 4, PAGE_READWRITE, &old);
                ft->u1.Function = (DWORD)hook;
                VirtualProtect(&ft->u1.Function, 4, old, &old);
            }
        }
    }
}

typedef DWORD (__cdecl *fn_SearchDevice)(char*, int, int*);
typedef DWORD (__cdecl *fn_SearchDriveList)(char*, int, int*);
typedef DWORD (__cdecl *fn_InitDVDMultiReader)(void**);
typedef DWORD (__cdecl *fn_TermDVDMultiReader)(void*);
typedef DWORD (__cdecl *fn_GetMediaFormat)(void*, void*);
typedef DWORD (__cdecl *fn_ReadInfomationFile)(void*, const char*);
typedef int   (__cdecl *fn_GetThumbnailCount)(void*);
typedef int   (__cdecl *fn_GetIMxThumbnailCount)(void*, int, int, void*, int*);
typedef DWORD (__cdecl *fn_GetIMxThumbnail)(void*, int, void*, void*, void*);
typedef BYTE (__cdecl *fn_dvdrInit)(void);
typedef BYTE (__cdecl *fn_dvdrEnum)(void*);
typedef struct {
    DWORD idx;
    char desc[64];
} DVDR_INFO;
static BYTE __stdcall on_dvdr_enum(void *p) {
    if (!p) { printf("  [DVDR_CB] NULL (end)\n"); return 1; }
    DVDR_INFO *inf = (DVDR_INFO*)p;
    printf("  [DVDR_CB] idx=%lu desc='%.32s'\n", inf->idx, inf->desc);
    return 1;
}

int main(void) {
    DWORD t0;
    setvbuf(stdout, NULL, _IONBF, 0);
    SetDllDirectoryA("D:\\DVD Handycam ImageMixer REA\\ImageMixerWin11\\app");

    const char *devs[1] = { "\\\\.\\F:" };
    HANDLE hKeep = CreateFileA("\\\\.\\F:", GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    for (int i = 0; i < 3; i++) {
        t0 = GetTickCount();
        HANDLE hf = CreateFileA(devs[0], GENERIC_READ | GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
        DWORD open_ms = GetTickCount() - t0;
        printf("CreateFile #%d (%s) h=%p err=%lu (%lums)\n", i, devs[0], hf, GetLastError(), open_ms);
        if (hf != INVALID_HANDLE_VALUE) CloseHandle(hf);
    }
    if (hKeep != INVALID_HANDLE_VALUE) CloseHandle(hKeep);

    HMODULE hSony = LoadLibraryA("D:\\DVD Handycam ImageMixer REA\\ImageMixerWin11\\app\\sonypvi2.dll");
    HMODULE hPx   = LoadLibraryA("D:\\DVD Handycam ImageMixer REA\\ImageMixerWin11\\app\\PxDVDMRd.dll");
    HMODULE hDvdr = LoadLibraryA("D:\\DVD Handycam ImageMixer REA\\ImageMixerWin11\\app\\DVDRCTRL.dll");
    HMODULE mods[3] = { hSony, hPx, hDvdr };
    for (int i = 0; i < 3; i++) {
        patch_iat(mods[i], "KERNEL32.dll", "CreateFileA", Hook_CreateFileA);
        patch_iat(mods[i], "KERNEL32.dll", "ReadFile", Hook_ReadFile);
        patch_iat(mods[i], "KERNEL32.dll", "SetFilePointer", Hook_SetFilePointer);
        patch_iat(mods[i], "KERNEL32.dll", "GetFileSize", Hook_GetFileSize);
        patch_iat(mods[i], "KERNEL32.dll", "CloseHandle", Hook_CloseHandle);
        patch_iat(mods[i], "KERNEL32.dll", "FindFirstFileA", Hook_FindFirstFileA);
        patch_iat(mods[i], "KERNEL32.dll", "FindClose", Hook_FindClose);
        patch_iat(mods[i], "KERNEL32.dll", "DeviceIoControl", Hook_DeviceIoControl);
    }

    t0 = GetTickCount();
    load_tmpfs();
    printf("TmpFS loaded %d virtual files (%lums):\n", g_nvfiles, GetTickCount()-t0);
    for (int i = 0; i < g_nvfiles; i++) {
        printf("  %s LBA=0x%lX size=%lu\n", g_vfiles[i].name, g_vfiles[i].start_lba, g_vfiles[i].size_bytes);
    }

    char buf[1024] = {0};
    int cnt = -1, outlen = 0;
    fn_SearchDevice sd = (fn_SearchDevice)GetProcAddress(hPx, "SearchDevice");
    fn_SearchDriveList sdl = (fn_SearchDriveList)GetProcAddress(hPx, "SearchDriveList");
    fn_InitDVDMultiReader initR = (fn_InitDVDMultiReader)GetProcAddress(hPx, "InitDVDMultiReader");
    fn_TermDVDMultiReader termR = (fn_TermDVDMultiReader)GetProcAddress(hPx, "TermDVDMultiReader");
    fn_GetMediaFormat getFmt = (fn_GetMediaFormat)GetProcAddress(hPx, "GetMediaFormat");
    fn_ReadInfomationFile readInfo = (fn_ReadInfomationFile)GetProcAddress(hPx, "ReadInfomationFile");
    fn_GetThumbnailCount getCnt = (fn_GetThumbnailCount)GetProcAddress(hPx, "GetThumbnailCount");
    fn_GetIMxThumbnailCount getImxCnt = (fn_GetIMxThumbnailCount)GetProcAddress(hPx, "GetIMxThumbnailCount");
    fn_GetIMxThumbnail getImxThumb = (fn_GetIMxThumbnail)GetProcAddress(hPx, "GetIMxThumbnail");

    t0 = GetTickCount();
    DWORD r = sd(buf, sizeof(buf), &cnt);
    printf("SearchDevice -> 0x%08lX cnt=%d (%lums):", r, cnt, GetTickCount()-t0);
    for (char *p = buf; *p; p += strlen(p) + 1) printf(" '%s'", p);
    printf("\n");

    memset(buf, 0, sizeof(buf));
    t0 = GetTickCount();
    r = sdl(buf, sizeof(buf), &outlen);
    printf("SearchDriveList -> 0x%08lX len=%d (%lums):", r, outlen, GetTickCount()-t0);
    for (char *p = buf; *p; p += strlen(p) + 1) printf(" '%s'", p);
    printf("\n");

    void *rdr = NULL;
    r = initR(&rdr);
    printf("InitDVDMultiReader -> 0x%08lX rdr=%p\n", r, rdr);
    if (r == 0 && rdr) {
        t0 = GetTickCount();
        r = readInfo(rdr, "Ddx0");
        printf("ReadInfomationFile(\"Ddx0\") -> 0x%08lX (%lums)\n", r, GetTickCount()-t0);
        BYTE fmt[64] = {0};
        DWORD rf = getFmt(rdr, fmt);
        printf("GetMediaFormat -> 0x%08lX fmt=%lu [0..15]=%02X %02X %02X %02X %02X %02X %02X %02X\n",
            rf, *(DWORD*)fmt, fmt[0],fmt[1],fmt[2],fmt[3],fmt[4],fmt[5],fmt[6],fmt[7]);
        int tc = getCnt(rdr);
        printf("GetThumbnailCount -> %d\n", tc);
        int err = 0;
        int itc = getImxCnt(rdr, 0, 0, NULL, &err);
        printf("GetIMxThumbnailCount(mode=0) -> %d err=%d\n", itc, err);
        if (tc > 0 && getImxThumb) {
            DWORD req[8] = { 160, 120, 0, 0, 0, 0, 0, 0 };
            BYTE *r = (BYTE*)req;
            r[0x10] = 'W'; r[0x11] = 3; r[0x12] = 8; r[0x13] = 80;
            BYTE *tb = (BYTE*)malloc(256*1024);
            for (int idx = 1; idx <= tc; idx++) {
                BYTE outInfo[0x110] = {0};
                memset(tb, 0, 256*1024);
                DWORD tr = getImxThumb(rdr, idx, req, tb, outInfo);
                printf("  GetIMxThumbnail(%d/%d) -> 0x%08lX head=%02X %02X %02X info[0..15]=%02X %02X %02X %02X\n",
                    idx, tc, tr, tb[0], tb[1], tb[2], outInfo[0], outInfo[1], outInfo[2], outInfo[3]);
            }
            free(tb);
        }
        termR(rdr);
    }

    fn_dvdrInit dvInit = (fn_dvdrInit)GetProcAddress(hDvdr, "initializeModule");
    fn_dvdrEnum dvEnum = (fn_dvdrEnum)GetProcAddress(hDvdr, "enumDevice");
    BYTE di = dvInit ? dvInit() : 0;
    printf("DVDRCTRL initializeModule -> %u\n", di);
    if (di && dvEnum) {
        BYTE de = dvEnum((void*)on_dvdr_enum);
        printf("DVDRCTRL enumDevice -> %u\n", de);
    }
    return 0;
}
