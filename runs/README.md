# Runs: one .bat file per type, with its result

Build the program first: `build.bat` in the main folder (it makes `src/knu1f_bip.exe`).

## File names

- The folder is the graph: `K12-12` = K(12,12).
- `C<type>.bat` runs the search of one type; the name gives the cycle lengths: `C4-20.bat` = type 4.20, one 4-cycle and
  one 20-cycle in the union of any two factors.
- `C<type>.txt`, next to the .bat file, is **the result**: all classes of this type.
- `No-Results` holds the runs of all types with 0 classes, so there are no result files in it.
- `Perfect` is a test with known results: the perfect type 2n for K(3,3), K(5,5), K(7,7) and K(9,9). These classes are
  not part of the 24 classes of the paper.
- `run_type.bat` is the common part, called by all the others. Do not start it by hand.

| .bat file | result file | classes | \|Aut\| of the classes, in file order | time (6 threads) |
|---|---|---|---|---|
| `K4-4/C4-4.bat` | `K4-4/C4-4.txt` | 1 | 192 | seconds |
| `K6-6/C4-8.bat` | `K6-6/C4-8.txt` | 1 | 120 | seconds |
| `K7-7/C4-4-6.bat` | `K7-7/C4-4-6.txt` | 1 | 336 | seconds |
| `K8-8/C4-12.bat` | `K8-8/C4-12.txt` | 2 | 24, 24 | seconds |
| `K8-8/C4-4-4-4.bat` | `K8-8/C4-4-4-4.txt` | 1 | 21504 | seconds |
| `K9-9/C4-4-10.bat` | `K9-9/C4-4-10.txt` | 1 | 144 | seconds |
| `K9-9/C6-6-6.bat` | `K9-9/C6-6-6.txt` | 2 | 7776, 972 | seconds |
| `K11-11/C6-6-10.bat` | `K11-11/C6-6-10.txt` | 1 | 110 | seconds |
| `K12-12/C4-20.bat` | `K12-12/C4-20.txt` | 11 | 6, 60, 12, 6, 10, 4, 10, 12, 12, 110, 660 | about 197 hours, 5 GB of memory |
| `K13-13/C4-4-6-6-6.bat` | `K13-13/C4-4-6-6-6.txt` | 1 | 156 | seconds |
| `K13-13/C6-8-12.bat` | `K13-13/C6-8-12.txt` | 1 | 39 | about 1.2 hours |
| `K13-13/C4-6-16.bat` | `K13-13/C4-6-16.txt` | 1 | 39 | about 76 hours |
| `Perfect/C6.bat`, `C10.bat`, `C14.bat` | `Perfect/C6.txt`, ... | 1, 1, 2 | in the files | seconds |
| `Perfect/C18.bat` | `Perfect/C18.txt` | 37 | in the file | about 20 seconds |
| `No-Results/K6-6_to_K11-11.bat` | none | 0 | | about 2 minutes |
| `No-Results/K12-12.bat` | none | 0 | | about 6.5 hours |
| `No-Results/K13-13.bat` | none | 0 | | about 26 hours |

K(2,2), K(3,3) and K(5,5) have no possible non-perfect type: a type with c cycles needs n - c even.

## How a .bat file works

1. It splits the search into parts (ranges of root jobs) and runs them one after another. The files of the parts go to
   a subfolder `work_K<n>_<type>`, for example `K12-12/work_K12_4.20`.
2. When all parts are finished, it merges their classes into `result.txt` in that subfolder.
3. It compares `result.txt` with the stored result `C<type>.txt` and prints, for example,
   `K12,12 type 4.20: 11 class(es), same as the stored result`. For a type in `No-Results` it prints
   `0 classes, as expected`. The stored result is never changed.

- **Stop:** Ctrl+C. **Continue:** start the same .bat file again; finished parts are not repeated.
- **Start from the beginning:** delete the `work_K<n>_<type>` subfolder.
- **Threads:** 6; for another number (at most 8), `set THR=4` before the start. The program runs at low priority.
- **No key press at the end:** `set NOPAUSE=1` before the start.
- Do not start the same .bat file twice at the same time, and do not rebuild the program during a run.

## Contents of a result file

```
=== type 4.12: 2 class(es) with 8 rows
#1 |Aut| = 24
  0  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15
  0  3  1  2  4 15  5  6  7  8  9 10 11 12 13 14
  ...
```

The first line gives the type and the number of classes. Each class has a header with its number and the order of its
automorphism group, then n lines, one per factor. A line lists the edges of the factor as pairs of vertices:
`0 3  1 2  4 15` are the edges 0-3, 1-2 and 4-15. The vertices are 0 to 2n-1; the even ones are one side of K(n,n) and
the odd ones the other.

Questions: see "Help" in the main README.
