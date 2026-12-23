#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <winioctl.h>
#include <ntddscsi.h>
#include <stddef.h>
#include <string.h>
#include <stdio.h>

/* WNASPI32 constants matching XP ASPI ABI */
#define SC_HA_INQUIRY        0x00
#define SC_GET_DEV_TYPE      0x01
#define SC_EXEC_SCSI_CMD     0x02
#define SC_ABORT_SRB         0x03
#define SC_RESET_DEV         0x04
#define SC_GET_DISK_INFO     0x06
#define SC_RESCAN_SCSI_BUS   0x07
#define SC_GETSET_TIMEOUTS   0x08

#define SS_PENDING           0x00
#define SS_COMP              0x01
#define SS_ERR               0x04
#define SS_INVALID_CMD       0x80
#define SS_INVALID_HA        0x81
#define SS_NO_DEVICE         0x82
#define SS_NO_ADAPTERS       0xE8

#define SRB_POSTING          0x01
#define SRB_DIR_IN           0x08
#define SRB_DIR_OUT          0x10
#define SRB_EVENT_NOTIFY     0x40

#define HASTAT_OK            0x00
#define HASTAT_SEL_TO        0x11
#define HASTAT_DO_DU         0x12
#define DTYPE_CDROM          0x05

#pragma pack(push, 1)
typedef struct {
    BYTE  SRB_Cmd;
    BYTE  SRB_Status;
    BYTE  SRB_HaId;
    BYTE  SRB_Flags;
    DWORD SRB_Hdr_Rsvd;
} SRB_Hdr;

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
} SRB_HAInquiry;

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
} SRB_GDEVBlock;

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
} SRB_ExecSCSICmd;

typedef struct {
    BYTE  SRB_Cmd;
    BYTE  SRB_Status;
    BYTE  SRB_HaId;
    BYTE  SRB_Flags;
    DWORD SRB_Hdr_Rsvd;
    VOID *SRB_ToAbort;
} SRB_Abort;

typedef struct {
    BYTE  SRB_Cmd;
    BYTE  SRB_Status;
    BYTE  SRB_HaId;
    BYTE  SRB_Flags;
    DWORD SRB_Hdr_Rsvd;
    BYTE  SRB_Target;
    BYTE  SRB_Lun;
    BYTE  SRB_Rsvd1[12];
    BYTE  SRB_HaStat;
    BYTE  SRB_TargStat;
    VOID *SRB_PostProc;
    BYTE  SRB_Rsvd2[36];
} SRB_BusDeviceReset;

typedef struct {
    BYTE  SRB_Cmd;
    BYTE  SRB_Status;
    BYTE  SRB_HaId;
    BYTE  SRB_Flags;
    DWORD SRB_Hdr_Rsvd;
    DWORD SRB_BufLen;
    VOID *SRB_BufPointer;
    BYTE  SRB_Rsvd[32];
} ASPI32BUFF;
#pragma pack(pop)

typedef struct {
    SCSI_PASS_THROUGH_DIRECT spt;
    ULONG Filler;
    BYTE  SenseBuf[32];
} SPTD_WITH_SENSE;

#define MAX_OPTICAL_DRIVES 16

typedef struct {
    char  driveLetter;
    char  devicePath[16];
    char  idLabel[17];
    DWORD timeoutMs;
} OPTICAL_DRIVE;

static CRITICAL_SECTION g_cs;
static OPTICAL_DRIVE    g_drives[MAX_OPTICAL_DRIVES];
static DWORD            g_driveCount = 0;
static BOOL             g_scanned = FALSE;

