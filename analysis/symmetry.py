"""Section 4.1: automorphism group of every class and its action on the factors (starter structure).

usage: python symmetry.py      (reads ../classes/*.txt; about a minute)
"""
from common import read_classes, class_files, typ, automorphisms, ctype
import os

kinds = {}
for f in class_files():
    g = os.path.basename(f).split('_U1F_')[0].replace('_', ',')
    for k, (a, R) in enumerate(read_classes(f), 1):
        n = len(R); G = automorphisms(R)
        ok = '' if len(G) == a else f' (MISMATCH: computed {len(G)})'
        orb = sorted({frozenset(p[i] for g, p in G) for i in range(n)}, key=len, reverse=True)
        best = max(ctype(p) for g, p in G)
        if best[0] == n: kind = 'one rotation of all n factors'
        elif best[0] == n - 1: kind = 'rotation of n-1 factors, 1 fixed'
        elif best[0] == n - 2: kind = 'rotation of n-2 factors, 2 fixed'
        elif len(orb) == 1: kind = 'one orbit, needs the whole group'
        else: kind = f'{len(orb)} orbits on the factors'
        kinds[kind] = kinds.get(kind, 0) + 1
        print(f'{g} {typ(R)} #{k} |Aut| {a}{ok}: orbits on factors {[len(o) for o in orb]}, best single element {best}: {kind}')
print()
for k, v in kinds.items():
    print(f'{v:3d}  {k}')
