"""T0023 no-go for the method of Theorem L (d = 1).
Builds exponent words w with c runs of 1 whose rational cycle x_j = S_j / (2^n - 3^u) (x -> (3x+1)/2^a)
satisfies every inequality used in the proof of Theorem L:
  (L0) x_0 is the minimum, a_0 = 1, a_{u-1} >= 2;
  (L2) every run of r ones starting at x_s has 2^(r+1) <= x_s + 1  (the only use of integrality; 2^(r+1) | x_s + 1);
  (L1) holds automatically (identity + x_j >= x_0), checked anyway;
and whose length is a constant fraction of the Theorem L bound  B = L (alpha^c-1)/((alpha-1)(2-alpha)) + Lambda/((2-alpha) ln 2).
Runs grow geometrically (r_{j+1} ~ alpha r_j), gaps are a single letter 2, the final descent lands at height -Lambda/ln2.
Everything is exact (Python integers); logs only for reporting.  Usage: python3 -I virtual23.py CMAX"""
import sys, math
from fractions import Fraction as F
AL = math.log2(3)
def build(c, Lg, margin):
    w = []; H = 0.0
    for j in range(c):
        r = max(1, math.floor(max(H, 0.0) + Lg - margin))
        w += [1] * r; H += r * (AL - 1)
        w += [2]; H += AL - 2
    # final descent: D letters, t of them 3, rest 2: drop D(2-AL) + t = H + lam, lam in (0,1)
    best = None
    u0 = len(w); n0 = sum(w)
    for D in range(1, int(H / (2 - AL)) + 3):
        # choose t so that n - u*alpha is minimal positive; exact: lam_bits = n - u*AL
        tf = H - D * (2 - AL)
        t = math.ceil(tf)
        if t < 0 or t > D: continue
        u = u0 + D; n = n0 + 2 * D + t
        Lam = n * math.log(2) - u * math.log(3)
        if Lam <= 0: continue
        # exact sign check
        if best is None or Lam < best[0]: best = (Lam, D, t)
    if best is None: return None
    Lam, D, t = best
    w = w[:-1] + [2] + [3] * t + [2] * (D - t)   # the last gap continues into the descent
    return w
def check(w):
    u = len(w); n = sum(w); Dn = 2 ** n - 3 ** u
    if Dn <= 0: return None, 0
    S = 0; A = 0
    for a in w:                      # Horner: S = sum_j 3^{u-1-j} 2^{A_j}
        S = 3 * S + (1 << A); A += a
    N = S; nums = []
    for a in w:
        nums.append(N); t = 3 * N + Dn
        assert t % (1 << a) == 0 and (t >> a) % 2 == 1, "not this word"
        N = t >> a
    assert N == S
    if min(nums) != nums[0]: return None, 0              # (L0) x_0 is the minimum
    assert w[0] == 1 and w[-1] >= 2
    c = 0; j = 0; worst = 0.0
    lg = lambda m: (m.bit_length() - 60 + math.log2(m >> (m.bit_length() - 60))) if m.bit_length() > 60 else math.log2(m)
    lD = lg(Dn)
    while j < u:
        if w[j] == 1 and (j == 0 or w[j - 1] >= 2):
            s = j
            while j < u and w[j] == 1: j += 1
            r = j - s; c += 1
            if not ((1 << (r + 1)) * Dn <= nums[s] + Dn): return None, c   # (L2), strong form used in Lean: 2^(r+1) = 2^nu <= x_s + 1
            worst = max(worst, (r + 1) / (lg(nums[s] + Dn) - lD))
        else: j += 1
    # (L1): x_0 (2^n - 3^u) <= 2 c 2^n, i.e. S <= 2 c 2^n
    assert S <= 2 * c * (1 << n)
    Lam = n * math.log(2) - u * math.log(3)
    x0bits = lg(S) - lD
    L = math.log2(2 ** (x0bits) * math.exp(Lam) + 1)
    B = L * (AL ** c - 1) / ((AL - 1) * (2 - AL)) + Lam / ((2 - AL) * math.log(2))
    return dict(u=u, n=n, c=c, L=L, Lam=Lam, B=B, ratio=u / B, x0bits=x0bits, worstL2=worst), c
cmax = int(sys.argv[1])
print(" c      u   L(bits)   Lambda      u/B     u/(L alpha^c)   max (r+1)/log2(x_s+1)")
for c in range(1, cmax + 1):
    found = None
    for Lg in [4, 6, 8, 10, 12, 14, 16, 20, 24]:
        for margin in [0, 1, 2, 3, 4, 5, 7]:
            w = build(c, Lg, margin)
            if w is None: continue
            res, cc = check(w)
            if res is None or res["c"] != c: continue
            if found is None or res["ratio"] > found["ratio"]: found = res
    if found:
        print("%2d %7d %8.2f %10.3e %8.3f %12.3f %12.3f" % (c, found["u"], found["L"], found["Lam"], found["ratio"],
              found["u"] / (found["L"] * AL ** c), found["worstL2"]))
    else:
        print("%2d  none" % c)
