#!/usr/bin/env python3
"""
e_kontrola_overeni.py -- nezavisla kontrola tvrzeni zpravy lit-obory (oponent).

Vse presnou celociselnou aritmetikou (Python int, Fraction), krome Monte Carlo v casti F
(tam float, jen jako odhad; seed pevny).

A. Nezavisla hruba sila cyklu T_d (cisty Python, jina logika nez b_kalibrace.py):
   pro liche n <= B(d,K) iteruj nejvys K kroku, zaznamenej navrat do n, kdyz n je minimum
   navstivenych hodnot.  Porovnej s b_kalibrace.py pro vybrana d.
B. Tvrzeni 1 (README, oddil 1) doslovne: "kladne n s paritnim slovem w je cyklicke, prave kdyz
   |D| deli S(w) a sign D = d" -- protipriklad.
C. "Slovnik" z oddilu 2.3: mapy d s vynucenymi cykly ve dvou ruznych bodech (u >= 1).
D. Pillai: uplny vycet c = 2^k - 3^u, |c| <= 10^4 (skript a_pillai bere jen u blizko primky,
   pro mala k vynecha body daleko od primky).
E. Zaklad 3/2 s ciframi {-1,0,1}: zapis cisla 1 nekonci.
F. Ocas modelu na strane D > 0 mimo pas |D| <= 3^u - 2^u (d_chvost.py ho vynechava,
   b_kalibrace.py pro 20 < k <= 40 hlasi jen horni odhad).  Presne pro k <= 20 (kontrola MC),
   Monte Carlo pro 21 <= k <= KMC.
G. Rozklad D(27,17).
"""
import math, random, sys
from math import gcd, comb, log, log2
from fractions import Fraction

K = 40
LN2, LN3 = log(2), log(3)

def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2

def bound_B(d, K=K):
    B = 1.0
    for k in range(1, K + 1):
        for u in range(1, k + 1):
            lam = k * LN2 - u * LN3
            if d > 0 and lam > 0:
                B = max(B, u * d / (3 * lam))
            if d < 0 and lam < 0:
                B = max(B, abs(d) * (u + abs(lam)) / (3 * abs(lam)))
    return int(B) + 2

def cycles_bruteforce(d, K=K):
    out = []
    for n in range(1, bound_B(d, K) + 1, 2):
        x, u, ok = n, 0, True
        for step in range(1, K + 1):
            if x % 2:
                u += 1
            x = T(x, d)
            if x == n:
                out.append((n, step, u))
                break
            if x < n:      # n neni minimum -> neni to nejmensi clen
                break
    return sorted(out)

print("## A. nezavisla hruba sila (k <= 40)")
expected = {
    1: [(1, 2, 1)],
    -1: [(1, 1, 1), (5, 3, 2), (17, 11, 7)],
    5: [(1, 3, 1), (5, 2, 1), (19, 5, 3), (23, 5, 3), (187, 27, 17), (347, 27, 17)],
    -5: [(5, 1, 1), (25, 3, 2), (85, 11, 7)],
    13: [(1, 4, 1), (13, 2, 1), (131, 24, 15), (211, 8, 5), (227, 8, 5), (251, 8, 5),
         (259, 8, 5), (283, 8, 5), (287, 8, 5), (319, 8, 5)],
}
for d, exp in expected.items():
    got = cycles_bruteforce(d)
    print(f"  d = {d:4d}: {got}  shoda s b_kalibrace: {got == exp}")

print("\n## B. Tvrzeni 1 doslova")
d, w = 1, "10"
k, u = len(w), w.count("1")
D = 2 ** k - 3 ** u
S = sum(3 ** (u - 1 - i) * 2 ** a for i, a in enumerate([j for j, c in enumerate(w) if c == "1"]))
n = 5
par = []
x = n
for _ in range(k):
    par.append(str(x % 2)); x = T(x, d)
