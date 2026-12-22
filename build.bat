@echo off
REM Build src\knu1f_bip.exe (full U1F search on K_{n,n}; fork of P1F-Census knu1f). Needs Visual Studio (MSVC).
REM Never rebuild while a run uses the exe.
cd /d "%~dp0src"
call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
cl /nologo /O2 /arch:AVX2 /EHsc /std:c++17 /Fe:knu1f_bip.exe knu1f_bip.cpp
