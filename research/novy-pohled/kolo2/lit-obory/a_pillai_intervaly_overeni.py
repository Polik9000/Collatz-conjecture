#!/usr/bin/env python3
"""
a_pillai_intervaly_overeni.py -- oprava a kontrola a_pillai_intervaly.py (oponent, kolo 2).

Chyba v puvodnim skriptu: cast 2 ("vsechna c = 2^k - 3^u s |c| <= 10^4") prohledava jen
u0-2 <= u <= u0+2 kolem primky.  Pro mala k tim vynecha body daleko od primky.  Tady je
uplny vycet.  Zaver (ktera c maji dve reseni) se nemeni.

Dale:
 - Gersonides: |2^k - 3^u| = 1 pro k >= 1, u >= 0.  S u = 0 je rozdeleni 2 : 2 (symetricke),
   asymetrie 1 : 2 vznikne az vyrazenim u = 0 (bod (1,0), slovo "0", cyklus n = 0).
 - "Slovnik" z README 2.3: ktera d maji vynucene cykly ve >= 2 ruznych bodech (u >= 1)?
   Doslovne zneni (|D| deli d) neplati; plati jen pro D = d presne.
 - Hudebni zapis: 3^u/2^k = u kvint (3/2) minus (k-u) oktav, ne "u kvint proti k oktavam".
"""
from math import log2

CMAX, KMAX = 10 ** 4, 4000

# --- uplny vycet Pillai ---
sol = {}
for k in range(0, KMAX + 1):
    p2 = 2 ** k
    u = 0
    while True:
        c = p2 - 3 ** u
        if c < -CMAX:
            break
        if abs(c) <= CMAX:
            sol.setdefault(c, []).append((k, u))
        u += 1
multi = {c: v for c, v in sorted(sol.items()) if len(v) > 1}
print("## 1. Uplny vycet c = 2^k - 3^u, |c| <= 10^4, 0 <= k <= 4000")
print("   c s vice resenimi:", multi)
miss = sum(1 for c, v in sol.items() for (k, u) in v
           if not (max(0, int(k / log2(3)) - 2) <= u <= int(k / log2(3)) + 2))
print(f"   dvojic, ktere puvodni skript neprohledal: {miss}  (zaver o vice resenich se nemeni)")
print("   Stroeker-Tijdeman (|c| > 13 => nejvys 1 reseni) v tomto rozsahu:", all(abs(c) <= 13 for c in multi))

# --- Gersonides se zapoctenim u = 0 ---
print("\n## 2. |2^k - 3^u| = 1, k >= 1, u >= 0")
plus = [(k, u) for (k, u) in sol.get(1, []) if k >= 1]
minus = [(k, u) for (k, u) in sol.get(-1, []) if k >= 1]
print(f"   2^k - 3^u = +1: {plus}   (strana 3n+1; bod (1,0) = slovo '0' = cyklus n = 0)")
print(f"   2^k - 3^u = -1: {minus}  (strana 3n-1)")
print("   => s u >= 0 je to 2 : 2; asymetrie 1 : 2 u kladnych cyklu je jen vyrazeni n = 0.")

# --- slovnik ---
print("\n## 3. Mapy d (|d| <= 97, gcd(d,6)=1) s vynucenymi body (k,u), u >= 1, k <= 60")
def forced(d):
    return [(k, u) for k in range(1, 61) for u in range(1, k + 1)
            if 2 ** k != 3 ** u and d % (2 ** k - 3 ** u) == 0 and ((2 ** k - 3 ** u) > 0) == (d > 0)]
ds = [s * m for s in (1, -1) for m in range(1, 98, 2) if m % 3]
two = [(d, forced(d)) for d in ds if len(forced(d)) >= 2]
print(f"   d s vynucenymi body ve >= 2 ruznych bodech: {len(two)} hodnot, napr.",
      [(d, p) for d, p in two if d in (-1, -5, 5, 7, 13, 23)])
eq = [(d, [(k, u) for k in range(1, 61) for u in range(1, k + 1) if 2 ** k - 3 ** u == d]) for d in range(-97, 98) if d]
print("   d s >= 2 body, kde D = d PRESNE:", [(d, p) for d, p in eq if len(p) >= 2])

# --- hudebni zapis ---
print("\n## 4. Interval 3^u/2^k = (3/2)^u / 2^(k-u): u kvint minus (k-u) oktav")
for (k, u, name) in ((2, 1, "kvarta"), (11, 7, "apotome"), (8, 5, "limma"), (19, 12, "koma")):
    print(f"   ({k},{u}) {name}: {u} kvint a {k - u} oktav; centy = {1200 * abs(k - u * log2(3)):.2f}")
