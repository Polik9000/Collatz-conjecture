#!/usr/bin/env python3
"""
d_chvost.py -- ocekavany pocet "nahodnych" cyklu T_{+1} a T_{-1} s delkou 41 <= k <= KMAX
v nahodnem modelu z b_kalibrace.py (jen pas u primky, kde 3^u - 2^u >= |D|, tedy kazde slovo
ma S >= |D|).  Presna celociselna aritmetika, podil se prevadi na float az na konci.
Ukazuje, ze prispevek dlouhych cyklu je maly a soustredeny u "kom" (sblizenych zlomku log2 3).
"""
from math import gcd, comb, log2
KMIN, KMAX = 41, 3000
L23 = log2(3)

def mob(n):
    r, p = 1, 2
    while p * p <= n:
        if n % p == 0:
            n //= p
            if n % p == 0:
                return 0
            r = -r
        p += 1
    return -r if n > 1 else r

def lyndon(k, u):
    g = gcd(k, u)
    return sum(mob(j) * comb(k // j, u // j) for j in range(1, g + 1) if g % j == 0) // k

E = {1: 0.0, -1: 0.0}
top = {1: [], -1: []}
for k in range(KMIN, KMAX + 1):
    u0 = int(k / L23)
    for u in range(u0 - 3, u0 + 4):
        if u < 1 or u > k:
            continue
        D = 2 ** k - 3 ** u
        if abs(D) > 3 ** u - 2 ** u:
            continue
        s = 1 if D > 0 else -1
        e = lyndon(k, u) / abs(D)
        E[s] += e
        top[s].append((e, k, u))
for s in (1, -1):
    top[s].sort(reverse=True)
    print(f"d = {s:+d}: E(41 <= k <= {KMAX}) = {E[s]:.5f}; nejvetsi prispevky (E, k, u, centy):")
    for e, k, u in top[s][:6]:
        print(f"     {e:.5f}  ({k},{u})  {1200*abs(k-u*L23):.3f} centu")
