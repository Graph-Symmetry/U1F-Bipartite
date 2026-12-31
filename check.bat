@echo off
REM Quick check of the whole method. Build first: build.bat. Time at 6 threads: about 3 minutes.
REM   1. analysis\verify.bat: the 24 classes are correct and not isomorphic (needs Python 3);
REM   2. the search for the perfect type, K(3,3) to K(9,9): 1, 1, 2, 37 classes, as in the literature;
REM   3. the search for all non-perfect types up to K(11,11), with and without a result.
REM Stop: Ctrl+C. Start again to continue: finished searches are not repeated (see runs\README.md).
setlocal
set ROOT=%~dp0
set KEEP=%NOPAUSE%
set NOPAUSE=1
set LOG=%ROOT%check.out
set BAD=0
if not exist "%ROOT%src\knu1f_bip.exe" (echo src\knu1f_bip.exe is missing: run build.bat first & goto end)
type nul > "%LOG%"
echo --- 1. The 24 classes, independent program
call :one analysis\verify.bat
%SystemRoot%\System32\findstr.exe /c:"24 classes verified, 0 file(s) with errors" "%LOG%" >nul || set BAD=1
echo --- 2. Perfect type, known results
for %%T in (6 10 14 18) do call :one runs\Perfect\C%%T.bat
echo --- 3. All non-perfect types up to K(11,11)
for %%T in (K4-4\C4-4 K6-6\C4-8 K7-7\C4-4-6 K8-8\C4-12 K8-8\C4-4-4-4 K9-9\C4-4-10 K9-9\C6-6-6 K11-11\C6-6-10) do call :one runs\%%T.bat
call :one runs\No-Results\K6-6_to_K11-11.bat
set C=0
for /f %%C in ('%SystemRoot%\System32\findstr.exe /e /c:"same as the stored result" /c:"0 classes, as expected" "%LOG%" ^| %SystemRoot%\System32\find.exe /c ":"') do set C=%%C
if not %C%==27 set BAD=1
echo ---
echo %C% of 27 searches agree
if %BAD%==0 (echo CHECK PASSED) else (echo CHECK FAILED or not complete, see the lines above)
:end
if not defined KEEP pause
exit /b %BAD%

:one
call "%ROOT%%1" > "%ROOT%check_part.out" 2>&1
type "%ROOT%check_part.out"
type "%ROOT%check_part.out" >> "%LOG%"
exit /b 0