print(f"  w = {w}: D = {D}, S = {S}, |D| deli S: {S % abs(D) == 0}, sign D = d: {D > 0}")
print(f"  n = {n}: paritni slovo prvnich {k} kroku = {''.join(par)}, T^{k}(n) = {x}  -> cyklicke: {x == n}")
print("  (spravne zneni: existuje kladny cyklus se slovem w, prave kdyz ...; pak n = S/|D|)")

print("\n## C. Mapy s vynucenymi cykly (|D| deli d, sign D = d, u >= 1, k <= 60) v >= 2 ruznych bodech")
multi = []
for dd in [s * m for s in (1, -1) for m in range(1, 98, 2) if m % 3]:
    pts = [(k, u) for k in range(1, 61) for u in range(1, k + 1)
           if (2 ** k - 3 ** u) != 0 and dd % (2 ** k - 3 ** u) == 0 and ((2 ** k - 3 ** u) > 0) == (dd > 0)]
    if len(pts) >= 2:
        multi.append((dd, pts))
print(f"  pocet takovych d (|d| <= 97): {len(multi)}")
for dd, pts in multi[:12]:
    print(f"    d = {dd:4d}: {pts}")
print("  -> tvrzeni 'presne d = -1, 5, 13' plati jen pro body s D = d (rovnost), ne pro |D| | d.")
exact2 = []
for dd in range(-97, 98):
    if dd == 0:
        continue
    pts = [(k, u) for k in range(1, 61) for u in range(1, k + 1) if 2 ** k - 3 ** u == dd]
    if len(pts) >= 2:
        exact2.append((dd, pts))
print("  d s >= 2 body, kde D = d presne:", exact2)

print("\n## D. Pillai: uplny vycet c = 2^k - 3^u, |c| <= 10^4, 0 <= k <= 4000")
CMAX = 10 ** 4
sol = {}
for k in range(0, 4001):
    p2 = 2 ** k
    if p2 <= 3 * CMAX:
        us = range(0, 12)          # vsechna u s 3^u <= 2^k + 10^4
    else:
        u0 = int(k / log2(3))
        us = range(max(0, u0 - 2), u0 + 3)
    for u in us:
        c = p2 - 3 ** u
        if abs(c) <= CMAX:
            sol.setdefault(c, []).append((k, u))
multi = {c: v for c, v in sol.items() if len(v) > 1}
print("  c s vice resenimi:", dict(sorted(multi.items())))
# kolik dvojic skript a_pillai vynechal
miss = 0
for c, v in sol.items():
    for (k, u) in v:
        u0 = int(k / log2(3))
        if not (max(0, u0 - 2) <= u <= u0 + 2):
            miss += 1
print(f"  dvojic (k,u) s |c| <= 10^4, ktere a_pillai_intervaly.py neprohledal: {miss}")

print("\n## E. Zaklad 3/2 s ciframi {-1,0,1}")
def rep_bal(n, maxlen=30):
    s = []
    while n != 0 and len(s) < maxlen:
        a = (2 * n) % 3
        if a == 2:
            a = -1
        s.append(a)
        n = (2 * n - a) // 3
    return s[::-1], n
for n in (1, -1, 5, 7):
    digs, rest = rep_bal(n)
    print(f"  n = {n}: po 30 cifrach zbytek {rest} ({'nekonci' if rest != 0 else 'konci'}), cifry {digs[-8:]}")

print("\n## F. Model na strane D > 0 (d = +1): co je mimo pas |D| <= 3^u - 2^u")
def S_and_rot_min_exact(word_bits, k):
    # word_bits: list 0/1 delky k; vrat min S pres rotace
    best = None
    for r in range(k):
        w = word_bits[r:] + word_bits[:r]
        S = 0
        for b_ in w:
            pass
        S, cnt = 0, 0
        # S = sum 3^(u-1-i) 2^(a_i): Horner zleva doprava
        for j, b_ in enumerate(w):
            if b_:
                S = 3 * S + (1 << j)
        best = S if best is None else min(best, S)
    return best

