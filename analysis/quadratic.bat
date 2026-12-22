@echo off
REM Task 2: bordered quadratic Latin squares (Section 4.1 of the paper). A few seconds.
REM It builds all of these squares of order q+1 for q = 3, 5, 7, 11, keeps those that give a uniform
REM non-perfect 1-factorisation, and prints which class in ..\classes each one is isomorphic to.
cd /d "%~dp0"
where python >nul 2>&1 || (echo Python 3 is needed ^(no extra packages^) & goto end)
python quadratic.py
:end
if not defined NOPAUSE pause
