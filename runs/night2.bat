@echo off
REM Night run 2 (knu1f_bip, U1F of K13,13, all classes incl. |Aut| = 1). Start it yourself:
REM double-click, or "night2.bat" in this folder. Stop: Ctrl+C (the running shard is redone
REM next time). Restartable: a shard whose class file exists is skipped. Never rebuild the
REM exe while this runs. The program sets BELOW NORMAL priority itself; THR <= 8.
REM K13,13 every even type except 4.6.16, full search (max pass K = 13), shards of 1000 jobs.
REM Estimated (night1 Knuth estimates, 6 threads): small types minutes, 6.8.12 ~1.2 h,
REM 4.4.18 ~0.9 h, 4.8.14 ~3 h, 4.10.12 ~6.7 h; total ~12 h, may need two nights.
REM Results: K13_13_U1F_max_<type>_k13_<first>-<last>.txt, one line per shard in night2.log.
REM "night2.bat quick" runs only the small types (about a minute), as a test.
cd /d "%~dp0"
set EXE=..\src\knu1f_bip.exe
set THR=6
set U1F_QUIET=1
set U1F_TEAM=1
set U1F_CANONFILTER=1
set U1F_CANONPAIRS=1
echo %date% %time% night2 start >> night2.log

for %%T in (4.4.4.4.10 4.4.4.6.8 4.4.6.6.6 8.8.10 6.10.10) do call :one 13 %%T 0 1000000
if "%1"=="quick" goto end
call :shards 6.6.14 1821
call :shards 6.8.12 7934
call :shards 4.4.18 8716
call :shards 4.8.14 16576
call :shards 4.10.12 13460
goto end

REM Shards: jobs 0-2000 (the heavy ones) in steps of 100, the rest in steps of 1000.
REM A 1000-job shard finished earlier (file <F>-<F+1000> or <F>-<total>) is skipped whole.
:shards
set F=0
:shloop
if %F% GEQ %2 goto :eof
set /a L=F+1000
set /a M=F %% 1000
if %M% NEQ 0 goto shrun
if exist K13_13_U1F_max_%1_k13_%F%-%L%.txt goto shskip
if exist K13_13_U1F_max_%1_k13_%F%-%2.txt goto shskip
:shrun
if %F% LSS 2000 set /a L=F+100
call :one 13 %1 %F% %L%
set F=%L%
goto shloop
:shskip
set F=%L%
goto shloop

:one
if exist K%1_%1_U1F_max_%2_k%1_%3-*.txt (echo skip K%1,%1 %2 jobs %3- & goto :eof)
echo %date% %time% start K%1,%1 %2 jobs %3-%4 >> night2.log
%EXE% %1 %2 max %THR% %1 %3 %4 > K%1_%1_%2_%3.out 2>&1
findstr /b "RESULT" K%1_%1_%2_%3.out >> night2.log
goto :eof

:end
echo %date% %time% night2 end >> night2.log
