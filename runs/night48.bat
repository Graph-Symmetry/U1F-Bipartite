@echo off
REM night48.bat = night4.bat with 8 threads (same shard files and log: either one continues the run;
REM never run both at once). Needs ~6 GB free RAM (6 threads used 4.8 GB, 8 threads not measured).
REM Night run 4: K12,12 type 4.20, all 27630 jobs. Start it yourself: double-click, or "night4.bat"
REM in this folder. Stop: Ctrl+C (the running shard is redone next time). Restartable: a shard whose
REM class file exists and starts with "=== type" is skipped. Never rebuild the exe or edit this file while it runs. The program
REM sets BELOW NORMAL priority itself; THR <= 8.
REM U1F_LOCAL=U1F_MID=32768: ~1.9x faster search on 4.20 job 0 (tune420.txt), same classes on K10/K11.
REM Early jobs ~15 min each (matrix ~4.3 GB RAM, ~150 s build); first 300 jobs ~80 h at 6 threads.
REM Shards: 5 jobs up to job 300, 50 jobs up to 3000, then 1000 jobs.
REM Results: K12_12_U1F_max_4.20_k12_<first>-<last>.txt, one line per shard in night4.log.
cd /d "%~dp0"
set EXE=..\src\knu1f_bip.exe
set THR=8
set U1F_QUIET=1
set U1F_TEAM=1
set U1F_CANONFILTER=1
set U1F_CANONPAIRS=1
set U1F_LAZYROWS=1
set U1F_LOCAL=32768
set U1F_MID=32768
set U1F_LOG=night4.log
set T=4.20
set TOTAL=27630
echo %date% %time% night4 start >> night4.log

set F=0
:shloop
if %F% GEQ %TOTAL% goto end
set /a L=F+1000
if %F% LSS 3000 set /a L=F+50
if %F% LSS 300 set /a L=F+5
if %L% GTR %TOTAL% set L=%TOTAL%
call :one 12 %T% %F% %L%
set F=%L%
goto shloop

:one
findstr /b /c:"=== type" K%1_%1_U1F_max_%2_k%1_%3-*.txt >nul 2>&1 && (echo skip K%1,%1 %2 jobs %3- & goto :eof)
echo %date% %time% start K%1,%1 %2 jobs %3-%4 >> night4.log
%EXE% %1 %2 max %THR% %1 %3 %4 > K%1_%1_%2_%3.out 2>&1
goto :eof

:end
echo %date% %time% night4 end >> night4.log
