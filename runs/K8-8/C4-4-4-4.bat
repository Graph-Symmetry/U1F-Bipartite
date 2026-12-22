@echo off
REM K(8,8), type 4.4.4.4: full search; the result is in C4-4-4-4.txt. Time at 6 threads: seconds.
REM Stop: Ctrl+C. Start again to continue.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 8 4.4.4.4
if not defined NOPAUSE pause
