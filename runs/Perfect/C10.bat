@echo off
REM K(5,5), type 10 = perfect 1-factorisations: full search. The number of classes, 1, is known from
REM the literature (Wanless 1999). The result is in C10.txt. Time at 6 threads: seconds.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 5 10
if not defined NOPAUSE pause
