#!/usr/bin/env python3
"""cost of subtrees below the open nodes at depth d0 (K, j fixed): number of batch steps per subtree."""
import sys, numpy as np
K, j, d0 = map(int, sys.argv[1:4])
def closed(i, r, t, c): return 3**c < 2**i and t <= r and (t < r or r <= 1)
def kid(t, c, b):
    t2 = t + 3**c * b
    return ((3*t2+1)//2, c+1) if t2 & 1 else (t2//2, c)
def opens(d, i, r, t, c, out):
    if closed(i, r, t, c): return
    if d == 0: out.append((i, r, t, c)); return
    for b in (0, 1):
        t2, c2 = kid(t, c, b)
        opens(d-1, i+1, r + b*2**i, t2, c2, out)
tops = []; opens(d0, 0, 0, 0, 0, tops)
L = 2**(K-j); m = np.arange(L, dtype=np.uint64)
def batch(s, t, c):
    start = np.uint64(s) + np.uint64(2**j)*m; x = np.uint64(t) + np.uint64(3**c)*m; x[x < start] = 0; st = 0
    LIM = np.uint64((2**64-1)//3 - 1)
    while x.any():
        if (x > LIM).any():
            xs = [int(v) for v in x]; ss = [int(v) for v in start]
            while any(xs):
                xs = [((3*v+1)//2 if v & 1 else v//2) for v in xs]
                xs = [v if v >= ss[i] else 0 for i, v in enumerate(xs)]; st += 1
            return st
        odd = (x & np.uint64(1)).astype(bool)
        x = np.where(odd, (np.uint64(3)*x + np.uint64(1)) >> np.uint64(1), x >> np.uint64(1)); x[x < start] = 0; st += 1
    return st
costs = []
for (i, r, t, c) in tops:
    lv = []; opens(j - i, i, r, t, c, lv)
    costs.append((sum(batch(rr, tt, cc) for (_, rr, tt, cc) in lv), len(lv)))
cs = sorted(x[0] for x in costs)
big = max(range(len(costs)), key=lambda k: costs[k][0]); print("biggest top node", big, tops[big])
print(f"K={K} j={j} d0={d0}: tops {len(tops)}, total steps {sum(cs)}, max subtree {cs[-1]}, median {cs[len(cs)//2]}, leaves max {max(x[1] for x in costs)}")
