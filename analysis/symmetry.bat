@echo off
REM Task 1: symmetry of the 24 classes (Section 4.1 of the paper). About 40 seconds.
REM For every class in ..\classes it computes the full automorphism group, checks |Aut| against the file,
REM and shows how the group moves the factors: does one automorphism rotate all n factors, n-1, or n-2 of
REM them (the class then comes from a starter), or not? The last lines count the classes of each kind.
cd /d "%~dp0"
where python >nul 2>&1 || (echo Python 3 is needed ^(no extra packages^) & goto end)
python symmetry.py
:end
if not defined NOPAUSE pause