static void ScanOpticalDrives(void) {
    char buf[512];
    DWORD len, pos;

    EnterCriticalSection(&g_cs);
    g_driveCount = 0;
    memset(g_drives, 0, sizeof(g_drives));

    len = GetLogicalDriveStringsA(sizeof(buf) - 1, buf);
    pos = 0;
    while (pos < len && g_driveCount < MAX_OPTICAL_DRIVES) {
        const char *root = &buf[pos];
        size_t slen = strlen(root);
        if (slen >= 2 && GetDriveTypeA(root) == DRIVE_CDROM) {
            OPTICAL_DRIVE *d = &g_drives[g_driveCount];
            d->driveLetter = root[0];
            _snprintf_s(d->devicePath, sizeof(d->devicePath), _TRUNCATE, "\\\\.\\%c:", d->driveLetter);
            _snprintf_s(d->idLabel, sizeof(d->idLabel), _TRUNCATE, "SPTI Drive %c:   ", d->driveLetter);
            d->timeoutMs = 30000;
            g_driveCount++;
        }
        pos += (DWORD)(slen + 1);
    }
    g_scanned = TRUE;
    LeaveCriticalSection(&g_cs);
}

static void EnsureScanned(void) {
    if (!g_scanned) {
        ScanOpticalDrives();
    }
}

static void NotifySRB(SRB_Hdr *hdr) {
    if ((hdr->SRB_Flags & SRB_EVENT_NOTIFY) && hdr->SRB_Cmd == SC_EXEC_SCSI_CMD) {
        SRB_ExecSCSICmd *ex = (SRB_ExecSCSICmd *)hdr;
        if (ex->SRB_PostProc) {
            SetEvent((HANDLE)ex->SRB_PostProc);
        }
    } else if ((hdr->SRB_Flags & SRB_POSTING) && hdr->SRB_Cmd == SC_EXEC_SCSI_CMD) {
        SRB_ExecSCSICmd *ex = (SRB_ExecSCSICmd *)hdr;
        HWND hwnd = (HWND)ex->SRB_PostProc;
        if (hwnd && IsWindow(hwnd)) {
            UINT msg = RegisterWindowMessageA("ASPI32_POST");
            PostMessageA(hwnd, msg, (WPARAM)hdr->SRB_Status, (LPARAM)hdr);
        }
    }
}

