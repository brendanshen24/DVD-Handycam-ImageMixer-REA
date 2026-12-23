#include "mac_scsi.h"

#include <CoreFoundation/CoreFoundation.h>
#include <DiskArbitration/DiskArbitration.h>
#include <IOKit/IOKitLib.h>
#include <IOKit/IOCFPlugIn.h>
#include <IOKit/storage/IOMedia.h>
#include <IOKit/storage/IODVDMedia.h>
#include <IOKit/storage/IOCDMedia.h>
#include <IOKit/scsi/SCSITaskLib.h>
#include <IOKit/scsi/SCSICommandOperationCodes.h>

#include <ctype.h>
#include <dispatch/dispatch.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

struct MacSCSISession {
    io_service_t              service;
    IOCFPlugInInterface     **plugIn;
    MMCDeviceInterface      **mmc;
    SCSITaskDeviceInterface **scsiTaskDev;
    bool                      hasExclusive;
    pthread_mutex_t           lock;
};

struct MacSCSIMonitor {
    IONotificationPortRef notifyPort;
    io_iterator_t         addedIter;
    io_iterator_t         removedIter;
    io_iterator_t         mediaAddedIter;
    io_iterator_t         mediaRemovedIter;
    dispatch_queue_t      queue;
    MacSCSIChangeCallback callback;
    void                 *context;
};

