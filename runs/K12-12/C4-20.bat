@echo off
REM K(12,12), type 4.20: full search; the result is in C4-20.txt. Time at 6 threads: about 197 hours.
REM Needs about 5 GB of free memory.
REM Stop: Ctrl+C. Start again to continue.
cd /d "%~dp0"
setlocal
set U1F_LAZYROWS=1
set U1F_LOCAL=32768
set U1F_MID=32768
call ..\run_type.bat 12 4.20 27630 5 300 50 3000
if not defined NOPAUSE pause