static BYTE ExecScsiCmd(SRB_ExecSCSICmd *ex) {
    OPTICAL_DRIVE drv;
    HANDLE hDev;
    SPTD_WITH_SENSE sptd;
    DWORD bytesRet = 0;
    BOOL ok;
    BYTE cdbLen, senseLen;

    EnterCriticalSection(&g_cs);
    if (ex->SRB_HaId >= g_driveCount) {
        LeaveCriticalSection(&g_cs);
        ex->SRB_HaStat = HASTAT_SEL_TO;
        ex->SRB_Status = SS_INVALID_HA;
        return SS_INVALID_HA;
    }
    if (ex->SRB_Target != 0 || ex->SRB_Lun != 0) {
        LeaveCriticalSection(&g_cs);
        ex->SRB_HaStat = HASTAT_SEL_TO;
        ex->SRB_Status = SS_NO_DEVICE;
        return SS_NO_DEVICE;
    }
    drv = g_drives[ex->SRB_HaId];
    LeaveCriticalSection(&g_cs);

    hDev = CreateFileA(drv.devicePath,
                       GENERIC_READ | GENERIC_WRITE,
                       FILE_SHARE_READ | FILE_SHARE_WRITE,
                       NULL,
                       OPEN_EXISTING,
                       0,
                       NULL);
    if (hDev == INVALID_HANDLE_VALUE) {
        ex->SRB_HaStat = HASTAT_SEL_TO;
        ex->SRB_TargStat = 0;
        ex->SRB_Status = SS_ERR;
        return SS_ERR;
    }

    memset(&sptd, 0, sizeof(sptd));
    cdbLen = ex->SRB_CDBLen;
    if (cdbLen == 0 || cdbLen > 16) cdbLen = 12;
    senseLen = ex->SRB_SenseLen;
    if (senseLen > sizeof(sptd.SenseBuf)) senseLen = sizeof(sptd.SenseBuf);

    sptd.spt.Length = sizeof(SCSI_PASS_THROUGH_DIRECT);
    sptd.spt.CdbLength = cdbLen;
    sptd.spt.SenseInfoLength = senseLen;
    sptd.spt.SenseInfoOffset = offsetof(SPTD_WITH_SENSE, SenseBuf);
    sptd.spt.TimeOutValue = (drv.timeoutMs >= 1000) ? (drv.timeoutMs / 1000) : 30;
    memcpy(sptd.spt.Cdb, ex->CDBByte, cdbLen);

    if (ex->SRB_BufLen == 0 || ex->SRB_BufPointer == NULL) {
        sptd.spt.DataIn = SCSI_IOCTL_DATA_UNSPECIFIED;
        sptd.spt.DataTransferLength = 0;
        sptd.spt.DataBuffer = NULL;
    } else if ((ex->SRB_Flags & (SRB_DIR_IN | SRB_DIR_OUT)) == SRB_DIR_OUT) {
        sptd.spt.DataIn = SCSI_IOCTL_DATA_OUT;
        sptd.spt.DataTransferLength = ex->SRB_BufLen;
        sptd.spt.DataBuffer = ex->SRB_BufPointer;
    } else {
        sptd.spt.DataIn = SCSI_IOCTL_DATA_IN;
        sptd.spt.DataTransferLength = ex->SRB_BufLen;
        sptd.spt.DataBuffer = ex->SRB_BufPointer;
    }

    ok = DeviceIoControl(hDev,
                         IOCTL_SCSI_PASS_THROUGH_DIRECT,
                         &sptd, sizeof(sptd),
                         &sptd, sizeof(sptd),
                         &bytesRet, NULL);
    CloseHandle(hDev);

    if (senseLen > 0) {
        memcpy(ex->SenseArea, sptd.SenseBuf, senseLen);
    }

    if (!ok) {
        ex->SRB_HaStat = HASTAT_DO_DU;
        ex->SRB_TargStat = sptd.spt.ScsiStatus;
        ex->SRB_Status = SS_ERR;
        return SS_ERR;
    }

    ex->SRB_HaStat = HASTAT_OK;
    ex->SRB_TargStat = sptd.spt.ScsiStatus;
    ex->SRB_Status = (sptd.spt.ScsiStatus == 0) ? SS_COMP : SS_ERR;
    return ex->SRB_Status;
}

DWORD __cdecl GetASPI32SupportInfo(void) {
    ScanOpticalDrives();
    /* Keep SS_COMP (0x01) in high byte even with 0 drives so ImageMixer doesn't throw ASPI init errors */
    return ((DWORD)SS_COMP << 8) | (g_driveCount & 0xFF);
}

