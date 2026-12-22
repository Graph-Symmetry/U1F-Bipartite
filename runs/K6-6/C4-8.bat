@echo off
REM K(6,6), type 4.8: full search; the result is in C4-8.txt. Time at 6 threads: seconds.
REM Stop: Ctrl+C. Start again to continue.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 6 4.8
if not defined NOPAUSE pause
