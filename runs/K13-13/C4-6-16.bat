@echo off
REM K(13,13), type 4.6.16: full search; the result is in C4-6-16.txt. Time at 6 threads: about 76 hours.
REM Stop: Ctrl+C. Start again to continue.
cd /d "%~dp0"
setlocal
set U1F_LAZYROWS=1
call ..\run_type.bat 13 4.6.16 26602 10 100 100 4000
if not defined NOPAUSE pause
