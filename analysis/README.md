# Analysis: the checks of Section 4.1

Three independent checks of the 24 classes in `../classes`. Start each one with its `.bat` file (double-click). They need
Python 3, without extra packages; task 3 also needs Visual Studio the first time, to build a small C++ program.

| start | question | time |
|---|---|---|
| `symmetry.bat` | What is the symmetry of each class, and does the class come from a starter? | about 40 seconds |
| `quadratic.bat` | Which classes come from bordered quadratic Latin squares? | a few seconds |
| `cyclic.bat` | Which classes come from diagonally cyclic Latin squares, with or without a border? | about 30 seconds |

The results are printed on the screen. To keep them in a file: `symmetry.bat > symmetry.txt` (press Enter at the end).
To run without the key press at the end: `set NOPAUSE=1` before the start.

## 1. symmetry.bat

Computes all automorphisms of every class, compares their number with the |Aut| in the class file (it prints `MISMATCH`
if they differ), and shows how they move the n factors. Example:

```
K12,12 4.20 #10 |Aut| 110: orbits on factors [11, 1], best single element (11, 1): rotation of n-1 factors, 1 fixed
```

Class 10 of K(12,12), type 4.20, has 110 automorphisms. One of them rotates 11 factors and fixes the last one, so the
class comes from a starter. The last lines count the classes of each kind:

```
  8  one rotation of all n factors
  6  one orbit, needs the whole group
  5  rotation of n-1 factors, 1 fixed
  2  2 orbits on the factors
  2  rotation of n-2 factors, 2 fixed
  1  3 orbits on the factors
```

So 8 + 5 + 2 = 15 of the 24 classes come from a starter.

## 2. quadratic.bat

Builds the bordered quadratic Latin squares of order q + 1 for q = 3, 5, 7 and 11 (a and b are the two multipliers of the
construction), and finds the class of each one that is uniform and not perfect. Example:

```
q=11 (a,b)=(2,10) type 4.20: K12_12_U1F_4.20.txt #11 |Aut| 660
```

The square with q = 11, a = 2, b = 10 gives class 11 of `K12_12_U1F_4.20.txt`.

## 3. cyclic.bat

1. `cyclic.exe` makes every diagonally cyclic and every bordered diagonally cyclic Latin square of order 4 to 13 and
   writes the uniform non-perfect 1-factorisations they give to `cyclic_out.txt`.
2. `cyclic_match.py` finds the class in `../classes` that each of them is isomorphic to.

The last line is the result:

```
total 849 factorisations, 11 distinct classes, not in the table: 0
```

Every one of the 849 factorisations belongs to a known class. A factorisation outside the list would be counted in
"not in the table".

## Files

| file | contents |
|---|---|
| `symmetry.py`, `quadratic.py`, `cyclic_match.py` | the programs started by the `.bat` files |
| `cyclic.cpp`, `build_cyclic.bat` | the C++ program of task 3 and its build |
| `common.py` | shared functions: read a class file, cycle type, automorphisms, isomorphism test |

`common.py` can also be used for your own checks. Example, run in this folder:

```python
from common import read_classes, typ, automorphisms, isomorphic
A = read_classes('../classes/K8_8_U1F_4.12.txt')   # list of (|Aut|, factors)
print(typ(A[0][1]))                                # 4.12
print(len(automorphisms(A[0][1])))                 # 24
print(isomorphic(A[0][1], A[1][1]))                # False: two different classes
```

Questions: see "Help" in the main README.
