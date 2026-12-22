@echo off
REM K(9,9), type 4.4.10: full search; the result is in C4-4-10.txt. Time at 6 threads: seconds.
REM Stop: Ctrl+C. Start again to continue.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 9 4.4.10
if not defined NOPAUSE pause
