# Uniform 1-factorisations of complete bipartite graphs

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25501840.svg)](https://doi.org/10.5281/zenodo.25501840)

Data and code for the preprint *A method for classifying uniform 1-factorisations of complete bipartite graphs,
and its application to K(11,11), K(12,12) and K(13,13)* (L. M. Tertitski).

A 1-factorisation of K(n,n) is **uniform** when every pair of its factors has the same cycle type. A type is
written by its cycle lengths: 6.6.10 means that the union of any two factors is two 6-cycles and one 10-cycle. This
repository holds the complete list of non-perfect uniform 1-factorisations of K(n,n) for 2 <= n <= 13,
up to isomorphism: 24 classes, every one with a non-trivial automorphism group.

| graph | type | classes | \|Aut\| |
|---|---|---|---|
| K(4,4) | 4.4 | 1 | 192 |
| K(6,6) | 4.8 | 1 | 120 |
| K(7,7) | 4.4.6 | 1 | 336 |
| K(8,8) | 4.12 | 2 | 24, 24 |
| K(8,8) | 4.4.4.4 | 1 | 21504 |
| K(9,9) | 4.4.10 | 1 | 144 |
| K(9,9) | 6.6.6 | 2 | 7776, 972 |
| K(10,10) | — | 0 | |
| K(11,11) | 6.6.10 | 1 | 110 |
| K(12,12) | 4.20 | 11 | 4, 6, 6, 10, 10, 12, 12, 12, 60, 110, 660 |
| K(13,13) | 4.4.6.6.6 | 1 | 156 |
| K(13,13) | 6.8.12 | 1 | 39 |
| K(13,13) | 4.6.16 | 1 | 39 |

The class files are also on Zenodo: https://doi.org/10.5281/zenodo.25501840.

## Contents

- `classes/` — one file per type, `K<n>_<n>_U1F_<type>.txt`. Each class: a header `#k |Aut| = a`, then one
  line per factor, a list of vertex pairs `u v u v ...` on the 2n vertices.
- `src/` — `knu1f_bip.cpp`, the search program (C++17, MSVC). Build with `build.bat`.
- `check.bat` — the quick check, see below.
- `runs/` — one batch file per type, with its result; see "Running the search".
- `animation/k66_u1f.html` — step-by-step animation of the method on K(6,6), type 4.8 (open in a browser;
  single file). `gen_k66_data.py` generates its data.
- `analysis/` — the checks of Section 4.1, one `.bat` file each: `symmetry.bat` (automorphisms and starters),
  `quadratic.bat` (bordered quadratic Latin squares), `cyclic.bat` (diagonally cyclic Latin squares).
  `verify.bat` checks every class file independently of the search program (about 5 seconds, needs only Python 3).
  See `analysis/README.md` for examples.

## Quick check

Build the program with `build.bat`, then start `check.bat` in the main folder. It needs Python 3 and takes about
3 minutes. It runs these tests:

| part | test | what it shows | expected result | time |
|---|---|---|---|---|
| 1 | `analysis/verify.bat` | the 24 classes are correct, have the stated \|Aut\|, and no two are isomorphic; independent program | 12 files, 24 classes, 0 errors | 5 seconds |
| 2 | `runs/Perfect/C6.bat`, `C10.bat`, `C14.bat`, `C18.bat` | the search finds the known numbers of perfect 1-factorisations of K(3,3), K(5,5), K(7,7), K(9,9) | 1, 1, 2, 37 classes | 20 seconds |
| 3 | the `.bat` files of the 8 types with classes in `runs/K4-4` ... `runs/K11-11` | the search finds the classes of the paper for n <= 11 | the same classes as in the stored files | seconds |
| 3 | `runs/No-Results/K6-6_to_K11-11.bat` | the other 15 types for n <= 11 have no uniform 1-factorisation | 0 classes for each type | 2 minutes |

The known numbers in part 2 are from I. M. Wanless, *Perfect factorisations of bipartite graphs and Latin squares
without proper subrectangles*, Electron. J. Combin. 6 (1999), #R9. Each test can also be started alone.

The lines of the 15 types without classes appear together at the end, after about 2 minutes without output.
The log is also saved in `check.out`, without the headings and the last two lines. Expected output:

```
--- 1. The 24 classes, independent program
OK     K4_4_U1F_4.4.txt              1 class(es), |Aut| 192
OK     K6_6_U1F_4.8.txt              1 class(es), |Aut| 120
OK     K7_7_U1F_4.4.6.txt            1 class(es), |Aut| 336
OK     K8_8_U1F_4.12.txt             2 class(es), |Aut| 24, 24
OK     K8_8_U1F_4.4.4.4.txt          1 class(es), |Aut| 21504
OK     K9_9_U1F_4.4.10.txt           1 class(es), |Aut| 144
OK     K9_9_U1F_6.6.6.txt            2 class(es), |Aut| 7776, 972
OK     K11_11_U1F_6.6.10.txt         1 class(es), |Aut| 110
OK     K12_12_U1F_4.20.txt          11 class(es), |Aut| 6, 60, 12, 6, 10, 4, 10, 12, 12, 110, 660
OK     K13_13_U1F_4.4.6.6.6.txt      1 class(es), |Aut| 156
OK     K13_13_U1F_4.6.16.txt         1 class(es), |Aut| 39
OK     K13_13_U1F_6.8.12.txt         1 class(es), |Aut| 39
12 files, 24 classes verified, 0 file(s) with errors
--- 2. Perfect type, known results
K3,3 type 6: 1 class(es), same as the stored result
K5,5 type 10: 1 class(es), same as the stored result
K7,7 type 14: 2 class(es), same as the stored result
K9,9 type 18: 37 class(es), same as the stored result
--- 3. All non-perfect types up to K(11,11)
K4,4 type 4.4: 1 class(es), same as the stored result
K6,6 type 4.8: 1 class(es), same as the stored result
K7,7 type 4.4.6: 1 class(es), same as the stored result
K8,8 type 4.12: 2 class(es), same as the stored result
K8,8 type 4.4.4.4: 1 class(es), same as the stored result
K9,9 type 4.4.10: 1 class(es), same as the stored result
K9,9 type 6.6.6: 2 class(es), same as the stored result
K11,11 type 6.6.10: 1 class(es), same as the stored result
K6,6 type 6.6: 0 classes, as expected
K8,8 type 6.10: 0 classes, as expected
K8,8 type 8.8: 0 classes, as expected
K9,9 type 4.6.8: 0 classes, as expected
K10,10 type 4.4.4.8: 0 classes, as expected
K10,10 type 4.4.6.6: 0 classes, as expected
K10,10 type 4.16: 0 classes, as expected
K10,10 type 6.14: 0 classes, as expected
K10,10 type 8.12: 0 classes, as expected
K10,10 type 10.10: 0 classes, as expected
K11,11 type 4.4.4.4.6: 0 classes, as expected
K11,11 type 4.4.14: 0 classes, as expected
K11,11 type 4.6.12: 0 classes, as expected
K11,11 type 4.8.10: 0 classes, as expected
K11,11 type 6.8.8: 0 classes, as expected
---
27 of 27 searches agree
CHECK PASSED
```

If something is different, the last line is `CHECK FAILED or not complete, see the lines above`. A second start does not
repeat finished searches; to repeat them, delete the `work_K...` subfolders in `runs`.

## Running the search

Build the program first with `build.bat`. Then start the `.bat` file of a type, for example `runs/K12-12/C4-20.bat`;
`C4-20.txt` next to it is its result. See `runs/README.md` for the details.
Each run searches the type completely and compares the classes it finds with the stored result. Stop with Ctrl+C; when started again, a run continues after the last finished part.

| folder | types | time (6 threads) |
|---|---|---|
| `runs/K4-4` ... `runs/K9-9` | `C4-4`, `C4-8`, `C4-4-6`, `C4-12`, `C4-4-4-4`, `C4-4-10`, `C6-6-6` | seconds |
| `runs/K11-11` | `C6-6-10` | seconds |
| `runs/K12-12` | `C4-20` | about 197 hours |
| `runs/K13-13` | `C4-4-6-6-6` | seconds |
| | `C6-8-12` | about 1.2 hours |
| | `C4-6-16` | about 76 hours |
| `runs/No-Results` | `K6-6_to_K11-11`: all types with 0 classes, n <= 11 | about 2 minutes |
| | `K12-12`: all types with 0 classes | about 6.5 hours |
| | `K13-13`: all types with 0 classes | about 26 hours |

Times are for a laptop with an Intel Core i7-12700H processor. The runs use 6 threads; set the variable `THR` for another number (at most 8). The files in `classes/` hold the same
classes; for K(8,8) 4.12, K(9,9) 6.6.6 and K(11,11) 6.6.10 they are given there in an isomorphic labelling.

To call the program directly: `knu1f_bip.exe <n> <type> max <threads> <K> <first job> <last job>`,
e.g. `knu1f_bip.exe 8 4.12 max 4 8 0 12`.

The `.bat` files are for Windows. The source also has the code paths for Linux with GCC or Clang on an x86-64 processor
with AVX2 and BMI2, but this build has not been tested yet:

```
g++ -O3 -std=c++17 -mavx2 -mbmi2 -mpopcnt -pthread src/knu1f_bip.cpp -o knu1f_bip
```

## Licence

Source code: MIT. The class files in `classes/` and the results in `runs/`: CC0 1.0. See `LICENSE`. To cite, see `CITATION.cff`.

## Help

Read `runs/README.md` for the searches and `analysis/README.md` for the checks. For a question or a problem, open an
issue: https://github.com/Graph-Symmetry/U1F-Bipartite/issues. Please give the `.bat` file you started and the text it
printed.
