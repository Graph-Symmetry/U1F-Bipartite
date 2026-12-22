@echo off
REM K(12,12): every type with no uniform 1-factorisation (0 classes).
REM Time at 6 threads: about 6.5 hours (6.18: 5.1 h, 8.16: 0.9 h, 10.14: 0.5 h, the others about 2 minutes).
REM Only types with n - c even (c = number of cycles) are listed; the others are impossible.
REM Stop: Ctrl+C. Start again to continue: finished parts are not repeated.
cd /d "%~dp0"
setlocal
for %%T in (4.4.4.4.4.4 4.4.4.12 4.4.6.10 4.4.8.8 4.6.6.8 6.6.6.6 12.12) do call ..\run_type.bat 12 %%T
call ..\run_type.bat 12 8.16 6801
call ..\run_type.bat 12 6.18 11853
call ..\run_type.bat 12 10.14 5477
if not defined NOPAUSE pause
