#include <windows.h>
#include <stdio.h>
#include <dshow.h>
#pragma comment(lib, "ole32.lib")
#pragma comment(lib, "advapi32.lib")
#pragma comment(lib, "strmiids.lib")

typedef HRESULT (__stdcall *fn_DllReg)(void);

int main() {
    // Test RegOverridePredefKey HKCR -> HKCU\Software\Classes for ImxPsSpl.ax, MPGVIDEO.AX, px_ac3dec.ax, NInFilter.ax? Wait: check if CoCreateInstance in DirectShow sees HKCU\Software\Classes!
    HKEY hUserClasses = NULL;
    LONG rc = RegOpenKeyExW(HKEY_CURRENT_USER, L"Software\\Classes", 0, KEY_ALL_ACCESS, &hUserClasses);
    printf("Open HKCU\\Software\\Classes -> %ld\n", rc);
    if (rc == 0) {
        RegOverridePredefKey(HKEY_CLASSES_ROOT, hUserClasses);
        SetDllDirectoryA("C:\\Program Files (x86)\\PIXELA\\ImageMixer");
        const char* axs[] = {"ImxPsSpl.ax", "MPGVIDEO.AX", "px_ac3dec.ax", "NInFilter.ax", "PixeDump.ax", "BMPCapture.ax", "mpg2sppx.ax", "mpegEncFilter.ax", "PSMulPlx.ax"};
        for (int i=0; i<9; i++) {
            HMODULE h = LoadLibraryA(axs[i]);
            fn_DllReg f = h ? (fn_DllReg)GetProcAddress(h, "DllRegisterServer") : NULL;
            HRESULT hr = f ? f() : E_FAIL;
            printf("  %s: h=%p DllRegisterServer=0x%08lx\n", axs[i], h, hr);
        }
        RegOverridePredefKey(HKEY_CLASSES_ROOT, NULL);
        RegCloseKey(hUserClasses);
    }

    CoInitialize(NULL);
    IGraphBuilder* gb = NULL;
    CoCreateInstance(&CLSID_FilterGraph, NULL, CLSCTX_INPROC_SERVER, &IID_IGraphBuilder, (void**)&gb);
    HRESULT hr = gb->lpVtbl->RenderFile(gb, L"C:\\Program Files (x86)\\PIXELA\\ImageMixer\\VideoSample\\Sample1.mpg", NULL);
    printf("After HKCU reg -> Sample1 RenderFile hr=0x%08lx\n", hr);
    IEnumFilters* ef = NULL;
    gb->lpVtbl->EnumFilters(gb, &ef);
    IBaseFilter* f = NULL;
    while (ef->lpVtbl->Next(ef, 1, &f, NULL) == S_OK) {
        FILTER_INFO fi;
        f->lpVtbl->QueryFilterInfo(f, &fi);
        wprintf(L"  Filter: %s\n", fi.achName);
        if (fi.pGraph) fi.pGraph->lpVtbl->Release(fi.pGraph);
        f->lpVtbl->Release(f);
    }
    ef->lpVtbl->Release(ef);
    gb->lpVtbl->Release(gb);
    CoUninitialize();
    return 0;
}
