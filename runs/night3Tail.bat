@echo off
REM Night run 3, tail: K13,13 type 4.6.16 from job 1300 to the end (26602 jobs). Jobs 0-1299 are
REM done (1 class, |Aut| 39, at job 445). Start it yourself: double-click, or "night3Tail.bat" in
REM this folder. Stop: Ctrl+C (the running shard is redone next time). Restartable: a shard whose
REM class file exists is skipped. Never rebuild the exe or edit this file while it runs. The program
REM sets BELOW NORMAL priority itself; THR <= 8.
REM Shards: 100 jobs up to job 4000, then 1000 jobs. Estimate ~16-20 h at 6 threads.
REM Results: K13_13_U1F_max_4.6.16_k13_<first>-<last>.txt, one line per shard in night3.log.
cd /d "%~dp0"
set EXE=..\src\knu1f_bip.exe
set THR=6
set U1F_QUIET=1
set U1F_TEAM=1
set U1F_CANONFILTER=1
set U1F_CANONPAIRS=1
set U1F_LAZYROWS=1
set T=4.6.16
set TOTAL=26602
echo %date% %time% night3Tail start >> night3.log

set F=1300
:shloop
if %F% GEQ %TOTAL% goto end
set /a L=F+1000
if %F% LSS 4000 set /a L=F+100
call :one 13 %T% %F% %L%
set F=%L%
goto shloop

:one
if exist K%1_%1_U1F_max_%2_k%1_%3-*.txt (echo skip K%1,%1 %2 jobs %3- & goto :eof)
echo %date% %time% start K%1,%1 %2 jobs %3-%4 >> night3.log
%EXE% %1 %2 max %THR% %1 %3 %4 > K%1_%1_%2_%3.out 2>&1
findstr /b "RESULT" K%1_%1_%2_%3.out >> night3.log
goto :eof

:end
echo %date% %time% night3Tail end >> night3.log
