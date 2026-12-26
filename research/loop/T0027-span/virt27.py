"""T0027 point 3: which integrality condition do the virtual cycles of T0025 (Theorem N construction) violate?
For each c: the rational cycle x_j = S_j / D (D = 2^n - 3^u). Reduced denominator q = D / gcd(S_0, D).
Checks: (a) q is coprime to 6, so every x_j is a 2-adic and a 3-adic integer: all 2-adic conditions
(2^{r+1} | x_s + 1, v2 structure) and all 3-adic congruences x_{j+1} 2^{a_j} = 3 x_j + 1 hold in Z_2 and Z_3;
(b) log2 q / log2 D (how much of D survives); (c) the smallest prime factors of q (trial division to 10^6).
Usage: python3 -I virt27.py C"""
import sys, math
sys.setrecursionlimit(10000)
from math import gcd
from mpmath import mp, mpf, log, floor
mp.dps = 50
C = int(sys.argv[1]); al = log(3) / log(2)
eta5 = 8 - 5 * al; eta41 = 65 - 41 * al; DLO = mpf("0.02"); DHI = DLO + eta41
zeta = [None, mpf(5)]; r = [None]
for j in range(1, 40):
    r.append(int(floor(zeta[j]))); zeta.append(zeta[j] + r[j] * (al - 1) - (2 - al))
def word_for(c):
    front = []
    for j in range(1, c + 1): front += [1] * r[j] + ([2] if j < c else [])
    uf, nf = len(front), sum(front); H = uf * al - nf
    D = int(floor(H / (2 - al))) - 275
    f = lambda D: (D * (2 - al) - H) % 1
    while not ((f(D) - DLO + eta5) % 1 < eta5): D += 5
    while not (DLO <= f(D) < DHI): D += 41
    t = int(floor(H - D * (2 - al) + f(D) + mpf("0.5")))
    return front + [3] * t + [2] * (D - t)
def small_primes(m, B=10 ** 6):
    out = []; p = 5
    while p < B and m > 1:
        if m % p == 0:
            e = 0
            while m % p == 0: m //= p; e += 1
            out.append((p, e))
        p += 2 if p % 6 == 5 else 4
    return out, m
print(" c      u   log2 D   log2 q   q/D bits   gcd(q,6)  small prime factors of q (< 1e6)")
for c in range(9, C + 1):
    w = word_for(c); u, n = len(w), sum(w); Dn = 2 ** n - 3 ** u
    S = 0; A = 0
    for a in w: S = 3 * S + 2 ** A; A += a
    g = gcd(S, Dn); q = Dn // g
    # 3-adic congruences hold identically: x_{j+1} 2^a = 3 x_j + 1 as rationals with denominator q, gcd(q,6) = 1
    sp, rest = small_primes(q) if q.bit_length() < 4000 else ([], q)
    print("%2d %6d %8.1f %8.1f %9.4f %8d   %s%s" % (c, u, math.log2(Dn), math.log2(q), math.log2(q) / math.log2(Dn), gcd(q, 6),
          sp[:6], " ..." if rest > 1 else ""))
# (d) spacing: do the virtual cycle values behave like distinct odd integers (pairwise distance >= 2)?
print()
print(" c      u   min |x_i - x_j| (sorted neighbours)   #{x_j <= 2^10}   #{x_j <= 2^20}")
from fractions import Fraction
for c in range(9, min(C, 13) + 1):
    w = word_for(c); u, n = len(w), sum(w); Dn = 2 ** n - 3 ** u
    S = 0; A = 0
    for a in w: S = 3 * S + 2 ** A; A += a
    Nn = S; nums = []
    for a in w: nums.append(Nn); Nn = (3 * Nn + Dn) >> a
    nums.sort()
    gap = min(nums[i + 1] - nums[i] for i in range(u - 1))   # numerators over the common denominator Dn
    print("%2d %6d %22.4f %22d %16d" % (c, u, gap / Dn, sum(1 for m in nums if m <= (1 << 10) * Dn), sum(1 for m in nums if m <= (1 << 20) * Dn)))
