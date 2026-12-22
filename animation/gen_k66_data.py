# Data for the K6,6 type 4.8 animation (k66_u1f.html): standard pair, candidates by group,
# G generators and the orbit of the root, the job's search trace, the final factorisation.
# Usage: python gen_k66_data.py > k66_data.js, then paste its line into the inline <script> of
# k66_u1f.html (the page carries the data inline so it works as a single file).
import json
from itertools import permutations

n, N = 6, 12
lens, starts = [4, 8], [0, 4]
T = (4, 8)

def match(pairs):
    m = [None] * N
    for a, b in pairs: m[a], m[b] = b, a
    return tuple(m)

def cycles(a, b):
    seen, out = set(), []
    for s in range(N):
        if s in seen: continue
        c, v = [], s
        while True:
            c.append(v); seen.add(v); v = a[v]; c.append(v); seen.add(v); v = b[v]
            if v == s: break
        out.append(c)
    return out

def ctype(a, b): return tuple(sorted(len(c) for c in cycles(a, b)))
def img(g, m):
    r = [None] * N
    for v in range(N): r[g[v]] = g[m[v]]
    return tuple(r)
def edges(m): return sorted({tuple(sorted((v, m[v]))) for v in range(N)})

R1 = match([(0, 1), (2, 3), (4, 5), (6, 7), (8, 9), (10, 11)])
R2 = match([(0, 3), (1, 2), (4, 11), (5, 6), (7, 8), (9, 10)])

gens = {}
g = list(range(N))
for i in range(4): g[i] = (i + 2) % 4
gens["rotate the 4-cycle by 2"] = tuple(g)
g = list(range(N))
for i in range(8): g[4 + i] = 4 + (i + 2) % 8
gens["rotate the 8-cycle by 2"] = tuple(g)
g = list(range(N))
for st, L in zip(starts, lens):
    for i in range(L): g[st + i] = st + (1 - i) % L
gens["reflect both cycles (sides swap)"] = tuple(g)
g = list(range(N))
for st, L in zip(starts, lens):
    for i in range(L): g[st + i] = st + (i + 1) % L
gens["rotate both cycles by 1 (R1 and R2 swap)"] = tuple(g)

def closure(gl):
    idg = tuple(range(N)); grp = {idg: []}; frontier = [idg]
    while frontier:
        new = []
        for h in frontier:
            for name, gg in gl.items():
                c = tuple(gg[h[v]] for v in range(N))
                if c not in grp: grp[c] = grp[h] + [name]; new.append(c)
        frontier = new
    return grp
G = closure(gens)

evens, odds = list(range(0, N, 2)), list(range(1, N, 2))
cands = []
for p in permutations(odds):
    m = match(list(zip(evens, p)))
    if any(m[v] in (R1[v], R2[v]) for v in range(N)): continue
    if ctype(m, R1) == T and ctype(m, R2) == T: cands.append(m)
cands.sort()
# names inside each column follow the order in which the animation's walk draws them:
# start {4,7},{5,8}; 7 turns of both circles; half-turn of the 4-cycle; 7 more turns
turn, half = gens["rotate both cycles by 1 (R1 and R2 swap)"], gens["rotate the 4-cycle by 2"]
w = [next(m for m in cands if m[4] == 7 and m[5] == 8)]
for _ in range(7): w.append(img(turn, w[-1]))
w.append(img(half, w[-1]))
for _ in range(7): w.append(img(turn, w[-1]))
assert len(set(w)) == 16 and set(w) == set(cands)
cands.sort(key=lambda m: (m[0], w.index(m)))
groups = {}
for m in cands: groups.setdefault(m[0], []).append(m)
gkeys = sorted(groups)
cid = {m: i for i, m in enumerate(cands)}

# orbit of the root (first candidate of the starter group), as a walk by generators
root = groups[gkeys[0]][0]
walk, seen, cur = [], {root}, root
# breadth-first over images, recording a generator path from root to each new image
paths = {root: []}
frontier = [root]
while frontier:
    new = []
    for m in frontier:
        for name, gg in gens.items():
            x = img(gg, m)
            if x not in paths:
                paths[x] = paths[m] + [name]; new.append(x)
    frontier = new
orbit = sorted(paths, key=lambda m: (len(paths[m]), cid[m]))
orbitSteps = []
for m in orbit:
    orbitSteps.append({"cand": cid[m], "path": paths[m]})

# search trace: root fixed; MRV over the other groups; live sets as candidate ids
trace = []
def dfs(chosen, live):
    if not live:
        trace.append({"ev": "solution", "chosen": [cid[c] for c in chosen]}); return True
    k = min(live, key=lambda q: len(live[q]))
    trace.append({"ev": "choose-group", "group": k, "live": {str(q): [cid[c] for c in live[q]] for q in live}})
    for m in live[k]:
        nl = {q: [c for c in live[q] if ctype(c, m) == T] for q in live if q != k}
        trace.append({"ev": "try", "group": k, "cand": cid[m], "chosen": [cid[c] for c in chosen + [m]],
                      "live": {str(q): [cid[c] for c in nl[q]] for q in nl}})
        if any(len(v) == 0 for v in nl.values()):
            trace.append({"ev": "dead", "cand": cid[m]}); continue
        dfs(chosen + [m], nl)
        trace.append({"ev": "back", "cand": cid[m]})
    return False
live0 = {q: [c for c in groups[q] if ctype(c, root) == T] for q in gkeys if q != root[0]}
trace.append({"ev": "root", "cand": cid[root], "chosen": [cid[root]],
              "live": {str(q): [cid[c] for c in live0[q]] for q in live0}})
dfs([root], live0)

sol = [t for t in trace if t["ev"] == "solution"][0]["chosen"]
rows = [edges(R1), edges(R2)] + [edges(cands[i]) for i in sol]

data = {
    "N": N, "lens": lens, "starts": starts,
    "R1": edges(R1), "R2": edges(R2),
    "cands": [edges(m) for m in cands],
    "candCycR1": [[len(c) for c in cycles(m, R1)] for m in cands],
    "groups": {str(k): [cid[m] for m in groups[k]] for k in gkeys},
    "gens": {k: list(v) for k, v in gens.items()},
    "Gorder": len(G),
    "orbit": orbitSteps,
    "trace": trace,
    "solution": rows,
    "aut": 120,
}
print("const K66 = " + json.dumps(data) + ";")
