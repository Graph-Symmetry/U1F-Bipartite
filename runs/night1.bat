@echo off
REM Night run (knu1f_bip, U1F of K_{n,n}, all classes incl. |Aut| = 1). Start it yourself:
REM double-click, or "night1.bat" in this folder. Stop: Ctrl+C (the running shard is redone
REM next time). Restartable: a shard whose class file exists is skipped. Never rebuild the
REM exe while this runs. The program sets BELOW NORMAL priority itself; THR <= 8.
REM   1. K12,12: every even type except 4.20, full search (max pass K = 12), shards of 1000 jobs.
REM   2. K13,13: 10-minute Knuth estimates of all 11 even types (40 sampled jobs each).
REM   3. K12,12 8.16 and 6.18 (the long ones, ~1.5 h and ~5 h).
REM Results: K12_12_U1F_max_<type>_k12_<first>-<last>.txt, one line per shard in night1.log.
REM "night1.bat quick" runs only step 1's small types (seconds), as a test.
cd /d "%~dp0"
set EXE=..\src\knu1f_bip.exe
set THR=6
set U1F_QUIET=1
set U1F_TEAM=1
set U1F_CANONFILTER=1
set U1F_CANONPAIRS=1
echo %date% %time% night1 start >> night1.log

for %%T in (4.4.4.4.4.4 6.6.6.6 4.6.6.8 4.4.8.8 4.4.6.10 4.4.4.12 12.12) do call :one 12 %%T 0 1000000
if "%1"=="quick" goto end
call :one 12 10.14 0 1000000

for %%T in (4.4.4.4.10 4.4.4.6.8 4.4.6.6.6 6.6.14 6.8.12 6.10.10 8.8.10 4.4.18 4.8.14 4.10.12 4.6.16) do call :est %%T

for %%F in (0 1000 2000 3000 4000 5000 6000) do call :range 12 8.16 %%F
for %%F in (0 1000 2000 3000 4000 5000 6000 7000 8000 9000 10000 11000) do call :range 12 6.18 %%F
goto end

:range
set /a LAST=%3+1000
call :one %1 %2 %3 %LAST%
goto :eof

:one
if exist K%1_%1_U1F_max_%2_k%1_%3-*.txt (echo skip K%1,%1 %2 jobs %3- & goto :eof)
echo %date% %time% start K%1,%1 %2 jobs %3-%4 >> night1.log
%EXE% %1 %2 max %THR% %1 %3 %4 > K%1_%1_%2_%3.out 2>&1
findstr /b "RESULT" K%1_%1_%2_%3.out >> night1.log
goto :eof

:est
if exist K13_est_%1.out findstr /b "RESULT" K13_est_%1.out >nul && (echo skip estimate %1 & goto :eof)
echo %date% %time% start estimate K13,13 %1 >> night1.log
setlocal
set U1F_ESTIMATE=500
set U1F_ESTVERBOSE=1
set U1F_SAMPLE=40 2
set U1F_MAXSEC=600
%EXE% 13 %1 max %THR% 13 0 100000000 > K13_est_%1.out 2>&1
endlocal
findstr /b "RESULT" K13_est_%1.out >> night1.log
goto :eof

:end
echo %date% %time% night1 end >> night1.log
