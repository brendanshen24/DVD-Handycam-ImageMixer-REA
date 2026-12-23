#ifndef IMX_TMPFS_H
#define IMX_TMPFS_H

#include <windows.h>
#include <string.h>
#include <stdio.h>

#define IMX_MAX_VFILES 256

typedef struct {
    char      name[32];
    DWORD     startLba;
    ULONGLONG sizeBytes;
} TMP_VFILE;

static __inline DWORD ImxBe32(const BYTE *p) {
    return ((DWORD)p[0] << 24) | ((DWORD)p[1] << 16) | ((DWORD)p[2] << 8) | (DWORD)p[3];
}

static __inline WORD ImxBe16(const BYTE *p) {
    return (WORD)(((WORD)p[0] << 8) | (WORD)p[1]);
}

/* Matches "\\.\Ddx<N>" optionally followed by '\' or '/', returning N and remainder. */
static __inline BOOL ImxMatchDdxPathA(const char *path, int *outIdx, const char **outRel) {
    const char *q;
    int n = 0;
    if (!path || _strnicmp(path, "\\\\.\\Ddx", 7) != 0) return FALSE;
    q = path + 7;
    if (*q < '0' || *q > '9') return FALSE;
    while (*q >= '0' && *q <= '9') {
        n = n * 10 + (*q - '0');
        q++;
    }
    if (*q != '\0' && *q != '\\' && *q != '/') return FALSE;
    if (outIdx) *outIdx = n;
    if (outRel) *outRel = q;
    return TRUE;
}

static __inline BOOL ImxWildcardMatchI(const char *pat, const char *str) {
    const char *star = NULL, *ss = NULL;
    while (*str) {
        char pc = *pat, sc = *str;
        if (pc >= 'A' && pc <= 'Z') pc += 32;
        if (sc >= 'A' && sc <= 'Z') sc += 32;
        if (pc == sc || pc == '?') {
            pat++;
            str++;
        } else if (pc == '*') {
            star = pat++;
            ss = str;
        } else if (star) {
            pat = star + 1;
            str = ++ss;
        } else {
            return FALSE;
        }
    }
    while (*pat == '*') pat++;
    return *pat == '\0';
}

/* Parses one 2048-byte DVDV-TMPVMGI sector into virtual VIDEO_TS files. */
static __inline int ImxParseTmpVmgi(const BYTE dvdv[2048], TMP_VFILE *out, int maxFiles) {
    int n, i, count = 0;
    DWORD tblOff;
    if (!dvdv || !out || maxFiles <= 0) return 0;
    if (memcmp(dvdv, "DVDV-TMPVMGI", 12) != 0) return 0;
    n = dvdv[0x24];
    tblOff = ImxBe32(dvdv + 0x60);
    if (tblOff >= 2048 || (DWORD)n * 0x80u > 2048u - tblOff) return 0;

    for (i = 0; i < n && count + 3 <= maxFiles; i++) {
        const BYTE *e = dvdv + tblOff + i * 0x80;
        DWORD ifoLba = ImxBe32(e + 0x00);
        DWORD bupLba = ImxBe32(e + 0x04);
        DWORD vobLba = ImxBe32(e + 0x08);
        DWORD vobSecs = ImxBe32(e + 0x0C);
        DWORD ifoSecs = ImxBe16(e + 0x16);

        _snprintf_s(out[count].name, sizeof(out[count].name), _TRUNCATE, "VIDEO_TS\\VTS_%02d_0.IFO", i + 1);
        out[count].startLba = ifoLba;
        out[count].sizeBytes = (ULONGLONG)ifoSecs * 2048ULL;
        count++;

        _snprintf_s(out[count].name, sizeof(out[count].name), _TRUNCATE, "VIDEO_TS\\VTS_%02d_0.BUP", i + 1);
        out[count].startLba = bupLba;
        out[count].sizeBytes = (ULONGLONG)ifoSecs * 2048ULL;
        count++;

        _snprintf_s(out[count].name, sizeof(out[count].name), _TRUNCATE, "VIDEO_TS\\VTS_%02d_1.VOB", i + 1);
        out[count].startLba = vobLba;
        out[count].sizeBytes = (ULONGLONG)vobSecs * 2048ULL;
        count++;
    }
    return count;
}

#endif
