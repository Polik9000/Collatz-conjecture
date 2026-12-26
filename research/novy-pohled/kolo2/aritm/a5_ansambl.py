"""Kalibrace heuristiky na souboru map 3x+d (d <= DMAX, nesoudelne s 6).

Pro kazde (k,u), k <= K, a kazdy delitel d | |D| (d <= DMAX) spocteme PRESNE
pocet primitivnich cyklu mapy 3x+d tvaru (k,u):
  - D > 0: kladne cykly 3x+d,
  - D < 0: zaporne cykly 3x+d (= kladne cykly 3x-d).
(Primitivni cyklus 3x+d tvaru (k,u) vyzaduje d | D; n = d S/D cele a nesoudelne s d.)
Pocitame pres meet-in-the-middle (count_divisible) a Mobiovu inverzi.

Heuristika: E(k,u,d) = A_d(k,u) * P(k,u) * phi(d)/|D|,
  P = pocet primitivnich nahrdelniku, A_d = podil slov s min_j d*S_j/|D| >= 1
  (na strane D<0 je A_d = 1 vzdy).
"Vynucene" pripady |D| = d (modul 1) vykazujeme zvlast.

Otazka: je pomer pozorovano/ocekavano systematicky jiny na strane D>0 nez D<0?
Vystup: a5_vystup.txt
"""
import sys
import time
from math import comb, gcd, sqrt
import numpy as np
from sympy import factorint, totient, divisors as sdivisors
from spolecne import (count_divisible, primitive_necklaces, rotations_S,
                      random_words, all_words, mobius)

K = int(sys.argv[1]) if len(sys.argv) > 1 else 30
DMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 1000
NMC = 4000
rng = np.random.default_rng(777)
out = open("a5_vystup.txt", "w")


def P(*a):
    print(*a)
    print(*a, file=out)
    out.flush()


def rad_divisors(d):
    ps = list(factorint(d).keys())
    res = [1]
    for p in ps:
        res += [r * p for r in res]
    return res


minS_cache = {}


def min_rot_S(k, u):
    """seradene pole min_j S(rot_j w) pro vsechna slova (nebo vzorek)."""
    if (k, u) in minS_cache:
        return minS_cache[(k, u)]
    if comb(k, u) <= 200000:
        W = all_words(k, u)
    else:
        W = random_words(k, u, NMC, rng)
    R = rotations_S(k, u, W)
    arr = np.sort(R.min(axis=0))
    minS_cache[(k, u)] = arr
    return arr


def admissible(k, u, D, d):
    if D < 0:
        return 1.0
    thr = D / d  # potrebujeme S_j >= D/d
    if 3 ** u - 2 ** u >= thr:
        return 1.0
    if 2 * u * 1.0 < k * 0.0:  # (zadna obecna veta pro d > 1, pocitame)
        return 0.0
    arr = min_rot_S(k, u)
    return float(len(arr) - np.searchsorted(arr, thr, side="left")) / len(arr)


