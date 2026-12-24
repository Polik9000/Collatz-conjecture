#!/usr/bin/env python3
"""T0034 simulation of the kernel check: depth-j sieve (closure: 3^c < 2^i, t <= r, (t < r or r <= 1)),
then for each surviving class s mod 2^j the lanes n = s + 2^j m, m < 2^(K-j), start T^j(n) = t + 3^c m,
run T with zeroing of lanes below their start until all lanes are zero.
Lanes that could overflow uint64 are continued with Python integers.
Prints #leaves, sum of batch steps (= kernel loop iterations), max batch steps, max lane value (bits)."""
import sys, numpy as np, time
K, j = int(sys.argv[1]), int(sys.argv[2])
t0 = time.time()
leaves = []; nodes = 0
def dfs(i, r, t, c):
    global nodes
    nodes += 1
    if 3**c < 2**i and t <= r and (t < r or r <= 1):
        return
    if i == j:
        leaves.append((r, t, c)); return
    for bit in (0, 1):
        r2 = r + bit * 2**i
        t2 = t + 3**c * bit
        if t2 & 1: dfs(i+1, r2, (3*t2+1)//2, c+1)
        else: dfs(i+1, r2, t2//2, c)
dfs(0, 0, 0, 0)
L = 2**(K-j)
m = np.arange(L, dtype=np.uint64)
LIM = np.uint64((2**64-1)//3 - 1)
tot = 0; mx = 0; mxv = 0; hist = {}
for (s, t, c) in leaves:
    start = np.uint64(s) + np.uint64(2**j) * m
    x = np.uint64(t) + np.uint64(3**c) * m
    x[x < start] = 0
    steps = 0
    while x.any():
        if (x > LIM).any():
            x = [int(v) for v in x]; st = [int(v) for v in start]
            while any(x):
                mxv = max(mxv, max(x))
                x = [((3*v+1)//2 if v & 1 else v//2) for v in x]
                x = [v if v >= st[i] else 0 for i, v in enumerate(x)]
                steps += 1
            break
        mxv = max(mxv, int(x.max()))
        odd = (x & np.uint64(1)).astype(bool)
        x = np.where(odd, (np.uint64(3)*x + np.uint64(1)) >> np.uint64(1), x >> np.uint64(1))
        x[x < start] = 0
        steps += 1
    tot += steps; mx = max(mx, steps)
print(f"K={K} j={j}: nodes {nodes}, leaves {len(leaves)}, lanes/leaf {L}, sum batch steps {tot}, max {mx}, avg {tot/len(leaves):.1f}, max lane value < 2^{int(mxv).bit_length()}, {time.time()-t0:.0f} s")
