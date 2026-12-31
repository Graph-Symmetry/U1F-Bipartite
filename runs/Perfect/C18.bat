@echo off
REM K(9,9), type 18 = perfect 1-factorisations: full search. The number of classes, 37, is known from
REM the literature (Wanless 1999). The result is in C18.txt. Time at 6 threads: about 20 seconds.
cd /d "%~dp0"
setlocal
call ..\run_type.bat 9 18
if not defined NOPAUSE pause