t0 = time.time()
Nw = {}     # (k,u,d) -> pocet slov s n celym a nesoudelnym s d
Pc = {}     # (k,u,d) -> pocet primitivnich cyklu presne tvaru (k,u)
Ex = {}     # (k,u,d) -> ocekavani
for k in range(1, K + 1):
    for u in range(1, k + 1):
        D = 2 ** k - 3 ** u
        m = abs(D)
        ds = [d for d in sdivisors(m) if d <= DMAX]
        Pn = primitive_necklaces(k, u)
        for d in ds:
            M = m // d
            tot = 0
            for e in rad_divisors(d):
                tot += mobius(e) * count_divisible(k, u, M * e)
            Nw[(k, u, d)] = tot
            # odecti neprimitivni slova (mocniny kratsich)
            rest = tot
            g = gcd(k, u)
            for f in sdivisors(g):
                if f == 1:
                    continue
                rest -= (k // f) * Pc.get((k // f, u // f, d), 0)
            assert rest % k == 0, (k, u, d, rest)
            Pc[(k, u, d)] = rest // k
            A = admissible(k, u, D, d)
            Ex[(k, u, d)] = A * Pn * int(totient(d)) / m
    if k % 5 == 0:
        print(f"  k={k} hotovo, {time.time()-t0:.0f}s", file=sys.stderr)

# kontrola d = 1: jen zname cykly
known = {(2, 1, 1): 1, (1, 1, 1): 1, (3, 2, 1): 1, (11, 7, 1): 1}
bad = [(key, v) for key, v in Pc.items() if key[2] == 1 and v != known.get(key, 0)]
P(f"# K = {K}, DMAX = {DMAX}")
P(f"Kontrola d = 1 (jen cykly (2,1); (1,1),(3,2),(11,7)): odchylky {bad}")

# kontrola hrubou silou pro nekolik d
P("")
P("Kontrola hrubou silou (starty |n| <= 30000, cykly s k <= K):")


def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2


def brute_cycles(d, sign, N=30000):
    found = {}
    for n0 in range(1, N + 1):
        x = sign * n0
        seen = set()
        steps = 0
        while x not in seen and abs(x) < 10 ** 15 and steps < 5000:
            seen.add(x)
            x = T(x, d)
            steps += 1
        if x not in seen:
            continue
        c = [x]
        y = T(x, d)
        while y != x:
            c.append(y)
            y = T(y, d)
        if min(abs(z) for z in c) == 0:
            continue
        if not all((z > 0) == (sign > 0) for z in c):
            continue  # cyklus na druhe strane (napr. -1 -> 1 u 3x+5)
        if gcd(min(abs(z) for z in c), d) != 1:
            continue
        key = min(c, key=abs)
        kk, uu = len(c), sum(1 for z in c if z % 2)
        found[key] = (kk, uu)
    return found


for d in (5, 7, 11, 13, 17, 19, 23, 25, 29, 31, 35, 37, 41, 43, 47):
    for sign, s in ((1, +1), (-1, -1)):
        bf = brute_cycles(d, sign)
        bf_k = sorted(v for v in bf.values() if v[0] <= K)
        ours = []
        for (k, u, dd), v in Pc.items():
            if dd == d and v > 0 and ((2 ** k - 3 ** u > 0) == (sign > 0)):
                ours += [(k, u)] * v
        ours.sort()
        flag = "OK" if bf_k == ours else "LISI SE"
        P(f"  d={d:3d} {'kladne' if sign > 0 else 'zaporne'}: hrubou silou {bf_k}, "
          f"nase {ours} -> {flag}")

# souhrny
P("")
P("Souhrn pres vsechna d <= DMAX (nesoudelna s 6), cykly s k <= K:")
for side, name in ((1, "D>0 (kladne cykly 3x+d)"), (-1, "D<0 (zaporne cykly 3x+d)")):
    for forced in (True, False):
        obs = exp = 0.0
        cnt = 0
        for (k, u, d), v in Pc.items():
            D = 2 ** k - 3 ** u
            if (D > 0) != (side > 0):
                continue
            if (abs(D) == d) != forced:
                continue
            obs += v
            exp += Ex[(k, u, d)]
            cnt += 1
        P(f"  {name}, {'vynucene |D|=d' if forced else 'nevynucene |D|>d'}: "
          f"pozorovano {obs:.0f}, ocekavano {exp:.2f}, pomer {obs / exp if exp else float('nan'):.3f}, "
          f"(pocet trojic (k,u,d) {cnt})")

# rozdeleni podle velikosti modulu M = |D|/d
P("")
P("Nevynucene podle modulu M = |D|/d:  M-interval  D>0: obs/exp   D<0: obs/exp")
bins = [(2, 10), (11, 100), (101, 1000), (1001, 10 ** 4), (10 ** 4 + 1, 10 ** 6), (10 ** 6 + 1, 10 ** 30)]
for lo, hi in bins:
    r = []
    for side in (1, -1):
        obs = exp = 0.0
        for (k, u, d), v in Pc.items():
            D = 2 ** k - 3 ** u
            if (D > 0) != (side > 0):
                continue
            M = abs(D) // d
            if lo <= M <= hi:
                obs += v
                exp += Ex[(k, u, d)]
        r.append(f"{obs:5.0f}/{exp:8.2f}")
    P(f"  [{lo}, {hi}]   {r[0]}   {r[1]}")

# po d: nejvice odchylne
P("")
P("Po jednotlivych d (jen d s ocekavanim >= 0.5 na nektere strane), nevynucene:")
P("  d   D>0 obs  exp    D<0 obs  exp")
dsall = sorted(set(key[2] for key in Pc))
tot_rows = []
for d in dsall:
    o = {1: 0, -1: 0}
    e = {1: 0.0, -1: 0.0}
    for (k, u, dd), v in Pc.items():
        if dd != d:
            continue
        D = 2 ** k - 3 ** u
        if abs(D) == d:
            continue
        s = 1 if D > 0 else -1
        o[s] += v
        e[s] += Ex[(k, u, dd)]
    tot_rows.append((d, o[1], e[1], o[-1], e[-1]))
    if max(e[1], e[-1]) >= 0.5:
        P(f"  {d:4d}   {o[1]:4d} {e[1]:6.2f}    {o[-1]:4d} {e[-1]:6.2f}")

# test znamenka: pro kazde d rozdil (obs - exp) na strane + minus strane -
diff = np.array([(r[1] - r[2]) - (r[3] - r[4]) for r in tot_rows])
var = np.array([r[2] + r[4] for r in tot_rows])
z = diff.sum() / sqrt(var.sum()) if var.sum() > 0 else float("nan")
P("")
P(f"Soucet pres d [(obs-exp)_+ - (obs-exp)_-] = {diff.sum():.2f}, "
  f"Poissonovsky rozptyl {var.sum():.2f}, z-skore {z:.2f}")
P(f"cas {time.time()-t0:.0f}s")

# rozdeleni D>0 podle pripustnosti A (A = 1: blizko primky; A < 1: daleko)
P("")
P("Nevynucene, podle A_d (pripustnost) a strany:")
Acache = {}
for (k, u, d), v in Pc.items():
    D = 2 ** k - 3 ** u
    if abs(D) == d:
        continue
    Acache[(k, u, d)] = admissible(k, u, D, d)
for side in (1, -1):
    for lo, hi, lab in ((1.0, 1.0, "A = 1"), (0.2, 0.999999, "0.2 <= A < 1"), (0.0, 0.199999, "A < 0.2")):
        obs = exp = 0.0
        for key, v in Pc.items():
            if key not in Acache:
                continue
            k, u, d = key
            D = 2 ** k - 3 ** u
            if (D > 0) != (side > 0):
                continue
            if lo <= Acache[key] <= hi:
                obs += v
                exp += Ex[key]
        P(f"  {'D>0' if side > 0 else 'D<0'} {lab:14s}: obs {obs:6.0f}  exp {exp:8.2f}  pomer {obs / exp if exp else float('nan'):.3f}")

# podle vzdalenosti od primky: lambda = 3^u/2^k (multiplikator)
P("")
P("Nevynucene, podle |log multiplikatoru| = |u ln3 - k ln2|:")
import math
for lo, hi in ((0, 0.1), (0.1, 0.3), (0.3, 0.7), (0.7, 1.5), (1.5, 100)):
    r = []
    for side in (1, -1):
        obs = exp = 0.0
        for key, v in Pc.items():
            k, u, d = key
            D = 2 ** k - 3 ** u
            if abs(D) == d or (D > 0) != (side > 0):
                continue
            dl = abs(u * math.log(3) - k * math.log(2))
            if lo <= dl < hi:
                obs += v
                exp += Ex[key]
        r.append(f"{obs:6.0f}/{exp:8.2f}")
    P(f"  [{lo}, {hi})  D>0: {r[0]}   D<0: {r[1]}")

# daleko od primky (|log mult| >= 0.7), D>0: podle velikosti d a podle k
P("")
P("D>0, |u ln3 - k ln2| >= 0.7, nevynucene: podle d a podle k")
for lo, hi in ((5, 99), (100, 999), (1000, 3000)):
    obs = exp = 0.0
    for key, v in Pc.items():
        k, u, d = key
        D = 2 ** k - 3 ** u
        if D <= 0 or abs(D) == d or not (lo <= d <= hi):
            continue
        if abs(u * math.log(3) - k * math.log(2)) >= 0.7:
            obs += v
            exp += Ex[key]
    P(f"  d v [{lo},{hi}]: obs {obs:.0f}  exp {exp:.2f}  pomer {obs / exp if exp else float('nan'):.3f}")
for lo, hi in ((1, 12), (13, 20), (21, 26), (27, 32)):
    obs = exp = 0.0
    for key, v in Pc.items():
        k, u, d = key
        D = 2 ** k - 3 ** u
        if D <= 0 or abs(D) == d or not (lo <= k <= hi):
            continue
        if abs(u * math.log(3) - k * math.log(2)) >= 0.7:
            obs += v
            exp += Ex[key]
    P(f"  k v [{lo},{hi}]: obs {obs:.0f}  exp {exp:.2f}  pomer {obs / exp if exp else float('nan'):.3f}")
