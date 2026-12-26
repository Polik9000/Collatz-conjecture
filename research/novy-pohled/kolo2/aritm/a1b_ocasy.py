"""Ocasy heuristickych souctu z a1_pocty.py pro k > 36.

E_+ = sum_{D>0} A(k,u) P(k,u)/|D|,  E_- = sum_{D<0} P(k,u)/|D|  (bez |D|=1).

- Cast "auto" (|D| <= 3^u - 2^u, tedy A = 1): presne (Python int, logaritmy),
  k do KMAX.
- Cast D>0 s 0 < A < 1 (k/2 < u, |D| > 3^u - 2^u): A odhadnuto Monte Carlo.
  Racionalni cyklus slova w je pritahujici (3^u < 2^k), takze ho najdeme
  iteraci realne mapy x -> T_w(x) z libovolneho startu; pak min >= 1 ?
Vystup: a1b_vystup.txt
"""
import numpy as np
from math import comb, log, exp, lgamma
from spolecne import primitive_necklaces

KMAX = 3000
KMC = 160
NMC = 3000
rng = np.random.default_rng(2024)
out = open("a1b_vystup.txt", "w")


def P(*a):
    print(*a)
    print(*a, file=out)
    out.flush()


def ratio(k, u):
    """P(k,u)/|D| jako float (pres logaritmy u velkych cisel)."""
    D = 2 ** k - 3 ** u
    if k <= 200:
        return primitive_necklaces(k, u) / abs(D)
    # pro velka k: P ~ C(k,u)/k (oprava za neprimitivni je zanedbatelna)
    lg = lgamma(k + 1) - lgamma(u + 1) - lgamma(k - u + 1) - log(k)
    return exp(lg - (len(str(abs(D))) - 1) * log(10) - log(float(str(abs(D))[:15]) / 10 ** 14))


def mc_admissible(k, u, N):
    """Podil slov (k,u), jejichz pritahujici racionalni cyklus ma min >= 1."""
    idx = np.argsort(rng.random((N, k)), axis=1)[:, :u]
    bits = np.zeros((N, k), dtype=bool)
    np.put_along_axis(bits, idx, True, axis=1)
    x = np.ones(N)
    lam = 3.0 ** u / 2.0 ** k
    periods = int(60 / max(1e-9, -np.log(lam))) + 3
    for _ in range(periods):
        for j in range(k):
            x = np.where(bits[:, j], (3 * x + 1) / 2, x / 2)
    mn = x.copy()
    for j in range(k):
        x = np.where(bits[:, j], (3 * x + 1) / 2, x / 2)
        mn = np.minimum(mn, x)
    return float((mn >= 1 - 1e-9).mean())


# kontrola MC proti presnym hodnotam z a1 (k <= 24)
P("Kontrola MC proti presnemu vyctu: (k,u) A_presne A_MC")
from spolecne import all_words, rotations_S
for (k, u) in [(9, 5), (11, 6), (13, 7), (16, 9), (18, 10), (20, 11)]:
    D = 2 ** k - 3 ** u
    W = all_words(k, u)
    R = rotations_S(k, u, W)
    A_ex = float((R.min(axis=0) >= D).mean())
    P(f"  ({k},{u})  {A_ex:.4f}  {mc_admissible(k, u, NMC):.4f}")

tot_auto = {+1: 0.0, -1: 0.0}
tot_part = 0.0
per_k = []
for k in range(1, KMAX + 1):
    a_p = a_m = part = 0.0
    ucrit = int(k * log(2) / log(3))  # nejvetsi u s 3^u < 2^k
    for u in range(max(1, ucrit - 3), min(k, ucrit + 4) + 1):
        D = 2 ** k - 3 ** u
        if abs(D) == 1:
            continue
        if D < 0:
            a_m += ratio(k, u)
        elif D <= 3 ** u - 2 ** u:
            a_p += ratio(k, u)
        elif 36 < k <= KMC and 2 * u > k:
            part += mc_admissible(k, u, NMC) * ratio(k, u)
    # D < 0 daleko od primky: A = 1, ale |D| ~ 3^u obrovske -- pricti presne pro k <= 200
    if k <= 200:
        for u in range(ucrit + 5, k + 1):
            a_m += primitive_necklaces(k, u) / (3 ** u - 2 ** k)
    # D > 0, auto cast dal od primky (u < ucrit-3) a castecne pripustna cast
    if 36 < k <= KMC:
        for u in range(k // 2 + 1, max(1, ucrit - 3)):
            D = 2 ** k - 3 ** u
            r = primitive_necklaces(k, u) / D
            if D <= 3 ** u - 2 ** u:
                a_p += r
            else:
                A = mc_admissible(k, u, NMC)
                part += A * r
    tot_auto[+1] += a_p
    tot_auto[-1] += a_m
    tot_part += part
    per_k.append((k, a_p, part, a_m))

P("")
P("k v (36, KMC]: soucet castecne pripustne casti D>0 (MC) = %.4f" % tot_part)
P("")
P("Prispevky po k (vyber): k  auto(+)  castecne(+)  (-)")
for (k, a, b, c) in per_k:
    if 36 < k <= 160 and (k % 8 == 0 or a + b + c > 0.005) or k in (306, 485, 665, 1054, 1539, 2593):
        P(f"  {k:5d}  {a:.3e}  {b:.3e}  {c:.3e}")

s_p_36 = sum(a + b for (k, a, b, c) in per_k if k > 36)
s_m_36 = sum(c for (k, a, b, c) in per_k if k > 36)
P("")
P(f"Ocas k > 36 (do {KMAX}, castecna cast do {KMC}):  E_+ ocas = {s_p_36:.4f},  E_- ocas = {s_m_36:.4f}")
