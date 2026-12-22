@echo off
REM K(13,13), type 4.4.6.6.6: full search; the result is in C4-4-6-6-6.txt. Time at 6 threads: seconds.
REM Stop: Ctrl+C. Start again to continue.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 13 4.4.6.6.6
if not defined NOPAUSE pause
