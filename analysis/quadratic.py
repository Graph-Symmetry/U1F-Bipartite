"""Section 4.1: bordered quadratic Latin squares of order q+1 that give uniform non-perfect
1-factorisations, and the classes they are isomorphic to.

L[i][j] = i + a(j-i) if j-i is a non-zero square mod q, i + b(j-i) otherwise (i != j, i, j in Z_q);
L[i][i] = inf, L[i][inf] = i, L[inf][j] = j, L[inf][inf] = inf. Factors = rows.
usage: python quadratic.py
"""
from itertools import combinations
from common import read_classes, class_files, typ, isomorphic


def squares(q):
    sq = {x * x % q for x in range(1, q)}
    for a in range(2, q):
        for b in range(2, q):
            L = [[(i + (a if (j - i) % q in sq else b) * (j - i)) % q if j != i else q for j in range(q)] + [i] for i in range(q)]
            L.append(list(range(q)) + [q])
            if any(len(set(r)) < q + 1 for r in L) or any(len({r[c] for r in L}) < q + 1 for c in range(q + 1)):
                continue
            yield a, b, L


def factorisation(L):
    n = len(L); R = []
    for r in L:
        m = [0] * (2 * n)
        for c, s in enumerate(r):
            m[2 * c] = 2 * s + 1; m[2 * s + 1] = 2 * c
        R.append(tuple(m))
    return R


def uniform(R):
    t = {typ([R[i], R[j]]) for i, j in combinations(range(len(R)), 2)}
    return t.pop() if len(t) == 1 else None


classes = [(f.split('classes')[-1][1:], k, a, R) for f in class_files() for k, (a, R) in enumerate(read_classes(f), 1)]
for q in (3, 5, 7, 11):
    for a, b, L in squares(q):
        R = factorisation(L); t = uniform(R)
        if t is None or t == str(2 * (q + 1)):
            continue
        hit = [(f, k, au) for f, k, au, C in classes if len(C) == q + 1 and isomorphic(C, R)]
        print(f'q={q} (a,b)=({a},{b}) type {t}: ' + (', '.join(f'{f} #{k} |Aut| {au}' for f, k, au in hit) or 'NO CLASS'))
