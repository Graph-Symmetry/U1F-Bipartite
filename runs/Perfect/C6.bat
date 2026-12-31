@echo off
REM K(3,3), type 6 = perfect 1-factorisations: full search. The number of classes, 1, is known from
REM the literature (Wanless 1999). The result is in C6.txt. Time at 6 threads: seconds.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 3 6
if not defined NOPAUSE pause
