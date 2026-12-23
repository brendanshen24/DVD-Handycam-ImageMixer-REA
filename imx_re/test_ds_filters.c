#include <windows.h>
#include <stdio.h>
#include <dshow.h>
#pragma comment(lib, "ole32.lib")
#pragma comment(lib, "strmiids.lib")

int main() {
    CoInitialize(NULL);
    IGraphBuilder* gb = NULL;
    CoCreateInstance(&CLSID_FilterGraph, NULL, CLSCTX_INPROC_SERVER, &IID_IGraphBuilder, (void**)&gb);
    HRESULT hr = gb->lpVtbl->RenderFile(gb, L"C:\\Program Files (x86)\\PIXELA\\ImageMixer\\VideoSample\\Sample1.mpg", NULL);
    printf("Sample1 RenderFile hr=0x%08lx\n", hr);
    IEnumFilters* ef = NULL;
    gb->lpVtbl->EnumFilters(gb, &ef);
    IBaseFilter* f = NULL;
    while (ef->lpVtbl->Next(ef, 1, &f, NULL) == S_OK) {
        FILTER_INFO fi;
        f->lpVtbl->QueryFilterInfo(f, &fi);
        CLSID cid;
        f->lpVtbl->GetClassID(f, &cid);
        wprintf(L"  Filter: %s  CLSID={%08X-%04X-%04X-%02X%02X-%02X%02X%02X%02X%02X%02X}\n", fi.achName,
            cid.Data1, cid.Data2, cid.Data3, cid.Data4[0], cid.Data4[1], cid.Data4[2], cid.Data4[3], cid.Data4[4], cid.Data4[5], cid.Data4[6], cid.Data4[7]);
        if (fi.pGraph) fi.pGraph->lpVtbl->Release(fi.pGraph);
        f->lpVtbl->Release(f);
    }
    ef->lpVtbl->Release(ef);
    gb->lpVtbl->Release(gb);
    CoUninitialize();
    return 0;
}
