"""T0027: pairwise repulsion (P) on cycles.  Lemma P: for an integer cycle of U_d (any d) and positions i != j whose
cyclic words share a prefix of length l and letter-sum m (then the letters differ), Delta_{k+1} = 3 Delta_k / 2^{a_k}
along the prefix gives 2^{m+1} | x_j - x_i, hence 2^{m+1} <= |x_j - x_i| < max(x_i, x_j)
(equivalently x_{i+l} - x_{j+l} is a nonzero multiple of 2*3^l).
This script measures defic = (m+1) - log2 max(x_i, x_j) over all ordered pairs (i, i+h), 0 < h < u:
defic > 0 is a certain violation (impossible for integers).  Mode 'virt C1 C2': the T0025 rational cycles;
mode 'file F': integer cycles 'd u n xmin word' (sanity: must have 0 violations).
Usage: python3 -I pair27.py virt 9 12 | python3 -I pair27.py file F"""
import sys, math
import numpy as np
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from virt27lib import word_for
def lg2(N):            # log2 of a positive Python int, float
    b = N.bit_length(); s = max(b - 60, 0); return math.log2(N >> s) + s
def analyse(w, nums, Dn, region=None):
    u = len(w); W = np.array(w, dtype=np.int64)
    lx = np.array([lg2(N) - lg2(Dn) for N in nums])
    P = np.concatenate([[0], np.cumsum(np.concatenate([W, W]))])
    worst = (-1e9, None); nviol = 0; where = {}
    pos = np.arange(2 * u)
    for h in range(1, u):
        e = np.concatenate([W == np.roll(W, -h)] * 2)
        nf = np.where(~e, pos, 4 * u)
        nf = np.minimum.accumulate(nf[::-1])[::-1][:u]          # first mismatch at or after k
        assert nf.max() < 2 * u, "word not primitive"
        m = P[nf] - P[:u]
        lm = np.maximum(lx, np.roll(lx, -h))
        defic = m + 1 - lm
        if region is not None:
            idx = np.arange(u); jj = (idx + h) % u
            defic = np.where(region(idx) & region(jj), defic, -1e9)
        k = int(np.argmax(defic))
        if defic[k] > worst[0]: worst = (float(defic[k]), (k, (k + h) % u, int(nf[k] - k), int(m[k])))
        bad = np.nonzero(defic > 1e-9)[0]
        nviol += len(bad)
        for b in bad: where[(int(b) * 4) // u] = where.get((int(b) * 4) // u, 0) + 1
    return worst, nviol, where
if __name__ == "__main__" and sys.argv[1] == "virt":
    for c in range(int(sys.argv[2]), int(sys.argv[3]) + 1):
        w = word_for(c); u, n = len(w), sum(w); Dn = 2 ** n - 3 ** u
        S = 0; A = 0
        for a in w: S = 3 * S + 2 ** A; A += a
        nums = []; N = S
        for a in w: nums.append(N); N = (3 * N + Dn) >> a
        assert N == S
        nfront = len(w) - w[::-1].index(1)
        worst, nv, where = analyse(w, nums, Dn)
        i, j, l, m = worst[1]
        wf, nvf, _ = analyse(w, nums, Dn, region=lambda k: k < nfront)
        print("   front-front pairs only: worst defic %.1f at %s, certain violations %d" % (wf[0], wf[1], nvf))
        print("c=%d u=%d front=%d: worst defic %.1f at (i=%d, j=%d, l=%d, m=%d) [i in %s], certain violations %d of %d"
              % (c, u, nfront, worst[0], i, j, l, m, "front" if i < nfront else "descent", nv, u * (u - 1)), flush=True)
elif __name__ == "__main__":
    tot = 0; worstall = -1e9
    for line in open(sys.argv[2]):
        f = line.split(); d, u, n, x0 = map(int, f[:4]); w = list(map(int, f[4:]))
        if d <= 0 or x0 <= 0 or u < 2: continue
        nums = [x0]
        for a in w[:-1]: nums.append((3 * nums[-1] + d) >> a)
        worst, nv, where = analyse(w, nums, 1)
        tot += nv; worstall = max(worstall, worst[0])
    print("integer cycles: certain violations %d, worst defic %.3f (must be <= 0)" % (tot, worstall))
