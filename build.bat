@echo off
REM Build src\knu1f_bip.exe (full U1F search on K_{n,n}; fork of P1F-Census knu1f). Needs Visual Studio (MSVC).
REM Never rebuild while a run uses the exe.
cd /d "%~dp0src"
where cl >nul 2>&1 && goto build
set VSW="%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
set VSDIR=
if exist %VSW% for /f "usebackq delims=" %%I in (`%VSW% -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set VSDIR=%%I
if not defined VSDIR (echo Visual Studio with the C++ tools was not found & exit /b 1)
call "%VSDIR%\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
:build
cl /nologo /O2 /arch:AVX2 /EHsc /std:c++17 /Fe:knu1f_bip.exe knu1f_bip.cpp