DWORD __cdecl SendASPI32Command(void *lpsrb) {
    SRB_Hdr *hdr = (SRB_Hdr *)lpsrb;
    if (!hdr) return SS_INVALID_CMD;
    EnsureScanned();

    switch (hdr->SRB_Cmd) {
    case SC_HA_INQUIRY: {
        SRB_HAInquiry *ha = (SRB_HAInquiry *)lpsrb;
        EnterCriticalSection(&g_cs);
        if (hdr->SRB_HaId >= g_driveCount && !(hdr->SRB_HaId == 0 && g_driveCount == 0)) {
            LeaveCriticalSection(&g_cs);
            hdr->SRB_Status = SS_INVALID_HA;
            return SS_INVALID_HA;
        }
        ha->HA_Count = (BYTE)g_driveCount;
        ha->HA_SCSI_ID = 7;
        memcpy(ha->HA_ManagerId, "SPTI-ASPI Win11 ", 16);
        if (hdr->SRB_HaId < g_driveCount) {
            memcpy(ha->HA_Identifier, g_drives[hdr->SRB_HaId].idLabel, 16);
        } else {
            memcpy(ha->HA_Identifier, "No Optical Drive", 16);
        }
        memset(ha->HA_Unique, 0, sizeof(ha->HA_Unique));
        *(DWORD *)&ha->HA_Unique[0] = 0x00010000; /* 64KB max transfer */
        ha->HA_Unique[4] = 8;                     /* max targets */
        ha->HA_Rsvd1 = 0;
        LeaveCriticalSection(&g_cs);
        hdr->SRB_Status = SS_COMP;
        return SS_COMP;
    }
    case SC_GET_DEV_TYPE: {
        SRB_GDEVBlock *gd = (SRB_GDEVBlock *)lpsrb;
        EnterCriticalSection(&g_cs);
        if (gd->SRB_HaId >= g_driveCount) {
            LeaveCriticalSection(&g_cs);
            gd->SRB_Status = SS_INVALID_HA;
            return SS_INVALID_HA;
        }
        LeaveCriticalSection(&g_cs);
        if (gd->SRB_Target == 0 && gd->SRB_Lun == 0) {
            gd->SRB_DeviceType = DTYPE_CDROM;
            gd->SRB_Status = SS_COMP;
            return SS_COMP;
        }
        gd->SRB_DeviceType = 0x1F;
        gd->SRB_Status = SS_NO_DEVICE;
        return SS_NO_DEVICE;
    }
    case SC_EXEC_SCSI_CMD: {
        SRB_ExecSCSICmd *ex = (SRB_ExecSCSICmd *)lpsrb;
        BYTE st = ExecScsiCmd(ex);
        NotifySRB(hdr);
        return st;
    }
    case SC_ABORT_SRB:
        hdr->SRB_Status = SS_COMP;
        return SS_COMP;
    case SC_RESET_DEV: {
        SRB_BusDeviceReset *rst = (SRB_BusDeviceReset *)lpsrb;
        rst->SRB_HaStat = HASTAT_OK;
        rst->SRB_TargStat = 0;
        rst->SRB_Status = SS_COMP;
        return SS_COMP;
    }
    case SC_RESCAN_SCSI_BUS:
        ScanOpticalDrives();
        hdr->SRB_Status = SS_COMP;
        return SS_COMP;
    case SC_GETSET_TIMEOUTS:
        hdr->SRB_Status = SS_COMP;
        return SS_COMP;
    default:
        hdr->SRB_Status = SS_INVALID_CMD;
        return SS_INVALID_CMD;
    }
}

BOOL __cdecl GetASPI32Buffer(ASPI32BUFF *pab) {
    if (!pab || !pab->SRB_BufLen) return FALSE;
    pab->SRB_BufPointer = VirtualAlloc(NULL, pab->SRB_BufLen, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE);
    pab->SRB_Status = pab->SRB_BufPointer ? SS_COMP : SS_ERR;
    return pab->SRB_BufPointer != NULL;
}

BOOL __cdecl FreeASPI32Buffer(ASPI32BUFF *pab) {
    if (!pab || !pab->SRB_BufPointer) return FALSE;
    VirtualFree(pab->SRB_BufPointer, 0, MEM_RELEASE);
    pab->SRB_BufPointer = NULL;
    pab->SRB_Status = SS_COMP;
    return TRUE;
}

BOOL __cdecl TranslateASPI32Address(DWORD *pdwPath, DWORD *pdwDevNode) {
    (void)pdwPath;
    (void)pdwDevNode;
    return FALSE;
}

DWORD __cdecl GetASPI32DLLVersion(void) {
    return 0x04070001;
}

BOOL WINAPI DllMain(HINSTANCE hInst, DWORD reason, LPVOID reserved) {
    (void)hInst;
    (void)reserved;
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hInst);
        InitializeCriticalSection(&g_cs);
    } else if (reason == DLL_PROCESS_DETACH) {
        DeleteCriticalSection(&g_cs);
    }
    return TRUE;
}
