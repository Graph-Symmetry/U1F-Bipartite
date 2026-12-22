"""Shared helpers: read class files, cycle structure of a pair of factors, automorphisms, isomorphism.

A class file lists classes as '#k |Aut| = a' followed by one line per factor (1-factor), each a list
of vertex pairs 'u v u v ...' on 2n vertices. Pure Python, no dependencies.
"""
import glob, os
from itertools import permutations, product

HERE = os.path.dirname(os.path.abspath(__file__))
CLASSES = os.path.join(HERE, '..', 'classes')


def read_classes(path):
    classes, cur, aut = [], None, None
    for line in open(path):
        line = line.replace('"', '').strip()
        if line.startswith('==='):
            continue
        if line.startswith('#'):
            if cur:
                classes.append((aut, cur))
            aut = int(line.split('=')[1].split()[0])
            cur = []
        elif line and line[0].isdigit() and cur is not None:
            v = list(map(int, line.split()))
            m = [0] * len(v)
            for i in range(0, len(v), 2):
                m[v[i]] = v[i + 1]
                m[v[i + 1]] = v[i]
            cur.append(tuple(m))
    if cur:
        classes.append((aut, cur))
    return classes


def class_files():
    def key(p):
        b = os.path.basename(p); n = int(b.split('_')[0][1:]); return (n, b)
    return sorted(glob.glob(os.path.join(CLASSES, 'K*_U1F_*.txt')), key=key)


def cyc(a, b, s):
    c = []; v = s
    while True:
        c += [v, a[v]]; v = b[a[v]]
        if v == s:
            return c


def comps(a, b):
    seen = set(); o = []
    for v in range(len(a)):
        if v not in seen:
            c = cyc(a, b, v); seen |= set(c); o.append(c)
    return sorted(o, key=len)


def typ(R):
    return '.'.join(str(len(c)) for c in comps(R[0], R[1]))


def ctype(p):
    s = set(); t = []
    for i in range(len(p)):
        if i not in s:
            n = 0; j = i
            while j not in s:
                s.add(j); j = p[j]; n += 1
            t.append(n)
    return tuple(sorted(t, reverse=True))


def _maps(R, T):
    """All vertex maps g taking the factorisation R onto T (g given with its action on the factors)."""
    V = len(R[0]); idx = {r: i for i, r in enumerate(T)}
    bc = comps(R[0], R[1]); base = sum(bc, []); L = [len(c) for c in bc]
    for x in range(len(T)):
        for y in range(len(T)):
            if x == y:
                continue
            cc = comps(T[x], T[y])
            if [len(c) for c in cc] != L:
                continue
            groups = {}
            for c in cc:
                groups.setdefault(len(c), []).append(c)
            for choice in product(*[list(permutations(groups[l])) for l in sorted(groups)]):
                tgt = [c for ch in choice for c in ch]
                for starts in product(*tgt):
                    f = []
                    for c, s in zip(tgt, starts):
                        f += cyc(T[x], T[y], s)
                    g = [0] * V
                    for u, w in zip(base, f):
                        g[u] = w
                    p = []
                    for r in R:
                        m = [0] * V
                        for v in range(V):
                            m[g[v]] = g[r[v]]
                        i = idx.get(tuple(m))
                        if i is None:
                            break
                        p.append(i)
                    else:
                        yield tuple(g), tuple(p)


def automorphisms(R):
    return set(_maps(R, R))


def isomorphic(R, T):
    if len(R) != len(T) or typ(R) != typ(T):
        return False
    return next(_maps(R, T), None) is not None
