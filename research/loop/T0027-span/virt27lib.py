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
al = log(3) / log(2)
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