static CFMutableDictionaryRef create_authoring_matching_dict(void) {
    CFMutableDictionaryRef matching = CFDictionaryCreateMutable(
        kCFAllocatorDefault, 0, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    CFMutableDictionaryRef propMatch = CFDictionaryCreateMutable(
        kCFAllocatorDefault, 0, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    if (!matching || !propMatch) {
        if (matching) CFRelease(matching);
        if (propMatch) CFRelease(propMatch);
        return NULL;
    }
    CFDictionarySetValue(propMatch, CFSTR(kIOPropertySCSITaskDeviceCategory), CFSTR(kIOPropertySCSITaskAuthoringDevice));
    CFDictionarySetValue(matching, CFSTR(kIOPropertyMatchKey), propMatch);
    CFRelease(propMatch);
    return matching;
}

static void trim_copy(char *dst, size_t dstCap, const char *src, size_t srcLen) {
    if (dstCap == 0) return;
    size_t start = 0;
    while (start < srcLen && (src[start] == ' ' || src[start] == '\0')) start++;
    size_t end = srcLen;
    while (end > start && (src[end - 1] == ' ' || src[end - 1] == '\0' || src[end - 1] == '\r' || src[end - 1] == '\n')) {
        end--;
    }
    size_t n = end - start;
    if (n >= dstCap) n = dstCap - 1;
    memcpy(dst, src + start, n);
    dst[n] = '\0';
}

static bool cf_string_copy(CFTypeRef ref, char *out, size_t cap) {
    if (!ref || CFGetTypeID(ref) != CFStringGetTypeID() || cap == 0) return false;
    char tmp[512];
    if (!CFStringGetCString((CFStringRef)ref, tmp, sizeof(tmp), kCFStringEncodingUTF8)) {
        return false;
    }
    trim_copy(out, cap, tmp, strlen(tmp));
    return true;
}

static bool cf_number_u16(CFTypeRef ref, uint16_t *out) {
    if (!ref || CFGetTypeID(ref) != CFNumberGetTypeID()) return false;
    int32_t v = 0;
    if (!CFNumberGetValue((CFNumberRef)ref, kCFNumberSInt32Type, &v)) return false;
    *out = (uint16_t)(v & 0xFFFF);
    return true;
}

static bool contains_icase(const char *haystack, const char *needle) {
    if (!haystack || !needle || !*needle) return false;
    size_t nlen = strlen(needle);
    for (const char *p = haystack; *p; p++) {
        size_t i = 0;
        while (i < nlen && p[i] && tolower((unsigned char)p[i]) == tolower((unsigned char)needle[i])) {
            i++;
        }
        if (i == nlen) return true;
    }
    return false;
}

/* Search child IOService tree for IOMedia BSD name (e.g. "disk4") */
static void find_bsd_name_in_children(io_registry_entry_t entry, char *outBsd, size_t cap) {
    outBsd[0] = '\0';
    io_iterator_t iter = IO_OBJECT_NULL;
    if (IORegistryEntryCreateIterator(entry, kIOServicePlane, kIORegistryIterateRecursively, &iter) != KERN_SUCCESS) {
        return;
    }
    io_registry_entry_t child;
    while ((child = IOIteratorNext(iter)) != IO_OBJECT_NULL) {
        if (IOObjectConformsTo(child, kIOMediaClass)) {
            CFTypeRef wholeRef = IORegistryEntryCreateCFProperty(child, CFSTR(kIOMediaWholeKey), kCFAllocatorDefault, 0);
            bool isWhole = (wholeRef && CFGetTypeID(wholeRef) == CFBooleanGetTypeID() && CFBooleanGetValue((CFBooleanRef)wholeRef));
            if (wholeRef) CFRelease(wholeRef);

            CFTypeRef bsdRef = IORegistryEntryCreateCFProperty(child, CFSTR(kIOBSDNameKey), kCFAllocatorDefault, 0);
            if (bsdRef) {
                if (isWhole || outBsd[0] == '\0') {
                    cf_string_copy(bsdRef, outBsd, cap);
                }
                CFRelease(bsdRef);
                if (isWhole) {
                    IOObjectRelease(child);
                    break;
                }
            }
        }
        IOObjectRelease(child);
    }
    IOObjectRelease(iter);
}

/* Search parent IOService tree for USB idVendor / idProduct */
static void find_usb_ids_in_parents(io_registry_entry_t entry, uint16_t *outVid, uint16_t *outPid) {
    *outVid = 0;
    *outPid = 0;
    io_registry_entry_t cur = entry;
    IOObjectRetain(cur);
    for (int depth = 0; depth < 12; depth++) {
        CFTypeRef vidRef = IORegistryEntryCreateCFProperty(cur, CFSTR("idVendor"), kCFAllocatorDefault, 0);
        CFTypeRef pidRef = IORegistryEntryCreateCFProperty(cur, CFSTR("idProduct"), kCFAllocatorDefault, 0);
        if (vidRef && pidRef) {
            cf_number_u16(vidRef, outVid);
            cf_number_u16(pidRef, outPid);
            CFRelease(vidRef);
            CFRelease(pidRef);
            IOObjectRelease(cur);
            return;
        }
        if (vidRef) CFRelease(vidRef);
        if (pidRef) CFRelease(pidRef);

        io_registry_entry_t parent = IO_OBJECT_NULL;
        if (IORegistryEntryGetParentEntry(cur, kIOServicePlane, &parent) != KERN_SUCCESS || parent == IO_OBJECT_NULL) {
            IOObjectRelease(cur);
            return;
        }
        IOObjectRelease(cur);
        cur = parent;
    }
    IOObjectRelease(cur);
}

/* Query DiskArbitration for mount point of a BSD disk (whole disk or first mounted slice) */
static void lookup_mount_path(const char *bsdName, char *outPath, size_t cap) {
    outPath[0] = '\0';
    if (!bsdName || !*bsdName) return;

    DASessionRef session = DASessionCreate(kCFAllocatorDefault);
    if (!session) return;

    /* Check whole disk first, then slice 1 / 0 (optical discs sometimes mount on diskNs0 or diskN) */
    const char *suffixes[] = { "", "s0", "s1", "s2" };
    for (size_t i = 0; i < sizeof(suffixes) / sizeof(suffixes[0]); i++) {
        char candidate[80];
        snprintf(candidate, sizeof(candidate), "%s%s", bsdName, suffixes[i]);
        DADiskRef disk = DADiskCreateFromBSDName(kCFAllocatorDefault, session, candidate);
        if (!disk) continue;
        CFDictionaryRef desc = DADiskCopyDescription(disk);
        if (desc) {
            CFURLRef volUrl = (CFURLRef)CFDictionaryGetValue(desc, kDADiskDescriptionVolumePathKey);
            if (volUrl && CFGetTypeID(volUrl) == CFURLGetTypeID()) {
                CFStringRef pathStr = CFURLCopyFileSystemPath(volUrl, kCFURLPOSIXPathStyle);
                if (pathStr) {
                    cf_string_copy(pathStr, outPath, cap);
                    CFRelease(pathStr);
                }
            }
            CFRelease(desc);
        }
        CFRelease(disk);
        if (outPath[0] != '\0') break;
    }

    CFRelease(session);
}

static void fill_sense(const SCSI_Sense_Data *sense, MacSCSICommandResult *res) {
    if (!sense || !res) return;
    res->senseKey = sense->SENSE_KEY & 0x0F;
    res->asc      = sense->ADDITIONAL_SENSE_CODE;
    res->ascq     = sense->ADDITIONAL_SENSE_CODE_QUALIFIER;
}

static bool probe_service_info(io_service_t service, MacSCSIDeviceInfo *info) {
    memset(info, 0, sizeof(*info));

    uint64_t entryID = 0;
    if (IORegistryEntryGetRegistryEntryID(service, &entryID) != KERN_SUCCESS) {
        return false;
    }
    info->registryEntryID = entryID;

    /* Extract IORegistry vendor/product/revision from Device Characteristics (IODVDServices) or parent LUN */
    CFTypeRef devChars = IORegistryEntryCreateCFProperty(service, CFSTR("Device Characteristics"), kCFAllocatorDefault, 0);
    if (devChars && CFGetTypeID(devChars) == CFDictionaryGetTypeID()) {
        CFDictionaryRef d = (CFDictionaryRef)devChars;
        cf_string_copy(CFDictionaryGetValue(d, CFSTR("Vendor Name")), info->vendor, sizeof(info->vendor));
        cf_string_copy(CFDictionaryGetValue(d, CFSTR("Product Name")), info->product, sizeof(info->product));
        cf_string_copy(CFDictionaryGetValue(d, CFSTR("Product Revision Level")), info->revision, sizeof(info->revision));
    }
    if (devChars) CFRelease(devChars);

    if (info->vendor[0] == '\0') {
        CFTypeRef vRef = IORegistryEntrySearchCFProperty(service, kIOServicePlane, CFSTR("Vendor Identification"), kCFAllocatorDefault, kIORegistryIterateRecursively | kIORegistryIterateParents);
        if (vRef) { cf_string_copy(vRef, info->vendor, sizeof(info->vendor)); CFRelease(vRef); }
    }
    if (info->product[0] == '\0') {
        CFTypeRef pRef = IORegistryEntrySearchCFProperty(service, kIOServicePlane, CFSTR("Product Identification"), kCFAllocatorDefault, kIORegistryIterateRecursively | kIORegistryIterateParents);
        if (pRef) { cf_string_copy(pRef, info->product, sizeof(info->product)); CFRelease(pRef); }
    }
    if (info->revision[0] == '\0') {
        CFTypeRef rRef = IORegistryEntrySearchCFProperty(service, kIOServicePlane, CFSTR("Product Revision Level"), kCFAllocatorDefault, kIORegistryIterateRecursively | kIORegistryIterateParents);
        if (rRef) { cf_string_copy(rRef, info->revision, sizeof(info->revision)); CFRelease(rRef); }
    }

    find_usb_ids_in_parents(service, &info->usbVendorID, &info->usbProductID);
    find_bsd_name_in_children(service, info->bsdName, sizeof(info->bsdName));
    if (info->bsdName[0] != '\0') {
        /* macOS only publishes an IOMedia child (e.g. IODVDMedia / disk4) when a disc is physically inserted */
        info->hasMedia = true;
        lookup_mount_path(info->bsdName, info->mountPath, sizeof(info->mountPath));
    }

    /* Probe MMCDeviceInterface non-exclusively to verify media presence & fresh INQUIRY */
    IOCFPlugInInterface **plugIn = NULL;
    SInt32 score = 0;
    kern_return_t kr = IOCreatePlugInInterfaceForService(
        service, kIOMMCDeviceUserClientTypeID, kIOCFPlugInInterfaceID, &plugIn, &score);

    if (kr == KERN_SUCCESS && plugIn) {
        MMCDeviceInterface **mmc = NULL;
        HRESULT hr = (*plugIn)->QueryInterface(
            plugIn, CFUUIDGetUUIDBytes(kIOMMCDeviceInterfaceID), (LPVOID *)&mmc);
        if (hr == S_OK && mmc) {
            SCSICmd_INQUIRY_StandardData inq;
            memset(&inq, 0, sizeof(inq));
            SCSITaskStatus st = kSCSITaskStatus_No_Status;
            SCSI_Sense_Data sense;
            memset(&sense, 0, sizeof(sense));

            if ((*mmc)->Inquiry(mmc, &inq, sizeof(inq), &st, &sense) == kIOReturnSuccess &&
                st == kSCSITaskStatus_GOOD) {
                trim_copy(info->vendor, sizeof(info->vendor), (const char *)inq.VENDOR_IDENTIFICATION, 8);
                trim_copy(info->product, sizeof(info->product), (const char *)inq.PRODUCT_IDENTIFICATION, 16);
                trim_copy(info->revision, sizeof(info->revision), (const char *)inq.PRODUCT_REVISION_LEVEL, 4);
            }

            /* Test Unit Ready (retry once on Unit Attention) */
            for (int attempt = 0; attempt < 2; attempt++) {
                memset(&sense, 0, sizeof(sense));
                st = kSCSITaskStatus_No_Status;
                IOReturn turRet = (*mmc)->TestUnitReady(mmc, &st, &sense);
                if (turRet == kIOReturnSuccess && st == kSCSITaskStatus_GOOD) {
                    info->hasMedia = true;
                    break;
                }
                uint8_t sk = sense.SENSE_KEY & 0x0F;
                if (sk == 0x06) {
                    /* Unit Attention (e.g. media just changed) -> retry */
                    continue;
                }
                /* If becoming ready (02/04/01), media is present */
                if (sk == 0x02 && sense.ADDITIONAL_SENSE_CODE == 0x04) {
                    info->hasMedia = true;
                }
                break;
            }

            SCSITaskDeviceInterface **taskDev = (*mmc)->GetSCSITaskDeviceInterface(mmc);
            if (taskDev) {
                info->exclusiveAvailable = (*taskDev)->IsExclusiveAccessAvailable(taskDev);
                (*taskDev)->Release(taskDev);
            }
            (*mmc)->Release(mmc);
        }
        IODestroyPlugInInterface(plugIn);
    }

    if (info->vendor[0] == '\0') strcpy(info->vendor, "Optical");
    if (info->product[0] == '\0') strcpy(info->product, "DVD Drive");

    info->isSonyHandycam =
        (info->usbVendorID == 0x054C) ||
        contains_icase(info->vendor, "SONY") ||
        contains_icase(info->product, "DDX-") ||
        contains_icase(info->product, "HANDYCAM");

    return true;
}

static bool entry_id_exists(const MacSCSIDeviceInfo *list, int count, uint64_t id) {
    for (int i = 0; i < count; i++) {
        if (list[i].registryEntryID == id) return true;
    }
    return false;
}

static void collect_matching_services(CFMutableDictionaryRef matching, MacSCSIDeviceInfo *outDevices, int maxDevices, int *count) {
    if (!matching || *count >= maxDevices) {
        if (matching) CFRelease(matching);
        return;
    }
    io_iterator_t iter = IO_OBJECT_NULL;
    kern_return_t kr = IOServiceGetMatchingServices(kIOMainPortDefault, matching, &iter);
    if (kr != KERN_SUCCESS) return;

    io_service_t service;
    while ((service = IOIteratorNext(iter)) != IO_OBJECT_NULL && *count < maxDevices) {
        uint64_t entryID = 0;
        if (IORegistryEntryGetRegistryEntryID(service, &entryID) == KERN_SUCCESS &&
            !entry_id_exists(outDevices, *count, entryID)) {
            MacSCSIDeviceInfo info;
            if (probe_service_info(service, &info)) {
                outDevices[(*count)++] = info;
            }
        }
        IOObjectRelease(service);
    }
    IOObjectRelease(iter);
}

int mac_scsi_list_devices(MacSCSIDeviceInfo *outDevices, int maxDevices) {
    if (!outDevices || maxDevices <= 0) return 0;
    int count = 0;

    /* Primary macOS optical/MMC match: SCSITaskDeviceCategory == SCSITaskAuthoringDevice (IODVDServices, IOCDServices, IOBDServices) */
    collect_matching_services(create_authoring_matching_dict(), outDevices, maxDevices, &count);

    /* Fallback explicit optical service classes */
    const char *classNames[] = {
        "IODVDServices",
        "IOCDServices",
        "IOBDServices",
        "IOSCSIMultimediaCommandsDevice"
    };

    for (size_t c = 0; c < sizeof(classNames) / sizeof(classNames[0]) && count < maxDevices; c++) {
        collect_matching_services(IOServiceMatching(classNames[c]), outDevices, maxDevices, &count);
    }

    /* Sort Sony Handycams first so DDX-A1000 appears at the top */
    for (int i = 0; i < count; i++) {
        for (int j = i + 1; j < count; j++) {
            if (!outDevices[i].isSonyHandycam && outDevices[j].isSonyHandycam) {
                MacSCSIDeviceInfo tmp = outDevices[i];
                outDevices[i] = outDevices[j];
                outDevices[j] = tmp;
            }
        }
    }

    return count;
}

typedef struct {
    dispatch_semaphore_t sem;
    bool                 success;
} UnmountCtx;

static void unmount_cb(DADiskRef disk, DADissenterRef dissenter, void *context) {
    (void)disk;
    UnmountCtx *ctx = (UnmountCtx *)context;
    ctx->success = (dissenter == NULL);
    dispatch_semaphore_signal(ctx->sem);
}

bool mac_scsi_unmount_bsd_disk(const char *bsdName, int timeoutSeconds) {
    if (!bsdName || !*bsdName) return false;

    DASessionRef session = DASessionCreate(kCFAllocatorDefault);
    if (!session) return false;

    dispatch_queue_t q = dispatch_queue_create("com.imagemixer.da.unmount", DISPATCH_QUEUE_SERIAL);
    DASessionSetDispatchQueue(session, q);

    DADiskRef disk = DADiskCreateFromBSDName(kCFAllocatorDefault, session, bsdName);
    if (!disk) {
        DASessionSetDispatchQueue(session, NULL);
        CFRelease(session);
        dispatch_release(q);
        return false;
    }

    UnmountCtx ctx;
    ctx.sem = dispatch_semaphore_create(0);
    ctx.success = false;

    DADiskUnmount(disk, kDADiskUnmountOptionWhole, unmount_cb, &ctx);
    dispatch_time_t deadline = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(timeoutSeconds > 0 ? timeoutSeconds : 5) * NSEC_PER_SEC);
    long waited = dispatch_semaphore_wait(ctx.sem, deadline);

    DASessionSetDispatchQueue(session, NULL);
    CFRelease(disk);
    CFRelease(session);
    dispatch_release(ctx.sem);
    dispatch_release(q);

    return (waited == 0) && ctx.success;
}

MacSCSISession *mac_scsi_open(uint64_t registryEntryID, bool attemptUnmount, int32_t *outError) {
    if (outError) *outError = kIOReturnSuccess;

    CFMutableDictionaryRef matching = IORegistryEntryIDMatching(registryEntryID);
    if (!matching) {
        if (outError) *outError = kIOReturnBadArgument;
        return NULL;
    }

    io_service_t service = IOServiceGetMatchingService(kIOMainPortDefault, matching);
    if (service == IO_OBJECT_NULL) {
        if (outError) *outError = kIOReturnNotFound;
        return NULL;
    }

    IOCFPlugInInterface **plugIn = NULL;
    SInt32 score = 0;
    kern_return_t kr = IOCreatePlugInInterfaceForService(
        service, kIOMMCDeviceUserClientTypeID, kIOCFPlugInInterfaceID, &plugIn, &score);

    MMCDeviceInterface **mmc = NULL;
    SCSITaskDeviceInterface **taskDev = NULL;

    if (kr == KERN_SUCCESS && plugIn) {
        HRESULT hr = (*plugIn)->QueryInterface(
            plugIn, CFUUIDGetUUIDBytes(kIOMMCDeviceInterfaceID), (LPVOID *)&mmc);
        if (hr == S_OK && mmc) {
            taskDev = (*mmc)->GetSCSITaskDeviceInterface(mmc);
        }
    }

    /* Fallback: try kIOSCSITaskDeviceUserClientTypeID directly if MMC client failed */
    if (!taskDev) {
        if (mmc) { (*mmc)->Release(mmc); mmc = NULL; }
        if (plugIn) { IODestroyPlugInInterface(plugIn); plugIn = NULL; }
        kr = IOCreatePlugInInterfaceForService(
            service, kIOSCSITaskDeviceUserClientTypeID, kIOCFPlugInInterfaceID, &plugIn, &score);
        if (kr == KERN_SUCCESS && plugIn) {
            HRESULT hr = (*plugIn)->QueryInterface(
                plugIn, CFUUIDGetUUIDBytes(kIOSCSITaskDeviceInterfaceID), (LPVOID *)&taskDev);
            if (hr != S_OK) {
                taskDev = NULL;
            }
        }
    }

    if (!mmc && !taskDev) {
        if (plugIn) IODestroyPlugInInterface(plugIn);
        IOObjectRelease(service);
        if (outError) *outError = (kr != KERN_SUCCESS) ? kr : kIOReturnNoDevice;
        return NULL;
    }

    bool hasExclusive = false;
    if (taskDev) {
        IOReturn exRet = (*taskDev)->ObtainExclusiveAccess(taskDev);
        if (exRet == kIOReturnBusy && attemptUnmount) {
            char bsd[64] = {0};
            find_bsd_name_in_children(service, bsd, sizeof(bsd));
            if (bsd[0] != '\0' && mac_scsi_unmount_bsd_disk(bsd, 5)) {
                usleep(200000);
                exRet = (*taskDev)->ObtainExclusiveAccess(taskDev);
            }
        }
        if (exRet == kIOReturnSuccess) {
            hasExclusive = true;
        } else {
            if (outError) *outError = exRet;
        }
    }

    MacSCSISession *sess = (MacSCSISession *)calloc(1, sizeof(MacSCSISession));
    if (!sess) {
        if (taskDev) {
            if (hasExclusive) (*taskDev)->ReleaseExclusiveAccess(taskDev);
            (*taskDev)->Release(taskDev);
        }
        if (mmc) (*mmc)->Release(mmc);
        if (plugIn) IODestroyPlugInInterface(plugIn);
        IOObjectRelease(service);
        if (outError) *outError = kIOReturnNoMemory;
        return NULL;
    }

    sess->service      = service;
    sess->plugIn       = plugIn;
    sess->mmc          = mmc;
    sess->scsiTaskDev  = taskDev;
    sess->hasExclusive = hasExclusive;
    pthread_mutex_init(&sess->lock, NULL);

    if (hasExclusive && outError) *outError = kIOReturnSuccess;
    return sess;
}

void mac_scsi_close(MacSCSISession *session) {
    if (!session) return;
    pthread_mutex_lock(&session->lock);
    if (session->scsiTaskDev) {
        if (session->hasExclusive) {
            (*session->scsiTaskDev)->ReleaseExclusiveAccess(session->scsiTaskDev);
            session->hasExclusive = false;
        }
        (*session->scsiTaskDev)->Release(session->scsiTaskDev);
        session->scsiTaskDev = NULL;
    }
    if (session->mmc) {
        (*session->mmc)->Release(session->mmc);
        session->mmc = NULL;
    }
    if (session->plugIn) {
        IODestroyPlugInInterface(session->plugIn);
        session->plugIn = NULL;
    }
    if (session->service != IO_OBJECT_NULL) {
        IOObjectRelease(session->service);
        session->service = IO_OBJECT_NULL;
    }
    pthread_mutex_unlock(&session->lock);
    pthread_mutex_destroy(&session->lock);
    free(session);
}

bool mac_scsi_has_exclusive(MacSCSISession *session) {
    return session && session->hasExclusive;
}

bool mac_scsi_exec_cdb_in(MacSCSISession *session,
                          const uint8_t *cdb, uint8_t cdbLen,
                          uint8_t *outBuf, uint32_t bufLen,
                          uint32_t timeoutMs,
                          MacSCSICommandResult *outRes) {
    MacSCSICommandResult localRes;
    memset(&localRes, 0, sizeof(localRes));

    if (!session || !session->scsiTaskDev || !session->hasExclusive || !cdb || cdbLen == 0 || cdbLen > 16) {
        localRes.ioReturn = kIOReturnNotOpen;
        if (outRes) *outRes = localRes;
        return false;
    }

    pthread_mutex_lock(&session->lock);

    SCSITaskInterface **task = (*session->scsiTaskDev)->CreateSCSITask(session->scsiTaskDev);
    if (!task) {
        pthread_mutex_unlock(&session->lock);
        localRes.ioReturn = kIOReturnNoMemory;
        if (outRes) *outRes = localRes;
        return false;
    }

    SCSICommandDescriptorBlock cdbCopy;
    memset(cdbCopy, 0, sizeof(cdbCopy));
    memcpy(cdbCopy, cdb, cdbLen);

    IOReturn kr = (*task)->SetCommandDescriptorBlock(task, cdbCopy, cdbLen);
    if (kr == kIOReturnSuccess) {
        if (outBuf && bufLen > 0) {
            IOVirtualRange sg;
            sg.address = (IOVirtualAddress)outBuf;
            sg.length  = bufLen;
            kr = (*task)->SetScatterGatherEntries(
                task, &sg, 1, bufLen, kSCSIDataTransfer_FromTargetToInitiator);
        } else {
            kr = (*task)->SetScatterGatherEntries(
                task, NULL, 0, 0, kSCSIDataTransfer_NoDataTransfer);
        }
    }
    if (kr == kIOReturnSuccess) {
        kr = (*task)->SetTimeoutDuration(task, timeoutMs > 0 ? timeoutMs : 15000);
    }

    SCSI_Sense_Data sense;
    memset(&sense, 0, sizeof(sense));
    SCSITaskStatus taskStatus = kSCSITaskStatus_No_Status;
    UInt64 realized = 0;

    if (kr == kIOReturnSuccess) {
        kr = (*task)->ExecuteTaskSync(task, &sense, &taskStatus, &realized);
    }

    SCSIServiceResponse svcResp = kSCSIServiceResponse_SERVICE_DELIVERY_OR_TARGET_FAILURE;
    (*task)->GetSCSIServiceResponse(task, &svcResp);

    (*task)->Release(task);
    pthread_mutex_unlock(&session->lock);

    localRes.ioReturn         = kr;
    localRes.serviceResponse  = (uint8_t)svcResp;
    localRes.taskStatus       = (uint8_t)taskStatus;
    localRes.bytesTransferred = realized;
    fill_sense(&sense, &localRes);

    if (outRes) *outRes = localRes;
    return (kr == kIOReturnSuccess &&
            svcResp == kSCSIServiceResponse_TASK_COMPLETE &&
            taskStatus == kSCSITaskStatus_GOOD);
}

bool mac_scsi_inquiry(MacSCSISession *session, uint8_t *outBuf, uint32_t bufLen, MacSCSICommandResult *outRes) {
    if (!session || !outBuf || bufLen < 36) return false;
    uint32_t reqLen = (bufLen > 255) ? 255 : bufLen;
    if (session->hasExclusive) {
        uint8_t cdb[6] = { 0x12, 0, 0, 0, (uint8_t)reqLen, 0 };
        return mac_scsi_exec_cdb_in(session, cdb, 6, outBuf, reqLen, 5000, outRes);
    }
    if (session->mmc) {
        pthread_mutex_lock(&session->lock);
        SCSITaskStatus st = kSCSITaskStatus_No_Status;
        SCSI_Sense_Data sense;
        memset(&sense, 0, sizeof(sense));
        uint32_t clamped = reqLen > sizeof(SCSICmd_INQUIRY_StandardData) ? (uint32_t)sizeof(SCSICmd_INQUIRY_StandardData) : reqLen;
        IOReturn kr = (*session->mmc)->Inquiry(session->mmc, (SCSICmd_INQUIRY_StandardData *)outBuf, clamped, &st, &sense);
        pthread_mutex_unlock(&session->lock);
        if (outRes) {
            memset(outRes, 0, sizeof(*outRes));
            outRes->ioReturn = kr;
            outRes->taskStatus = (uint8_t)st;
            outRes->bytesTransferred = (kr == kIOReturnSuccess && st == kSCSITaskStatus_GOOD) ? clamped : 0;
            fill_sense(&sense, outRes);
        }
        return (kr == kIOReturnSuccess && st == kSCSITaskStatus_GOOD);
    }
    return false;
}

bool mac_scsi_test_unit_ready(MacSCSISession *session, MacSCSICommandResult *outRes) {
    if (!session) return false;
    if (session->hasExclusive) {
        uint8_t cdb[6] = { 0x00, 0, 0, 0, 0, 0 };
        return mac_scsi_exec_cdb_in(session, cdb, 6, NULL, 0, 5000, outRes);
    }
    if (session->mmc) {
        pthread_mutex_lock(&session->lock);
        SCSITaskStatus st = kSCSITaskStatus_No_Status;
        SCSI_Sense_Data sense;
        memset(&sense, 0, sizeof(sense));
        IOReturn kr = (*session->mmc)->TestUnitReady(session->mmc, &st, &sense);
        pthread_mutex_unlock(&session->lock);
        if (outRes) {
            memset(outRes, 0, sizeof(*outRes));
            outRes->ioReturn = kr;
            outRes->taskStatus = (uint8_t)st;
            fill_sense(&sense, outRes);
        }
        return (kr == kIOReturnSuccess && st == kSCSITaskStatus_GOOD);
    }
    return false;
}

bool mac_scsi_read_disc_info(MacSCSISession *session, uint8_t *outBuf, uint16_t bufLen, MacSCSICommandResult *outRes) {
    if (!session || !outBuf || bufLen < 32) return false;
    if (session->hasExclusive) {
        uint8_t cdb[10] = { 0x51, 0, 0, 0, 0, 0, 0, (uint8_t)(bufLen >> 8), (uint8_t)(bufLen & 0xFF), 0 };
        for (int attempt = 0; attempt < 3; attempt++) {
            MacSCSICommandResult r;
            if (mac_scsi_exec_cdb_in(session, cdb, 10, outBuf, bufLen, 10000, &r)) {
                if (outRes) *outRes = r;
                return true;
            }
            if (outRes) *outRes = r;
            if (r.senseKey == 0x06 || (r.senseKey == 0x02 && r.asc == 0x04)) {
                usleep(250000);
                continue;
            }
            break;
        }
        return false;
    }
    if (session->mmc) {
        pthread_mutex_lock(&session->lock);
        SCSITaskStatus st = kSCSITaskStatus_No_Status;
        SCSI_Sense_Data sense;
        memset(&sense, 0, sizeof(sense));
        IOReturn kr = (*session->mmc)->ReadDiscInformation(session->mmc, outBuf, bufLen, &st, &sense);
        pthread_mutex_unlock(&session->lock);
        if (outRes) {
            memset(outRes, 0, sizeof(*outRes));
            outRes->ioReturn = kr;
            outRes->taskStatus = (uint8_t)st;
            outRes->bytesTransferred = (kr == kIOReturnSuccess && st == kSCSITaskStatus_GOOD) ? bufLen : 0;
            fill_sense(&sense, outRes);
        }
        return (kr == kIOReturnSuccess && st == kSCSITaskStatus_GOOD);
    }
    return false;
}

bool mac_scsi_read_track_info(MacSCSISession *session, uint8_t addrType, uint32_t trackOrLba,
                              uint8_t *outBuf, uint16_t bufLen, MacSCSICommandResult *outRes) {
    if (!session || !outBuf || bufLen < 28) return false;
    if (session->hasExclusive) {
        uint8_t cdb[10] = {
            0x52,
            (uint8_t)(addrType & 0x03),
            (uint8_t)(trackOrLba >> 24),
            (uint8_t)(trackOrLba >> 16),
            (uint8_t)(trackOrLba >> 8),
            (uint8_t)(trackOrLba & 0xFF),
            0,
            (uint8_t)(bufLen >> 8),
            (uint8_t)(bufLen & 0xFF),
            0
        };
        for (int attempt = 0; attempt < 3; attempt++) {
            MacSCSICommandResult r;
            if (mac_scsi_exec_cdb_in(session, cdb, 10, outBuf, bufLen, 10000, &r)) {
                if (outRes) *outRes = r;
                return true;
            }
            if (outRes) *outRes = r;
            if (r.senseKey == 0x06 || (r.senseKey == 0x02 && r.asc == 0x04)) {
                usleep(250000);
                continue;
            }
            break;
        }
        return false;
    }
    if (session->mmc) {
        pthread_mutex_lock(&session->lock);
        SCSITaskStatus st = kSCSITaskStatus_No_Status;
        SCSI_Sense_Data sense;
        memset(&sense, 0, sizeof(sense));
        IOReturn kr = (*session->mmc)->ReadTrackInformation(
            session->mmc, addrType & 0x03, trackOrLba, outBuf, bufLen, &st, &sense);
        pthread_mutex_unlock(&session->lock);
        if (outRes) {
            memset(outRes, 0, sizeof(*outRes));
            outRes->ioReturn = kr;
            outRes->taskStatus = (uint8_t)st;
            outRes->bytesTransferred = (kr == kIOReturnSuccess && st == kSCSITaskStatus_GOOD) ? bufLen : 0;
            fill_sense(&sense, outRes);
        }
        return (kr == kIOReturnSuccess && st == kSCSITaskStatus_GOOD);
    }
    return false;
}

bool mac_scsi_read_sectors(MacSCSISession *session,
                           uint32_t startLBA, uint16_t sectorCount,
                           uint8_t *outBuf,
                           MacSCSICommandResult *outRes) {
    if (!session || !outBuf || sectorCount == 0) return false;
    uint32_t xferLen = (uint32_t)sectorCount * 2048u;
    uint8_t cdb[10] = {
        0x28, /* READ(10) */
        0x00,
        (uint8_t)(startLBA >> 24),
        (uint8_t)(startLBA >> 16),
        (uint8_t)(startLBA >> 8),
        (uint8_t)(startLBA & 0xFF),
        0x00,
        (uint8_t)(sectorCount >> 8),
        (uint8_t)(sectorCount & 0xFF),
        0x00
    };

    for (int attempt = 0; attempt < 4; attempt++) {
        MacSCSICommandResult r;
        if (mac_scsi_exec_cdb_in(session, cdb, 10, outBuf, xferLen, 20000, &r)) {
            if (outRes) *outRes = r;
            return true;
        }
        if (outRes) *outRes = r;
        /* Retry on Unit Attention (0x06) or Drive Becoming Ready (0x02 / 0x04) */
        if (r.senseKey == 0x06 || (r.senseKey == 0x02 && r.asc == 0x04)) {
            usleep(300000);
            continue;
        }
        /* Retry once on transient medium/hardware read error */
        if (attempt == 0 && (r.senseKey == 0x03 || r.senseKey == 0x04)) {
            usleep(100000);
            continue;
        }
        break;
    }
    return false;
}

bool mac_scsi_eject(MacSCSISession *session, MacSCSICommandResult *outRes) {
    if (!session) return false;
    if (session->hasExclusive) {
        /* PREVENT ALLOW MEDIUM REMOVAL (0x1E) -> allow */
        uint8_t allowCdb[6] = { 0x1E, 0, 0, 0, 0, 0 };
        mac_scsi_exec_cdb_in(session, allowCdb, 6, NULL, 0, 5000, NULL);
        /* START STOP UNIT (0x1B): LoEj=1, Start=0 -> eject */
        uint8_t ejectCdb[6] = { 0x1B, 0, 0, 0, 0x02, 0 };
        return mac_scsi_exec_cdb_in(session, ejectCdb, 6, NULL, 0, 10000, outRes);
    }
    if (session->mmc) {
        pthread_mutex_lock(&session->lock);
        IOReturn kr = (*session->mmc)->SetTrayState(session->mmc, kMMCDeviceTrayOpen);
        pthread_mutex_unlock(&session->lock);
        if (outRes) {
            memset(outRes, 0, sizeof(*outRes));
            outRes->ioReturn = kr;
        }
        return kr == kIOReturnSuccess;
    }
    return false;
}

static void drain_and_notify(void *refcon, io_iterator_t iter) {
    MacSCSIMonitor *mon = (MacSCSIMonitor *)refcon;
    bool any = false;
    io_service_t svc;
    while ((svc = IOIteratorNext(iter)) != IO_OBJECT_NULL) {
        any = true;
        IOObjectRelease(svc);
    }
    if (any && mon && mon->callback) {
        mon->callback(mon->context);
    }
}

MacSCSIMonitor *mac_scsi_monitor_start(MacSCSIChangeCallback callback, void *context) {
    MacSCSIMonitor *mon = (MacSCSIMonitor *)calloc(1, sizeof(MacSCSIMonitor));
    if (!mon) return NULL;
    mon->callback = callback;
    mon->context  = context;
    mon->queue    = dispatch_queue_create("com.imagemixer.iokit.monitor", DISPATCH_QUEUE_SERIAL);
    mon->notifyPort = IONotificationPortCreate(kIOMainPortDefault);
    if (!mon->notifyPort) {
        dispatch_release(mon->queue);
        free(mon);
        return NULL;
    }
    IONotificationPortSetDispatchQueue(mon->notifyPort, mon->queue);

    CFMutableDictionaryRef matchAdd = create_authoring_matching_dict();
    CFMutableDictionaryRef matchRem = create_authoring_matching_dict();
    if (matchAdd) {
        if (IOServiceAddMatchingNotification(mon->notifyPort, kIOFirstMatchNotification, matchAdd,
                                             drain_and_notify, mon, &mon->addedIter) == KERN_SUCCESS) {
            io_service_t svc;
            while ((svc = IOIteratorNext(mon->addedIter)) != IO_OBJECT_NULL) {
                IOObjectRelease(svc);
            }
        }
    }
    if (matchRem) {
        if (IOServiceAddMatchingNotification(mon->notifyPort, kIOTerminatedNotification, matchRem,
                                             drain_and_notify, mon, &mon->removedIter) == KERN_SUCCESS) {
            io_service_t svc;
            while ((svc = IOIteratorNext(mon->removedIter)) != IO_OBJECT_NULL) {
                IOObjectRelease(svc);
            }
        }
    }
    /* Also watch IODVDMedia arrival/removal so inserting/ejecting a disc refreshes immediately */
    CFMutableDictionaryRef mediaAdd = IOServiceMatching(kIODVDMediaClass);
    CFMutableDictionaryRef mediaRem = IOServiceMatching(kIODVDMediaClass);
    if (mediaAdd) {
        if (IOServiceAddMatchingNotification(mon->notifyPort, kIOFirstMatchNotification, mediaAdd,
                                             drain_and_notify, mon, &mon->mediaAddedIter) == KERN_SUCCESS) {
            io_service_t svc;
            while ((svc = IOIteratorNext(mon->mediaAddedIter)) != IO_OBJECT_NULL) {
                IOObjectRelease(svc);
            }
        }
    }
    if (mediaRem) {
        if (IOServiceAddMatchingNotification(mon->notifyPort, kIOTerminatedNotification, mediaRem,
                                             drain_and_notify, mon, &mon->mediaRemovedIter) == KERN_SUCCESS) {
            io_service_t svc;
            while ((svc = IOIteratorNext(mon->mediaRemovedIter)) != IO_OBJECT_NULL) {
                IOObjectRelease(svc);
            }
        }
    }
    return mon;
}

void mac_scsi_monitor_stop(MacSCSIMonitor *monitor) {
    if (!monitor) return;
    if (monitor->addedIter != IO_OBJECT_NULL) {
        IOObjectRelease(monitor->addedIter);
        monitor->addedIter = IO_OBJECT_NULL;
    }
    if (monitor->removedIter != IO_OBJECT_NULL) {
        IOObjectRelease(monitor->removedIter);
        monitor->removedIter = IO_OBJECT_NULL;
    }
    if (monitor->mediaAddedIter != IO_OBJECT_NULL) {
        IOObjectRelease(monitor->mediaAddedIter);
        monitor->mediaAddedIter = IO_OBJECT_NULL;
    }
    if (monitor->mediaRemovedIter != IO_OBJECT_NULL) {
        IOObjectRelease(monitor->mediaRemovedIter);
        monitor->mediaRemovedIter = IO_OBJECT_NULL;
    }
    if (monitor->notifyPort) {
        IONotificationPortDestroy(monitor->notifyPort);
        monitor->notifyPort = NULL;
    }
    if (monitor->queue) {
        dispatch_release(monitor->queue);
        monitor->queue = NULL;
    }
    free(monitor);
}
