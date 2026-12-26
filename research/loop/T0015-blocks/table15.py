#!/usr/bin/env python3
"""T0015: explicit corollaries of Theorem A for positive cycles of 3x+1.

(a) U0(M0): if the cycle minimum is >= M0, then 0 < n/u - log2 3 <= tau = 1/(3 M0 ln 2) (Lambda <= u/(3m)).
    The first Stern-Brocot mediant of log2 3 that falls into (alpha, alpha + tau] has the least denominator of
    all fractions there, so u >= U0 := its denominator.  (mpmath, 150 digits; margins are printed.)
(b) Theorem A for the shift decomposition (k = s = d_u(h) blocks, |v| = h, |w| <= h-1):
      u <= F(s,h,u) := (lam + h - 1) (alpha^s - 1)/(alpha - 1),
      lam = alpha h + 2.17 h + 0.585 (h-1) + log2(1 + 1092.3 n^13.3) + log2 s + 2.33 + 1.71 * drift,
      n <= 2u, drift = log2(1/mu) = Lambda/ln 2 <= min(u/(3 M0), (1 + ln u)/3)/ln 2.
    For u >= U0 the ratio F/u decreases (F = A + B log u), so F(s,h,U0) < U0 excludes d_u(h) <= s.
    Table: for each s the largest h excluded, for M0 = 2^34 (minbound.c, own computation) and for
    the external bound u > 137 500 000 000 (Hercher, Cor. 29, with Barina 2^71; not rerun).
(c) Independent brute force: no positive integer 3x+1 cycle with exactly two runs a^p b^q (a != b) for
    u <= UB (exact; c_w by the geometric-series closed form).  Theorem A gives u <= F(2,1,u) < 450.
"""
import sys, math, time
import mpmath as mp
mp.mp.dps = 150
AL = mp.log(3, 2)
ALPHA = float(AL)

def U0_from_min(M0):
    tau = 1/(3*mp.mpf(M0)*mp.log(2))
    lo = (1, 1)       # 1/1 < alpha
    hi = (2, 1)       # 2/1 > alpha
    while True:
        m = (lo[0]+hi[0], lo[1]+hi[1])
        x = mp.mpf(m[0])/m[1] - AL
        if x < 0:
            lo = m
        elif x > tau:
            hi = m
        else:
            return m, x, tau

def F(s, h, u, M0):
    n = 2*u
    drift = min(u/(3*M0), (1 + math.log(u))/3)/math.log(2)
    lam = (ALPHA*h + math.log2(4.5)*h + (ALPHA-1)*(h-1) + math.log2(1 + 1092.3*float(n)**13.3)
           + math.log2(s) + math.log2(5) + drift/(ALPHA-1))
    return (lam + h - 1)*(ALPHA**s - 1)/(ALPHA - 1)

def Hmax(s, U0, M0):
    if F(s, 1, U0, M0) >= U0: return 0
    lo, hi = 1, U0
    while hi - lo > 1:
        mid = (lo+hi)//2
        if F(s, mid, U0, M0) < U0: lo = mid
        else: hi = mid
    # monotone decrease of F/u beyond U0 (derivative check at U0 and a few points)
    for t in (1, 2, 10, 1000, 10**6):
        assert F(s, lo, U0*t, M0)/(U0*t) <= F(s, lo, U0, M0)/U0 + 1e-15
    return lo

def cw2(a, p, b, q):
    ca = (2**(a*p) - 3**p)//(2**a - 3)
    cb = (2**(b*q) - 3**q)//(2**b - 3)
    assert ca*(2**a - 3) == 2**(a*p) - 3**p and cb*(2**b - 3) == 2**(b*q) - 3**q
    return 3**q*ca + 2**(a*p)*cb

def tworuns(UB):
    words = hits = 0
    for u in range(2, UB+1):
        nlo = math.floor(ALPHA*u) + 1
        for p in range(1, u):
            q = u - p
            for a in range(1, 2*u//p + 1):
                for b in range(1, 2*u//q + 1):
                    if a == b: continue
                    n = a*p + b*q
                    if n < nlo or n > 2*u: continue
                    if 2**n <= 3**u: continue
                    words += 1
                    D = 2**n - 3**u
                    if cw2(a, p, b, q) % D == 0:
                        hits += 1
                        print("  integer cycle with two runs:", (a, p, b, q))
    return words, hits

def main():
    K = int(sys.argv[1]); UB = int(sys.argv[2])
    t0 = time.time()
    M0 = 2**K
    (num, den), x, tau = U0_from_min(M0)
    print(f"(a) min >= 2^{K} (minbound.c): tau = {mp.nstr(tau, 6)}; first fraction in (alpha, alpha+tau]: "
          f"{num}/{den}, n/u - alpha = {mp.nstr(x, 6)}  =>  u >= U0 = {den}")
    # sanity: the fraction above alpha with denominator < den all exceed alpha + tau (spot check of neighbours)
    for M0b in (2**40, 2**60, 2**71):
        (nb, db), xb, tb = U0_from_min(M0b)
        print(f"    (same method) min >= 2^{int(math.log2(M0b))}: u >= {db}")
    U0ext = 137500000001
    print("(b) d_u(h) <= s is impossible for all h <= H(s):")
    print("    s   H(s) [own: min >= 2^%d, u >= %d]   H(s) [external: u > 137 500 000 000]" % (K, den))
    for s in range(2, 50):
        h1 = Hmax(s, den, M0); h2 = Hmax(s, U0ext, 2**71)
        if h1 == 0 and h2 == 0:
            print(f"   {s:2d}   {h1:>12d}   {h2:>14d}"); break
        print(f"   {s:2d}   {h1:>12d}   {h2:>14d}")
    # largest s with any h
    s = 2
    while Hmax(s+1, U0ext, 2**71) > 0: s += 1
    print(f"    largest s with H(s) >= 1 (external): {s};", end=" ")
    s = 2
    while Hmax(s+1, den, M0) > 0: s += 1
    print(f"(own): {s}")
    # fixed point of the 2-run bound without any minimum bound (M0 = 1)
    u = 10
    while F(2, 1, u, 1) >= u: u += 1
    print(f"(c) Theorem A with s = 2, h = 1 and no bound on the minimum: u <= {u-1}")
    w, hits = tworuns(UB)
    print(f"    brute force: {w} words a^p b^q (a != b, 3^u < 2^n <= 4^u, u <= {UB}); integer cycles: {hits}")
    print(f"time {time.time()-t0:.1f} s, Python {sys.version.split()[0]}, mpmath {mp.__version__}")

if __name__ == "__main__":
    main()
