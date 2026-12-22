# Uniform 1-factorisations of complete bipartite graphs

Data and code for the preprint *A method for classifying uniform 1-factorisations of complete bipartite graphs,
and its application to K(11,11), K(12,12) and K(13,13)* (L. M. Tertitski).

A 1-factorisation of K(n,n) is **uniform** when every pair of its factors has the same cycle type. This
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

## Contents

- `classes/` — one file per type, `K<n>_<n>_U1F_<type>.txt`. Each class: a header `#k |Aut| = a`, then one
  line per factor, a list of vertex pairs `u v u v ...` on the 2n vertices.
- `src/` — `knu1f_bip.cpp`, the search program (C++17, MSVC). Build with `build.bat`.
- `runs/` — one batch file per type, with its result; see "Running the search".
- `logs/` — logs of the original K(12,12) and K(13,13) runs of December 2026: `night1` = K(12,12) without 4.20
  (and time estimates for K(13,13)), `night2` = K(13,13) without 4.6.16, `night3` = K(13,13) 4.6.16,
  `night4` = K(12,12) 4.20.
- `animation/k66_u1f.html` — step-by-step animation of the method on K(6,6), type 4.8 (open in a browser;
  single file). `gen_k66_data.py` generates its data.
- `analysis/` — the checks of Section 4.1 (pure Python, plus one C++ program):
  - `python symmetry.py` — automorphism group of every class and its action on the factors (starter structure);
  - `python quadratic.py` — bordered quadratic Latin squares and the classes they give;
  - `build_cyclic.bat`, `cyclic.exe out.txt`, `python cyclic_match.py out.txt` — every diagonally cyclic and
    bordered diagonally cyclic Latin square of order <= 13: all 849 uniform non-perfect factorisations they
    give are isomorphic to classes in `classes/`.

## Running the search

Build the program first with `build.bat`. Then start the `.bat` file of a type, for example `runs/K12-12/C4-20.bat`;
`C4-20.txt` next to it is its result. See `runs/README.md` for
the details. Each run searches the type completely and compares the classes it finds with
the stored result. Stop with Ctrl+C; when started again, a run continues after the last finished part.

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

The runs use 6 threads; set the variable `THR` for another number (at most 8). The files in `classes/` hold the same
classes; for K(8,8) 4.12, K(9,9) 6.6.6 and K(11,11) 6.6.10 they are given there in a different, isomorphic labelling.

To call the program directly: `knu1f_bip.exe <n> <type> max <threads> <K> <first job> <last job>`,
e.g. `knu1f_bip.exe 8 4.12 max 4 8 0 12`.
