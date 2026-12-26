"""Ukol (4): proc ma 3n-1 male cykly prave v (1,1), (3,2), (11,7)?

1. Vsechna (k,u) s |2^k - 3^u| = 1 (Gersonides / Levi ben Gerson), k <= 400.
2. (11,7): rozbor vsech 30 nahrdelniku mod 139.
3. Srovnani s okolnimi blizkymi body (heuristicka pravdepodobnost cyklu).
4. 3n+5: kde lezi jeho cykly a jake |D| tam je.
Vystup: a4_vystup.txt
"""
from fractions import Fraction
from math import comb, exp, log
from sympy import factorint, n_order, isprime
from spolecne import (S_of_word, all_words, rotations_S, primitive_necklaces)

out = open("a4_vystup.txt", "w")


def P(*a):
    print(*a)
    print(*a, file=out)
    out.flush()


# 1. Gersonides
P("1. Vsechna (k,u), k <= 400, 0 <= u <= k, s |2^k - 3^u| = 1:")
for k in range(1, 401):
    for u in range(0, k + 1):
        if abs(2 ** k - 3 ** u) == 1:
            P(f"   (k,u) = ({k},{u}),  2^k - 3^u = {2 ** k - 3 ** u}")
P("   (dukaz pro vsechna k je v README: mod 3, mod 4 a rozklad na soucin)")
P("")


def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2


def cycle_of(n, d):
    c = [n]
    x = T(n, d)
    while x != n:
        c.append(x)
        x = T(x, d)
    return c


def word_of_cycle(c):
    return "".join("1" if x % 2 else "0" for x in c)


# 2. (11,7)
k, u = 11, 7
D = 2 ** k - 3 ** u
m = -D
P(f"2. (k,u) = (11,7): D = {D}, |D| = {m}, prvocislo: {isprime(m)}, "
  f"ord_139(2) = {n_order(2, m)}, ord_139(3) = {n_order(3, m)}")
W = all_words(k, u)
R = rotations_S(k, u, W)
neck = {}
for col in range(len(W)):
    key = min(int(R[j, col]) for j in range(k))  # S nejmensi rotace jako klic
    neck.setdefault(key, []).append(col)
P(f"   pocet nahrdelniku: {len(neck)} (ocekavano {primitive_necklaces(k, u)})")
P("   nahrdelnik: nejmensi S, zbytek mod 139 u nejmensi rotace, n_min = S_min/139 (3n-1),"
  " n_max, slovo")
rows = []
for key, cols in neck.items():
    col = cols[0]
    Svals = sorted(set(int(R[j, col]) for j in range(k)))
    wd = int(W[col])
    bits = [(wd >> a) & 1 for a in range(k)]
    # slovo nejmensi rotace
    j0 = min(range(k), key=lambda j: int(R[j, col]))
    rb = bits[k - j0:] + bits[:k - j0]
    rows.append((Fraction(Svals[0], m), Fraction(Svals[-1], m), Svals[0] % m,
                 "".join(map(str, rb))))
rows.sort()
for (nmin, nmax, r, w) in rows:
    P(f"   {w}  S_min mod 139 = {r:3d}   n_min = {float(nmin):8.3f}   n_max = {float(nmax):8.3f}"
      + ("   <-- CYKLUS 17,25,..." if r == 0 else ""))
c17 = cycle_of(17, -1)
P(f"   kontrola: cyklus 3n-1 z 17 = {c17}, slovo {word_of_cycle(c17)}")
P("")

# 3. okoli: heuristicka pravdepodobnost cyklu na blizkych bodech obou stran
P("3. Blizke body (|k*log2 - u*log3| maly), k <= 30: pravdepodobnost aspon jednoho cyklu"
  " podle heuristiky 1 - exp(-P/|D|), skutecnost")
pts = []
for kk in range(1, 31):
    for uu in range(1, kk + 1):
        DD = 2 ** kk - 3 ** uu
        if abs(DD) <= 1:
            continue
        Pn = primitive_necklaces(kk, uu)
        lam = Pn / abs(DD)
        if lam > 0.02:
            pts.append((kk, uu, DD, Pn, lam))
for (kk, uu, DD, Pn, lam) in sorted(pts, key=lambda t: -t[4]):
    real = {(11, 7): 1}.get((kk, uu), 0)
    side = "D>0 (3n+1)" if DD > 0 else "D<0 (3n-1)"
    P(f"   ({kk:2d},{uu:2d}) {side}  |D| = {abs(DD):8d}  P = {Pn:6d}  P/|D| = {lam:.3f}  "
      f"Pr(cyklus) = {1 - exp(-lam):.3f}  skutecne cyklu: {real}"
      + ("   [pozor: na D>0 jeste chybi oprava na velikost, viz a1]" if DD > 0 else ""))
P("")

# 4. 3n+5
P("4. 3n+5: primitivni cykly (prvky nesoudelne s 5) nalezene z startu 1..20000:")
seen = set()
for n0 in range(1, 20001):
    x = n0
    path = {}
    while x not in path and x < 10 ** 12:
        path[x] = 1
        x = T(x, 5)
    if x >= 10 ** 12:
        continue
    c = cycle_of(x, 5)
    key = min(c)
    if key in seen:
        continue
    seen.add(key)
    kk = len(c)
    uu = sum(1 for y in c if y % 2)
    DD = 2 ** kk - 3 ** uu
    prim = key % 5 != 0
    P(f"   min {key:5d}: (k,u) = ({kk},{uu}), D = {DD} = {factorint(DD)}, "
      f"5 | D: {DD % 5 == 0}, |D|/5 = {abs(DD) // 5 if DD % 5 == 0 else '-'}, "
      f"primitivni: {prim}")
P("   Heuristika pro (27,17) a 3x+5: P(27,17)*phi(5)/|D| = "
  f"{primitive_necklaces(27, 17) * 4 / (2 ** 27 - 3 ** 17):.4f}")
