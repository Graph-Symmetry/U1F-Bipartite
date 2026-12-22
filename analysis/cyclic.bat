@echo off
REM Task 3: cyclic constructions (Section 4.1 of the paper). About 30 seconds.
REM Step 1: cyclic.exe makes every diagonally cyclic and bordered diagonally cyclic Latin square of order
REM         4 to 13 and writes the uniform non-perfect 1-factorisations they give (849) to cyclic_out.txt.
REM         If cyclic.exe is missing, it is built first (Visual Studio needed).
REM Step 2: cyclic_match.py finds the class in ..\classes that each of the 849 is isomorphic to.
cd /d "%~dp0"
where python >nul 2>&1 || (echo Python 3 is needed ^(no extra packages^) & goto end)
if not exist cyclic.exe call .\build_cyclic.bat
if not exist cyclic.exe (echo cyclic.exe could not be built & goto end)
.\cyclic.exe cyclic_out.txt
python cyclic_match.py cyclic_out.txt
:end
if not defined NOPAUSE pause
