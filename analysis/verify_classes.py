"""Independent check of every class file in ../classes. Standalone: Python 3 only, nothing shared with
the search program or with common.py.

For each file K<n>_<n>_U1F_<type>.txt:
  1. every line is a 1-factor of K(n,n) (the two sides are the even and the odd vertices);
  2. the n factors of a class are pairwise edge-disjoint, so they use all n*n edges;
  3. the union of every two factors has exactly the cycle type of the file name;
  4. the automorphisms are counted and compared with the |Aut| of the header;
  5. no two classes of a file are isomorphic.
This checks the listed classes. That the list is complete is the result of the search, not of this script.
"""
import glob, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))


def read(path):
    """List of (|Aut| of the header, lines of integers)."""
    out = []
    for line in open(path):
        if line.startswith('#'):
            out.append((int(re.search(r'\|Aut\| = (\d+)', line).group(1)), []))
        elif line.strip() and not line.startswith('='):
            out[-1][1].append([int(x) for x in line.split()])
    return out


def cycle_type(a, b):
    left, lens = set(range(len(a))), []
    while left:
        s = v = min(left); k = 0
        while True:
            left -= {v, a[v]}; v = b[a[v]]; k += 2
            if v == s:
                break
        lens.append(k)
    return sorted(lens)


def factorisation(n, lines, want):
    """Checks 1-3. Returns the factors as partner lists."""
    assert len(lines) == n, 'wrong number of factors'
    F, edges = [], set()
    for l in lines:
        assert sorted(l) == list(range(2 * n)), 'not a 1-factor'
        m = [0] * (2 * n)
        for u, v in zip(l[::2], l[1::2]):
            assert (u + v) % 2 == 1, 'edge inside one side'
            m[u], m[v] = v, u
            edges.add((min(u, v), max(u, v)))
        F.append(m)
    assert len(edges) == n * n, 'factors share an edge'
    for i in range(n):
        for j in range(i):
            assert cycle_type(F[i], F[j]) == want, 'wrong cycle type'
    return F


def colours(F):
    """C[u][v] = number of the factor that holds the edge uv, -1 inside a side."""
    C = [[-1] * len(F[0]) for _ in F[0]]
    for i, f in enumerate(F):
        for u, v in enumerate(f):
            C[u][v] = i
    return C


def extend(F, G, CF, CG, g, p, new):
    """Adds the vertex images `new` and all that follows from them to g (vertices) and p (factors).
    Known vertex + known factor gives the partner; two known vertices give the factor. False = impossible."""
    ginv, pinv = {w: v for v, w in g.items()}, {j: i for i, j in p.items()}
    todo = list(new)
    while todo:
        v, w = todo.pop()
        if v in g or w in ginv:
            if g.get(v) != w:
                return False
            continue
        fresh = []
        for u, x in g.items():
            i, j = CF[u][v], CG[x][w]
            if (i < 0) != (j < 0):
                return False
            if i < 0:
                continue
            if i in p or j in pinv:
                if p.get(i) != j:
                    return False
            else:
                p[i] = j; pinv[j] = i; fresh.append(i)
        g[v] = w; ginv[w] = v
        todo += [(F[i][v], G[j][w]) for i, j in p.items()]
        for i in fresh:
            todo += [(F[i][u], G[p[i]][x]) for u, x in g.items()]
    return True


def count_maps(F, G, first_only=False):
    """Number of isomorphisms from F to G (automorphisms when F is G)."""
    V, CF, CG = len(F[0]), colours(F), colours(G)

    def go(g, p):
        if len(g) == V:
            return 1
        v = min(set(range(V)) - set(g)); total = 0
        for w in set(range(V)) - set(g.values()):
            g2, p2 = dict(g), dict(p)
            if extend(F, G, CF, CG, g2, p2, [(v, w)]):
                total += go(g2, p2)
                if total and first_only:
                    return total
        return total
    return go({}, {})


def main():
    files = glob.glob(os.path.join(HERE, '..', 'classes', 'K*_U1F_*.txt'))
    files.sort(key=lambda f: (int(re.match(r'K(\d+)', os.path.basename(f)).group(1)), f))
    classes = bad = 0
    for path in files:
        name = os.path.basename(path)
        n, typ = re.match(r'K(\d+)_\d+_U1F_([\d.]+)\.txt', name).groups()
        try:
            data = read(path)
            Fs = [factorisation(int(n), lines, sorted(map(int, typ.split('.')))) for _, lines in data]
            auts = [count_maps(F, F) for F in Fs]
            assert auts == [a for a, _ in data], 'wrong |Aut|: computed %s' % auts
            for i in range(len(Fs)):
                for j in range(i):
                    assert auts[i] != auts[j] or not count_maps(Fs[j], Fs[i], True), \
                        'classes %d and %d are isomorphic' % (j + 1, i + 1)
            print('OK     %-28s %2d class(es), |Aut| %s' % (name, len(Fs), ', '.join(map(str, auts))), flush=True)
            classes += len(Fs)
        except AssertionError as e:
            print('ERROR  %s: %s' % (name, e), flush=True); bad += 1
    print('%d files, %d classes verified, %d file(s) with errors' % (len(files), classes, bad))
    return 1 if bad or not files else 0


if __name__ == '__main__':
    sys.exit(main())
