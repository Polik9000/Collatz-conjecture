#!/usr/bin/env python3
"""T0020: complete exclusion of positive 3x+1 cycles with at most c runs of the letter 1 (Theorem L).
Theorem L (d = 1, nontrivial positive cycle, x_min >= X):
   (x)  1 - e^{-Lam} <= 2c / x_min,  hence  Lam <= LamMax(c, X) = -ln(1 - 2c/X);
   (u)  u <= B(c, Lam) = K_c * log2(1 + 2c e^{2Lam}/(e^Lam - 1)) + Lam/((2-alpha) ln 2),
        K_c = (alpha^c - 1)/((alpha - 1)(2 - alpha)).
Segments: walk the upper Stern-Brocot records n_k/u_k > alpha (Lam_k = n_k ln2 - u_k ln3 decreasing);
for u_k <= u < u_{k+1} every n/u > alpha has Lam >= Lam_k.  A segment is empty if Lam_k >= LamMax, and
excluded if u_k > B(c, Lam_k) + slack (B is decreasing in Lam on (0, ln 2), the second term is bounded by
LamMax/((2-alpha) ln 2)).  Tail u >= 10^36: Lam > exp(-u/2^80) (Marshall's EffMeasure, unconditional).
All decisions use mpmath with 150 digits and a safety factor; integers n_k, u_k are exact.
Usage: python3 table20.py LOG2X CMAX"""
import sys
import mpmath as mp
mp.mp.dps = 150
ln2, ln3 = mp.log(2), mp.log(3)
AL = ln3/ln2
def records(umax):
    p, q, r, s = 1, 1, 2, 1          # lower p/q < alpha < upper r/s
    out = [(2, 1)]
    while s <= umax:
        a, b = p + r, q + s
        if a*ln2 > b*ln3: r, s = a, b; out.append((r, s))
        else: p, q = a, b
    return out
REC = records(10**37)
def K(c): return (AL**c - 1)/((AL - 1)*(2 - AL))
def B(c, lam, lammax):
    return K(c)*mp.log(1 + 2*c*mp.exp(2*lam)/mp.expm1(lam), 2) + lammax/((2 - AL)*ln2)
def check(c, X):
    lammax = -mp.log(1 - mp.mpf(2*c)/X)
    assert lammax < ln2
    worst = None
    for k, (n, u) in enumerate(REC):
        if u >= 10**36: break
        lam = n*ln2 - u*ln3
        if lam > lammax: continue               # empty segment (L1 gives Lam <= LamMax)
        b = B(c, lam, lammax)
        if not u > b*(1 + mp.mpf(10)**-20): return False, (u, float(b)), None
        m = u/b
        if worst is None or m < worst[0]: worst = (m, u, b)
    # tail u >= 10^36: Lam > e^{-u/2^80}, B <= K_c (log2(1 + 2c e^{2Lam}/Lam)) + ... <= K_c (log2(3c) + u/(2^80 ln 2)) + 1
    kc = K(c); t = kc/(2**80*ln2)
    tail_ok = t < 1 and mp.mpf(10)**36*(1 - t) > kc*mp.log(3*c, 2) + 1
    return tail_ok, worst, float(t)
def main():
    lx = int(sys.argv[1]); cmax = int(sys.argv[2]); X = mp.mpf(2)**lx
    print(f"X = 2^{lx}; records below 10^37: {len(REC)}")
    last = 0
    for c in range(1, cmax + 1):
        ok, w, t = check(c, X)
        if ok:
            last = c
            print(f"c = {c:3d}: excluded; K_c = {float(K(c)):.4g}; tightest segment u_k/B = {float(w[0]) if w else float('inf'):.4g}"
                  f" at u_k = {w[1] if w else '-'}; tail K_c/(2^80 ln2) = {t:.3g}")
        else:
            print(f"c = {c:3d}: NOT excluded by this method, first failing segment/tail: {w}"); break
    print(f"RESULT X=2^{lx}: no nontrivial positive 3x+1 cycle with at most {last} runs of the letter 1 (given x_min >= X)")
main()
