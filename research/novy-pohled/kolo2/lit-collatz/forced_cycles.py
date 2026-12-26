#!/usr/bin/env python3
"""'Forced' cycles of 3x+d (Boehm-Sontacchi): if D = 2^n - 3^u divides d, then EVERY word v of
length n with u ones gives the integer periodic point x = (d/D) * N(v); if d/D > 0 it is a positive
cycle.  All other cycles need the 'accidental' divisibility (D/gcd(D,d)) | N(v) with |D| > |d|.
For each d we (1) list all (n,u) with D | d and count the positive forced cycles (necklaces, i.e.
words up to rotation, primitive or not), (2) find all positive cycles by brute force
(all starts <= NSTART, orbit cut at 10^12), and (3) mark each found cycle as forced/unforced.
Exact integer arithmetic."""
from math import gcd
NSTART = 200000

def T(x, d): return x // 2 if x % 2 == 0 else (3 * x + d) // 2

def cycles(d):
    seen_cyc, found = set(), []
    for s in range(1, NSTART + 1):
        x, path, pos = s, [], {}
        while x not in pos and 0 < x < 10**12 and x not in seen_cyc:
            pos[x] = len(path); path.append(x); x = T(x, d)
        if x in pos and x > 0:
            cyc = path[pos[x]:]
            if min(cyc) not in seen_cyc:
                seen_cyc.update(cyc); found.append(cyc)
        seen_cyc.update([])
    return found

def info(cyc):
    n = len(cyc); u = sum(1 for y in cyc if y % 2); D = 2 ** n - 3 ** u
    return n, u, D

for d in (1, -1, 5, -5, 7, -7, 11, -11, 13, -13):
    cs = cycles(d)
    rows = []
    for c in sorted(cs, key=min):
        n, u, D = info(c)
        forced = (d % D == 0)
        prim = 'primitivni' if gcd(min(c), abs(d)) == 1 else f'neprimitivni (= {gcd(min(c), abs(d))} x cyklus 3x{d//gcd(min(c),abs(d)):+d})'
        rows.append(f"min {min(c)} (n={n}, u={u}, D={D}, {'vynuceny' if forced else 'NEVYNUCENY'}, {prim})")
    print(f"d={d:+d}: {len(cs)} kladnych cyklu: " + "; ".join(rows))
