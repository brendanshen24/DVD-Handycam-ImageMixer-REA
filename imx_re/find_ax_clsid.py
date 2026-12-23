import winreg
def find_ax(root, sub):
    try: k = winreg.OpenKey(root, sub)
    except OSError: return
    i = 0
    while True:
        try: clsid = winreg.EnumKey(k, i); i += 1
        except OSError: break
        try:
            sk = winreg.OpenKey(k, clsid + "\\InprocServer32")
            v, _ = winreg.QueryValueEx(sk, "")
            if "ImxPsSpl" in v or "PIXELA" in v:
                print(f"  [{sub}\\{clsid}] -> {v}")
            winreg.CloseKey(sk)
        except OSError: pass
    winreg.CloseKey(k)

find_ax(winreg.HKEY_CURRENT_USER, r"Software\Classes\CLSID")
find_ax(winreg.HKEY_CURRENT_USER, r"Software\Classes\WOW6432Node\CLSID")
