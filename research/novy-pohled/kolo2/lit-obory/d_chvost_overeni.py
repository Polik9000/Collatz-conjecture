#!/usr/bin/env python3
"""
d_chvost_overeni.py -- oprava d_chvost.py (oponent, kolo 2).

d_chvost.py pocita ocas modelu (41 <= k <= 3000) jen v "pasu" |D| <= 3^u - 2^u a jen pro
u0-3 <= u <= u0+3.  Pro d = -1 je to uplne (kazde D < 0 lezi v pasu a body dal od primky jsou
zanedbatelne).  Pro d = +1 ale vynechava body mimo pas (D > 0, k/2 <= u, 3^u - 2^u < D),
kde jen cast slov ma vsechny rotace S >= D.  Vysledek d_chvost.py je pro d = +1 jen DOLNI odhad.

Tady:
 1. pas pro obe znamenka znovu, ale pres VSECHNA u (kontrola, ze u0+-3 staci),
 2. pro d = +1 mimo pas Monte Carlo pro 41 <= k <= KMC (u < k/2 je presne 0, Veta v OVERENI.md),
    presnou celociselnou rekurenci S_{j+1} = S_j/2 nebo (3 S_j + D)/2.
Spusteni: nice python3 d_chvost_overeni.py [KMAX=3000] [KMC=150] [NS=600]
"""
import sys, math, random
from math import gcd, comb, log2

KMIN = 41
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 3000
KMC = int(sys.argv[2]) if len(sys.argv) > 2 else 150
NS = int(sys.argv[3]) if len(sys.argv) > 3 else 600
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


# 1. pas pres vsechna u (s orezem: prispevky < 1e-15 na bod ignoruji jen u vypisu)
E = {1: 0.0, -1: 0.0}
Efar = {1: 0.0, -1: 0.0}
for k in range(KMIN, KMAX + 1):
    u0 = int(k / L23)
    p2 = 2 ** k
    # D < 0: u > k/L23; prispevek klesa velmi rychle, staci u <= u0 + 60
    # D > 0: v pasu musi byt 3^u - 2^u >= D, tedy u blizko primky
    for u in range(max(1, u0 - 60), min(k, u0 + 60) + 1):
        D = p2 - 3 ** u
        if abs(D) > 3 ** u - 2 ** u:
            continue
        s = 1 if D > 0 else -1
        e = lyndon(k, u) / abs(D)
        E[s] += e
        if not (u0 - 3 <= u <= u0 + 3):
            Efar[s] += e
print(f"## 1. Pas |D| <= 3^u - 2^u, {KMIN} <= k <= {KMAX}, vsechna u v [u0-60, u0+60]")
for s in (1, -1):
    print(f"   d = {s:+d}: E_pas = {E[s]:.5f}  (z toho mimo u0+-3: {Efar[s]:.2e})")

# 2. d = +1 mimo pas
rng = random.Random(4242)
Eoff, var = 0.0, 0.0
perk = []
for k in range(KMIN, KMC + 1):
    ek = 0.0
    for u in range((k + 1) // 2, k + 1):
        D = 2 ** k - 3 ** u
        if D <= 1:
            break
        if 3 ** u - 2 ** u >= D:
            continue          # pas, uz zapocteno
        L = lyndon(k, u)
        w = L / D
        if w < 1e-9:
            continue
        hit = 0
        for _ in range(NS):
            pos = rng.sample(range(k), u)
            bits = [0] * k
            for p in pos:
                bits[p] = 1
            S = 0
            for j, b in enumerate(bits):
                if b:
                    S = 3 * S + (1 << j)
            ok = S >= D
            if ok:
                for b in bits:
                    S = (3 * S + D) >> 1 if b else S >> 1
                    if S < D:
                        ok = False
                        break
            hit += ok
        pr = hit / NS
        ek += pr * w
        var += w * w * pr * (1 - pr) / NS
    Eoff += ek
    perk.append((k, ek))
print(f"\n## 2. d = +1 mimo pas, Monte Carlo ({NS} slov na bod), {KMIN} <= k <= {KMC}")
print(f"   E_mimo_pas = {Eoff:.5f} +- {math.sqrt(var):.5f}")
for a, b in ((41, 60), (61, 90), (91, 120), (121, KMC)):
    if a <= KMC:
        print(f"   k v [{a},{min(b, KMC)}]: {sum(e for k, e in perk if a <= k <= b):.5f}")
print(f"   => ocas pro d = +1 (41 <= k <= {KMAX}) je asi {E[1]:.4f} (pas) + {Eoff:.4f} (mimo pas, k <= {KMC}) + zbytek k > {KMC}")