def frac_all_rot_ge(k, u, D, nsamp, rng):
    """MC: podil slov (k,u), jejichz racionalni cyklus x_j = S_j/D ma vsechny cleny >= 1"""
    hit = 0
    for _ in range(nsamp):
        pos = sorted(rng.sample(range(k), u))
        bits = [0] * k
        for p in pos:
            bits[p] = 1
        # x0 = S/D presne jako Fraction je drahe; pouzij presny int S a porovnani S_j >= D
        S = 0
        for j in range(k):
            if bits[j]:
                S = 3 * S + (1 << j)
        # rotace: n_{j+1} = T(n_j) pro racionalni n = S/D: S_{j+1} = S_j/2 (sude) nebo (3S_j + D)/2
        # (rovnost plati pro racionalni bod: x -> x/2, x -> (3x+1)/2, x = S/D)
        ok = True
        Sj = S
        for j in range(k):
            if Sj < D:
                ok = False; break
            if bits[j]:
                Sj = (3 * Sj + D)       # krat 2 (bez deleni)
            # deleni 2 provadime jako zlomek: drzime citatel pri jmenovateli 2^(j+1)
            # -> misto toho pracujeme s Fraction
            break
        if ok:
            x = Fraction(S, D)
            for j in range(k):
                if x < 1:
                    ok = False; break
                x = (3 * x + 1) / 2 if bits[j] else x / 2
            if ok and x != Fraction(S, D):
                raise AssertionError("racionalni bod neni periodicky")
        hit += ok
    return hit / nsamp

def lyndon(k, u):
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
    g = gcd(k, u)
    return sum(mob(j) * comb(k // j, u // j) for j in range(1, g + 1) if g % j == 0) // k

KMC = int(sys.argv[1]) if len(sys.argv) > 1 else 100
NS = int(sys.argv[2]) if len(sys.argv) > 2 else 4000
rng = random.Random(12345)
E_in, E_out, E_out_ub = {}, {}, {}
for k in range(21, KMC + 1):
    ein = eout = eub = 0.0
    for u in range((k + 1) // 2, k + 1):
        D = 2 ** k - 3 ** u
        if D <= 0:
            continue
        if D == 1:
            continue
        L = lyndon(k, u)
        if 3 ** u - 2 ** u >= D:
            ein += L / D          # v pasu: kazde slovo ma S >= D
        else:
            Smax = 2 ** (k - u) * (3 ** u - 2 ** u)
            if Smax < D:
                continue
            eub += L / D
            if L / D < 1e-7:      # zanedbatelne i jako horni odhad
                continue
            f = frac_all_rot_ge(k, u, D, NS, rng)
            eout += f * L / D
    E_in[k], E_out[k], E_out_ub[k] = ein, eout, eub
def s(dct, a, b):
    return sum(v for kk, v in dct.items() if a <= kk <= b)
print(f"  (MC: {NS} slov na bod, seed 12345; k=2u slova (10)^m maji x = 1 a pocitaji se)")
print(f"  21 <= k <= 40 : v pasu {s(E_in,21,40):.4f}, mimo pas MC {s(E_out,21,40):.4f}, mimo pas horni odhad {s(E_out_ub,21,40):.4f}")
print(f"  41 <= k <= {KMC}: v pasu {s(E_in,41,KMC):.4f}, mimo pas MC {s(E_out,41,KMC):.4f}, mimo pas horni odhad {s(E_out_ub,41,KMC):.4f}")
for k in range(21, KMC + 1):
    if E_out[k] > 2e-3:
        print(f"     k = {k}: mimo pas MC {E_out[k]:.4f}")

print("\n## G. Rozklad D(27,17)")
D = 2 ** 27 - 3 ** 17
f, m, p = [], D, 2
while p * p <= m:
    while m % p == 0:
        f.append(p); m //= p
    p += 1
if m > 1:
    f.append(m)
print(f"  D = {D} = {' * '.join(map(str, f))}")
