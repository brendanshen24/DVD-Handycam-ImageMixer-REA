@echo off
setlocal
set VCVARS=C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars32.bat
if not exist "%VCVARS%" (
    set VCVARS=C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars32.bat
)
call "%VCVARS%" || exit /b 1

set ROOT=%~dp0
if not exist "%ROOT%app" mkdir "%ROOT%app"
if not exist "%ROOT%build" mkdir "%ROOT%build"

cl /nologo /W3 /O2 /MT /LD "%ROOT%src\ImxCompat.c" ^
   /Fe:"%ROOT%app\ImxCompat.dll" /Fo:"%ROOT%build\ImxCompat.obj" ^
   /link user32.lib advapi32.lib kernel32.lib /IMPLIB:"%ROOT%build\ImxCompat.lib" || exit /b 1

cl /nologo /W3 /O2 /MT /LD "%ROOT%src\wnaspi32.c" "%ROOT%src\wnaspi32.def" ^
   /Fe:"%ROOT%app\wnaspi32.dll" /Fo:"%ROOT%build\wnaspi32.obj" ^
   /link kernel32.lib user32.lib /IMPLIB:"%ROOT%build\wnaspi32.lib" || exit /b 1

cl /nologo /W3 /O2 /MT "%ROOT%src\ImxLauncher.c" ^
   /Fe:"%ROOT%ImageMixerWin11.exe" /Fo:"%ROOT%build\ImxLauncher.obj" ^
   /link user32.lib advapi32.lib shell32.lib ole32.lib kernel32.lib /SUBSYSTEM:WINDOWS || exit /b 1

cl /nologo /W3 /MT "%ROOT%tests\test_compat.c" ^
   /Fe:"%ROOT%build\test_compat.exe" /Fo:"%ROOT%build\test_compat.obj" ^
   /link user32.lib advapi32.lib ole32.lib oleaut32.lib strmiids.lib kernel32.lib || exit /b 1

echo BUILD_OK
