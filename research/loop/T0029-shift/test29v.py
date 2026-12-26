"""T0029 red team of Cycles.Shift.SHyp.shiftV (piecewise form) on positive cycles of U_d (d > 0).

For each positive cycle (rotated to its minimum x_0) and each Hm in {1, 2, 3, 5, 10, 30} with Hm < u,
compute by dynamic programming the minimum number b of breaks over ALL shift functions
hs : {0..u} -> [1, Hm] (break at k < u: a_k != a_{k+hs(k)} or hs(k+1) != hs(k)), and check
    (u + 1) log 2 < log(2 x_0 E^2 (3/2)^Hm) * G(b + 1).
The minimum over hs is the hardest case, so this tests the statement for every hs at once.
Input: lines 'd u n x0 a_0 .. a_{u-1}' (research/loop/T0020-luca/cyc5001.txt).
Usage: python3 -I test29v.py FILE"""
import sys, math
import numpy as np

AL = math.log2(3)
ncyc = ntest = viol = 0
tight = (1e9, None)
hist = {}
for line in open(sys.argv[1]):
    f = line.split(); d, u, n, x0 = map(int, f[:4]); w = list(map(int, f[4:]))
    if d <= 0 or x0 <= 0 or u < 2: continue
    x = [x0]
    for a in w[:-1]: x.append((3 * x[-1] + d) >> a)
    assert (3 * x[-1] + d) >> w[-1] == x0 and len(set(x)) == u and sum(w) == n
    r = min(range(u), key=lambda t: x[t])
    x = x[r:] + x[:r]; w = w[r:] + w[:r]
    ncyc += 1
    W = np.array(w)
    lam = n * math.log(2) - u * math.log(3)
    for Hm in (1, 2, 3, 5, 10, 30):
        if Hm >= u: break
        mism = np.array([(W != np.roll(W, -h)).astype(np.int64) for h in range(1, Hm + 1)])  # Hm x u
        dp = np.zeros(Hm, dtype=np.int64)
        for k in range(u):
            dp = np.minimum(dp + mism[:, k], dp.min() + 1)
        b = int(dp.min())
        phi0 = math.log(2 * x[0]) + 2 * lam + Hm * math.log(1.5)
        ratio = phi0 * (AL ** (b + 1) - 1) / (AL - 1) / ((u + 1) * math.log(2))
        ntest += 1
        hist[Hm] = hist.get(Hm, 0) + 1
        if ratio < tight[0]: tight = (ratio, (d, u, Hm, b, x[0]))
        if ratio <= 1 + 1e-9: viol += 1
print("positive cycles %d, (cycle, Hm) tests %d (per Hm: %s), violations %d" % (ncyc, ntest, hist, viol))
print("tightest: phi_0 G(b+1) / ((u+1) log 2) = %.4f at (d, u, Hm, b_min, x_min) = %s" % tight)
