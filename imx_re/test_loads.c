#include <windows.h>
#include <stdio.h>
#include <dshow.h>
#pragma comment(lib, "ole32.lib")
#pragma comment(lib, "strmiids.lib")

int main() {
    SetDllDirectoryA("C:\\Program Files (x86)\\PIXELA\\ImageMixer");
    const char* dlls[] = {"VroToMpeg.dll", "DVDDataC.dll", "mpeg1VariousEncoder_Decoder.dll", "PxDVDMRd.dll", "DVDRCTRL.dll", "PxNT2KCL.dll", "sonypvi2.dll", "DVDControl00.pii", "CdControl00.pii"};
    for (int i=0; i<9; i++) {
        HMODULE h = LoadLibraryA(dlls[i]);
        printf("LoadLibrary(%s) -> %p (err=%lu)\n", dlls[i], h, h ? 0 : GetLastError());
    }
    CoInitialize(NULL);
    IGraphBuilder* gb = NULL;
    HRESULT hr = CoCreateInstance(&CLSID_FilterGraph, NULL, CLSCTX_INPROC_SERVER, &IID_IGraphBuilder, (void**)&gb);
    printf("FilterGraph CoCreateInstance hr=0x%08lx\n", hr);
    if (SUCCEEDED(hr) && gb) {
        HRESULT hr2 = gb->lpVtbl->RenderFile(gb, L"C:\\Program Files (x86)\\PIXELA\\ImageMixer\\VideoSample\\Sample1.mpg", NULL);
        printf("RenderFile(Sample1.mpg) hr=0x%08lx\n", hr2);
        gb->lpVtbl->Release(gb);
    }
    CoUninitialize();
    return 0;
}
