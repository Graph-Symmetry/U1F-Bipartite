@echo off
REM Night run 3 (knu1f_bip, U1F of K13,13 type 4.6.16, all classes incl. |Aut| = 1). Start it
REM yourself: double-click, or "night3.bat" in this folder. Stop: Ctrl+C (the running shard is
REM redone next time). Restartable: a shard whose class file exists is skipped. Never rebuild the
REM exe or edit this file while it runs. The program sets BELOW NORMAL priority itself; THR <= 8.
REM 26602 jobs, full search (max pass K = 13). The early jobs are by far the heaviest, so the
REM shards are 10 jobs up to job 100, 100 jobs up to job 4000, then 1000 jobs.
REM Knuth estimate ~54 h at 6 threads, probably low (4.8.14 took 5x its estimate): several nights.
REM Results: K13_13_U1F_max_4.6.16_k13_<first>-<last>.txt, one line per shard in night3.log.
cd /d "%~dp0"
set EXE=..\src\knu1f_bip.exe
set THR=6
set U1F_QUIET=1
set U1F_TEAM=1
set U1F_CANONFILTER=1
set U1F_CANONPAIRS=1
REM Lazy local rows: job 40 199 s instead of ~300 s; identical K10/K11 class files (lazyval.sh).
set U1F_LAZYROWS=1
set T=4.6.16
set TOTAL=26602
echo %date% %time% night3 start >> night3.log

set F=0
:shloop
if %F% GEQ %TOTAL% goto end
set /a L=F+1000
if %F% LSS 4000 set /a L=F+100
if %F% LSS 100 set /a L=F+10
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
echo %date% %time% night3 end >> night3.log
