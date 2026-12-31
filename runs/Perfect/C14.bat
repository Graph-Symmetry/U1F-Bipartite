@echo off
REM K(7,7), type 14 = perfect 1-factorisations: full search. The number of classes, 2, is known from
REM the literature (Wanless 1999). The result is in C14.txt. Time at 6 threads: seconds.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 7 14
if not defined NOPAUSE pause
