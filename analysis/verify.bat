@echo off
REM Independent check of all class files in ..\classes: 1-factors, disjoint edges, cycle types, |Aut|, no two
REM classes isomorphic. About 5 seconds. Shares no code with the search program or the other checks.
cd /d "%~dp0"
where python >nul 2>&1 || (echo Python 3 is needed ^(no extra packages^) & goto end)
python verify_classes.py
:end
if not defined NOPAUSE pause
