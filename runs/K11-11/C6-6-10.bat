@echo off
REM K(11,11), type 6.6.10: full search; the result is in C6-6-10.txt. Time at 6 threads: seconds.
REM Stop: Ctrl+C. Start again to continue.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 11 6.6.10
if not defined NOPAUSE pause
