#!/usr/bin/env python3
"""T0020: explicit Luca bound.  For a nontrivial positive 3x+1 cycle of length u (odd steps) with c runs of the
letter 1, Theorem L gives u <= K_c * log2(1 + 2c e^{2Lam}/(e^Lam - 1)) + Lam/((2-alpha) ln 2).
(i)  unconditional (own minimum bound x_min >= 2^34, T0015 minbound): Lam >= Lam_min(u) = min_n (n ln2 - u ln3 > 0),
     computed exactly from the Stern-Brocot records; reports the least c compatible with u (u < 10^36).
(ii) Rhin type (Lagarias math/0512006 Lemma 2.2(1), as used in T0015): 1/Lam <= 1092.3 n^{13.3}, n <= 2u.
Usage: python3 luca20.py"""
import mpmath as mp
mp.mp.dps = 150
ln2, ln3 = mp.log(2), mp.log(3); AL = ln3/ln2
X = mp.mpf(2)**34
def K(c): return (AL**c - 1)/((AL - 1)*(2 - AL))
def B(c, lam): return K(c)*mp.log(1 + 2*c*mp.exp(2*lam)/mp.expm1(lam), 2) + lam/((2 - AL)*ln2)
def lam_min(u):   # exact min over n of n ln2 - u ln3 > 0 for this u (n = ceil(u alpha))
    n = int(mp.ceil(u*AL)); return n*ln2 - u*ln3
REC = []
p, q, r, s = 1, 1, 2, 1
while s <= 10**37:
    a, b = p + r, q + s
    if a*ln2 > b*ln3: r, s = a, b; REC.append((r, s))
    else: p, q = a, b
def lam_lower(u):  # Lam >= Lam_k for every u' <= u (records)
    best = None
    for n, uu in REC:
        if uu > u: break
        best = n*ln2 - uu*ln3
    return best
def cmin_uncond(u):
    lam = lam_lower(u)
    # least c with Lam_max(c) > lam (Lam_max increasing in c): smaller c leave no admissible n for any u' <= u
    lo = int(mp.floor((1 - mp.exp(-lam))*X/2))
    c = max(1, lo - 2)
    while not (-mp.log(1 - mp.mpf(2*c)/X) >= lam): c += 1
    while c <= u // 2:
        lammax = -mp.log(1 - mp.mpf(2*c)/X)
        if B(c, lam) + lammax/((2 - AL)*ln2) >= u: return c
        c += 1
    return 'no cycle'
def cmin_rhin(u):
    lam = 1/(mp.mpf('1092.3')*(2*mp.mpf(u))**mp.mpf('13.3'))
    for c in range(1, 8000):
        if B(c, lam) + 1 >= u: return c
    return None
print("u          c >= (uncond., x_min >= 2^34, Farey)   c >= (Rhin/Lagarias 2.2(1))   log_alpha(u)")
for e in [6, 8, 9, 10, 12, 15, 20, 25, 30, 35]:
    u = 10**e
    print(f"10^{e:<3d}     {str(cmin_uncond(u)):>6}                              {str(cmin_rhin(u)):>6}                  {float(mp.log(u)/mp.log(AL)):.1f}")
for e in [50, 100, 1000]:
    u = mp.mpf(10)**e
    print(f"10^{e:<4d}    {'-':>6}                              {str(cmin_rhin(u)):>6}                  {float(mp.log(u)/mp.log(AL)):.1f}")
