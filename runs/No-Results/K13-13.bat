@echo off
REM K(13,13): every type with no uniform 1-factorisation (0 classes).
REM Time at 6 threads: about 26 hours (4.8.14: 15.5 h, 4.10.12: 7.6 h, 4.4.18: 3 h, the others about 6 minutes).
REM Only types with n - c even (c = number of cycles) are listed; the others are impossible.
REM Stop: Ctrl+C. Start again to continue: finished parts are not repeated.
cd /d "%~dp0"
setlocal
for %%T in (4.4.4.4.10 4.4.4.6.8 6.10.10 8.8.10) do call ..\run_type.bat 13 %%T
call ..\run_type.bat 13 6.6.14 1821 100 2000
call ..\run_type.bat 13 4.4.18 8716 100 2000
call ..\run_type.bat 13 4.8.14 16576 100 2000
call ..\run_type.bat 13 4.10.12 13460 100 2000
if not defined NOPAUSE pause
