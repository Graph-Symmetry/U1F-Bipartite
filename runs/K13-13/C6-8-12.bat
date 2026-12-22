@echo off
REM K(13,13), type 6.8.12: full search; the result is in C6-8-12.txt. Time at 6 threads: about 1.2 hours.
REM Stop: Ctrl+C. Start again to continue.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 13 6.8.12 7934
if not defined NOPAUSE pause
