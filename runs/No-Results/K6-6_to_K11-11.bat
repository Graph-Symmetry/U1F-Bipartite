@echo off
REM K(n,n), n <= 11: every type with no uniform 1-factorisation (0 classes).
REM Time at 6 threads: about 2 minutes.
REM Only types with n - c even (c = number of cycles) are listed; the others are impossible.
REM Stop: Ctrl+C. Start again to continue: finished parts are not repeated.
cd /d "%~dp0"
setlocal
for %%T in (6.6) do call ..\run_type.bat 6 %%T
for %%T in (6.10 8.8) do call ..\run_type.bat 8 %%T
for %%T in (4.6.8) do call ..\run_type.bat 9 %%T
for %%T in (4.4.4.8 4.4.6.6 4.16 6.14 8.12 10.10) do call ..\run_type.bat 10 %%T
for %%T in (4.4.4.4.6 4.4.14 4.6.12 4.8.10 6.8.8) do call ..\run_type.bat 11 %%T
if not defined NOPAUSE pause
