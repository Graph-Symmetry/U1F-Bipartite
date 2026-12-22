@echo off
REM run_type.bat n type [total [a la b lb]] : all uniform 1-factorisations of K(n,n) of one type.
REM Called by the .bat files in the subfolders; do not start it by hand.
REM   total   number of root jobs of the type; 0 or missing = everything in one piece
REM   a la    shards of a jobs up to job la;  b lb = then shards of b jobs up to job lb;  then 1000 jobs
REM Shard files go to the subfolder work_K<n>_<type>. A finished shard is never repeated, so a stopped
REM run (Ctrl+C) continues when it is started again. At the end the classes of all shards are merged
REM and compared with the stored result C<type>.txt; with no stored result, 0 classes are expected.
REM Threads: 6, or set THR=... before (at most 8). Never rebuild the exe while a run uses it.
setlocal
set N=%1
set T=%2
set TOTAL=%3
if not defined TOTAL set TOTAL=0
set A=%4
set LA=%5
set B=%6
set LB=%7
if not defined LA set LA=0
if not defined LB set LB=0
set EXE=%~dp0..\src\knu1f_bip.exe
if not exist "%EXE%" (echo src\knu1f_bip.exe is missing: run build.bat first & exit /b 2)
if not defined THR set THR=6
set U1F_QUIET=1
set U1F_TEAM=1
set U1F_CANONFILTER=1
set U1F_CANONPAIRS=1
set STORED=%CD%\C%T:.=-%.txt
set W=%CD%\work_K%N%_%T%
if not exist "%W%" mkdir "%W%"
pushd "%W%"
set P=K%N%_%N%_U1F_max_%T%_k%N%_
if %TOTAL% NEQ 0 goto shards
call :one 0 1000000 || goto failed
goto merge

:shards
set F=0
:shloop
if %F% GEQ %TOTAL% goto merge
set /a L=F+1000
if %F% LSS %LB% set /a L=F+B
if %F% LSS %LA% set /a L=F+A
if %L% GTR %TOTAL% set L=%TOTAL%
call :one %F% %L% || goto failed
set F=%L%
goto shloop

:merge
set LIST=
for /f "delims=" %%F in ('%SystemRoot%\System32\findstr.exe /m /b "#" %P%*.txt 2^>nul') do call set LIST=%%LIST%% %%F
if defined LIST goto some
if exist "%STORED%" (echo K%N%,%N% type %T%: 0 classes - DIFFERENT from the stored result & popd & exit /b 1)
echo K%N%,%N% type %T%: 0 classes, as expected
popd
exit /b 0

:some
"%EXE%" merge result.txt %LIST% > merge.out 2>&1 || goto failed
if not exist "%STORED%" (echo K%N%,%N% type %T%: classes found, none expected - see %W%\result.txt & popd & exit /b 1)
%SystemRoot%\System32\fc.exe "%STORED%" result.txt >nul || (echo K%N%,%N% type %T%: DIFFERENT from the stored result - see %W%\result.txt & popd & exit /b 1)
for /f %%C in ('%SystemRoot%\System32\findstr.exe /b "#" result.txt ^| %SystemRoot%\System32\find.exe /c "#"') do echo K%N%,%N% type %T%: %%C class(es), same as the stored result
popd
exit /b 0

:failed
echo K%N%,%N% type %T%: stopped or failed, NOT complete. Start again to continue.
popd
exit /b 3

:one
%SystemRoot%\System32\findstr.exe /b /c:"=== type" %P%%1-*.txt >nul 2>&1 && exit /b 0
echo %date% %time% start jobs %1-%2 >> run.log
"%EXE%" %N% %T% max %THR% %N% %1 %2 > jobs_%1.out 2>&1
%SystemRoot%\System32\findstr.exe /b "RESULT" jobs_%1.out >> run.log
%SystemRoot%\System32\findstr.exe /b /c:"=== type" %P%%1-*.txt >nul 2>&1 && exit /b 0
exit /b 1
