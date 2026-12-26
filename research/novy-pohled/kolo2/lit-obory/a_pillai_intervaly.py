#!/usr/bin/env python3
"""
a_pillai_intervaly.py -- slovnik "bod (k,u) = pythagorejsky interval" a vynucene cykly.

1. Pro u <= UMAX vezme dve k nejblize primce k = u*log2(3) (k = floor, ceil) a vypise
   D = 2^k - 3^u, stranu primky (3n+1: D > 0, 3n-1: D < 0), velikost intervalu v centech
   1200*|k - u*log2 3| a mez n_min <= u/(3|Lambda|) (d=+1) resp. (u+|Lambda|)/(3|Lambda|) (d=-1).
2. Pillai/Stroeker-Tijdeman: vsechna c = 2^k - 3^u s |c| <= CMAX, k <= KMAX; ktera c maji
   vic nez jedno reseni.
3. Vynucene cykly T_d: body (k,u) s (2^k - 3^u) | d a stejnym znamenkem jako d.
Vse presne (Python int); log2(3) jen na urceni nejblizsiho k a na centy.
"""
from math import log2, log, gcd, comb
from fractions import Fraction

UMAX, CMAX, KMAX = 700, 10**4, 4000
L23 = log2(3)

names = {  # (k,u): jmeno intervalu 3^u/2^k nebo 2^k/3^u (oktavove redukovano)
    (1, 1): "cista kvinta 3/2", (2, 1): "cista kvarta 4/3", (3, 2): "cely ton 9/8",
    (4, 2): "mala septima 16/9", (4, 3): "velka sexta 27/16", (5, 3): "mala tercie 32/27",
    (6, 4): "velka tercie (diton) 81/64", (7, 4): "mala sexta 128/81",
    (7, 5): "velka septima 243/128", (8, 5): "limma 256/243 (diatonicky pulton)",
    (9, 6): "zvetsena kvarta 729/512", (10, 6): "zmensena kvinta 1024/729",
    (11, 7): "apotome 2187/2048 (chromaticky pulton)", (12, 7): "zmensena oktava 4096/2187",
    (19, 12): "pythagorejske koma 3^12/2^19", (20, 12): "oktava minus koma",
    (27, 17): "2^27/3^17 (~67 centu)", (65, 41): "2^65/3^41 (~20 centu)",
    (84, 53): "Mercatorovo koma 3^53/2^84", (485, 306): "2^485/3^306",
    (1054, 665): "3^665/2^1054",
}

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

print("## 1. Body u primky: interval, strana, centy, mez pro nejmensi clen cyklu")
print("#  (k,u)        D=2^k-3^u (zkraceno)   strana   centy     n_min <=   interval")
rows = []
for u in range(1, UMAX + 1):
    kf = int(u * L23)
    for k in (kf, kf + 1):
        D = 2 ** k - 3 ** u
        lam = k * log(2) - u * log(3)
        cents = 1200 * abs(k - u * L23)
        if D > 0:
            side, bound = "3n+1", u / (3 * lam)
        else:
            side, bound = "3n-1", (u + abs(lam)) / (3 * abs(lam))
        rows.append((cents, k, u, D, side, bound))
for u in range(1, 8):
    for r in rows:
        if r[2] == u:
            cents, k, u_, D, side, bound = r
            print(f"  ({k},{u_})".ljust(14), f"{D:>22d}", f"  {side}  {cents:8.2f}  {bound:10.1f}   {names.get((k,u_),'')}")
print("\n# Nejcistsi intervaly (nejmensi centy) pro u <= %d:" % UMAX)
for cents, k, u, D, side, bound in sorted(rows)[:14]:
    print(f"  ({k},{u})".ljust(14), f"{side}  {cents:9.4f} centu  n_min <= {bound:14.1f}   {names.get((k,u),'')}")

print("\n## 2. Pillaiova rovnice 2^k - 3^u = c, |c| <= %d, k <= %d" % (CMAX, KMAX))
sol = {}
for k in range(0, KMAX + 1):
    p2 = 2 ** k
    # u blizko k / log2 3
    u0 = int(k / L23)
    for u in range(max(0, u0 - 2), u0 + 3):
        c = p2 - 3 ** u
        if abs(c) <= CMAX:
            sol.setdefault(c, []).append((k, u))
multi = {c: v for c, v in sol.items() if len(v) > 1}
print("# c s vice resenimi (k,u):")
for c in sorted(multi):
    print(f"   c = {c:6d}: {multi[c]}")
print("# kontrola Stroeker-Tijdeman (|c| > 13 => nejvys 1 reseni):",
      all(abs(c) <= 13 for c in multi))

print("\n## 3. Vynucene cykly T_d: (2^k - 3^u) | d, stejne znamenko; pocet = pocet primitivnich nahrdelniku")
for d in (1, -1, 5, -5, 7, 13, -13, 23):
    pts = []
    for c, v in sol.items():
        if c != 0 and d % c == 0 and (c > 0) == (d > 0):
            for (k, u) in v:
                if u >= 1 and k >= 1:
                    pts.append((k, u, c, lyndon(k, u)))
    pts.sort()
    print(f"  d = {d:4d}: " + ", ".join(f"(k,u)=({k},{u}) D={c} -> {L} cyklu [{names.get((k,u),'')}]" for k, u, c, L in pts))

print("\n## 4. Gersonides (1343): 2^a 3^b a 2^a' 3^b' lisici se o 1 jen (1,2),(2,3),(3,4),(8,9).")
print("#  Zde: |2^k - 3^u| = 1 pro k <= %d jen v bodech:" % KMAX, sorted(sol.get(1, []) + sol.get(-1, [])))
