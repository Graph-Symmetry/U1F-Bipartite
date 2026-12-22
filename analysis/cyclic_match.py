"""Section 4.1: match every uniform non-perfect factorisation from cyclic.exe (diagonally cyclic and
bordered diagonally cyclic Latin squares, n <= 13) to a class of ../classes.
usage: python cyclic_match.py cyclic_out.txt
"""
import sys
from collections import Counter
from common import read_classes, class_files, typ, isomorphic

classes = [(f.split('classes')[-1][1:], k, a, R) for f in class_files() for k, (a, R) in enumerate(read_classes(f), 1)]
meta = [l.split() for l in open(sys.argv[1]) if l.startswith('%')]
res = Counter(); missing = 0
for m, (a, T) in zip(meta, read_classes(sys.argv[1])):
    t = typ(T); hit = None
    for f, k, au, R in classes:
        if len(R) == len(T) and typ(R) == t and isomorphic(R, T):
            hit = f'{f} #{k} |Aut| {au}'; break
    if hit is None: missing += 1
    res[(len(T), m[4], t, hit or 'NO CLASS')] += 1
for k, v in sorted(res.items(), key=str):
    print(v, k)
print(f'total {sum(res.values())} factorisations, {len({k[3] for k in res})} distinct classes, not in the table: {missing}')
