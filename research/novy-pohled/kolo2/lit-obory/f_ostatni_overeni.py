#!/usr/bin/env python3
"""
f_ostatni_overeni.py -- dalsi kontroly tvrzeni zpravy lit-obory (oponent, kolo 2).

1. Tvrzeni 1 (README oddil 1) doslova: protipriklad.
2. Zaklad 3/2 s ciframi {-1,0,1}: zapis cisla 1 nekonci (1 = (3*1 + (-1))/2), takze
   "s ciframi {-1,0,1} by bylo vse presne symetricke" neplati.  Spravne zrcadlo n -> -n
   prevadi cifry {0,1,2} na {0,-1,-2}.
3. abc proti Bakerove teorii: nu(k) = k - log2 min_u |2^k - 3^u|.  abc dava nu(k) <= eps*k + O(1),
   bezpodminecne vysledky (Ellison 1971: nu(k) < k/(10 ln 2) pro k > 27; Tijdeman 1973:
   nu(k) <= C log k; obe z pameti) jsou silnejsi.  Tady jen numericka ilustrace pro k <= KN.
4. Body z hudebni tabulky, ktere skripty neoverily: (84,53) pro 3n-1 a (65,41) pro 3n+1
   jsou prazdne (hruba sila pres liche n <= mez z oddilu 13).
5. min |Lambda| pro k <= 40.
6. Veta (u >= k/2): kontrola, ze kladny racionalni cyklus 3x+1 se vsemi cleny >= 1 ma u >= k/2
   (vycet vsech slov k <= 16).
"""
import math
from math import log, log2
from itertools import product

LN2, LN3 = log(2), log(3)

def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2

# 1
print("## 1. Tvrzeni 1 doslova")
w, d = "10", 1
k, u = len(w), w.count("1")
D = 2 ** k - 3 ** u
S = sum(3 ** (u - 1 - i) * 2 ** a for i, a in enumerate(j for j, c in enumerate(w) if c == "1"))
n = 5
par, x = "", n
for _ in range(k):
    par += str(x % 2); x = T(x, d)
print(f"   w = {w}, D = {D}, S = {S}: |D| deli S a sign D = d.  n = {n} ma prvnich {k} parit {par},"
      f" ale T^{k}({n}) = {x} != {n}.  Doslovne zneni neplati; plati 'existuje cyklus se slovem w <=> ...'.")

# 2
print("\n## 2. Cifry {-1,0,1} v zakladu 3/2")
def rep_bal(n, maxlen=40):
    s = []
    while n != 0 and len(s) < maxlen:
        a = (2 * n) % 3
        a = -1 if a == 2 else a
        s.append(a)
        n = (2 * n - a) // 3
    return s, n
for n in (1, 2, 5, 7, -1):
    s, rest = rep_bal(n)
    print(f"   n = {n:2d}: po {len(s)} cifrach zbyva {rest}  -> {'nekonci' if rest else 'konci'}")
def rep32(n):
    s = []
    while n > 0:
        a = (2 * n) % 3
        s.append(a)
        n = (2 * n - a) // 3
    return s[::-1]
def neg_digits_ok(N):
    # zrcadlo: zapis -n s ciframi {0,-1,-2} = minus zapis n s ciframi {0,1,2}
    for n in range(1, N):
        m, s = -n, []
        while m != 0:
            a = -((-2 * m) % 3)          # cifra v {0,-1,-2}
            s.append(a)
            m = (2 * m - a) // 3
        if s[::-1] != [-c for c in rep32(n)]:
            return False
    return True
print("   zrcadlo: zapis -n s ciframi {0,-1,-2} je presne minus zapis n (n < 10^4):", neg_digits_ok(10 ** 4))

# 3
KN = 20000
print(f"\n## 3. nu(k) = k - log2 min_u |2^k - 3^u| pro 2 <= k <= {KN}")
worst_ratio, worst_k, worst_nu = 0.0, 0, 0.0
big = (0.0, 0, 0.0)
ell_ok = True
for k in range(2, KN + 1):
    u0 = int(k / log2(3))
    m = min(abs(2 ** k - 3 ** u) for u in (u0, u0 + 1))
    nu = k - math.log2(m)
    if k > 27 and nu >= k / (10 * LN2):
        ell_ok = False
    r = nu / math.log2(k)
    if r > worst_ratio:
        worst_ratio, worst_k, worst_nu = r, k, nu
    if k >= 100 and r > big[0]:
        big = (r, k, nu)
print(f"   max nu(k)/log2(k) = {worst_ratio:.3f} (k = {worst_k}, nu = {worst_nu:.2f});"
      f" jen k >= 100: {big[0]:.3f} (k = {big[1]}, nu = {big[2]:.2f})")
print(f"   tedy |2^k - 3^u| >= 2^k / k^{worst_ratio:.2f} pro vsechna 2 <= k <= {KN}")
print(f"   Ellisonova mez nu(k) < k/(10 ln 2) pro 27 < k <= {KN}:", ell_ok)
for eps in (0.1, 0.01, 0.001):
    # od ktereho k je abc-mez 2^(k(1-eps)) slabsi nez 2^k / k^C s C = worst_ratio
    kk = next(k for k in range(2, 10 ** 7) if eps * k > worst_ratio * math.log2(k))
    print(f"   eps = {eps}: abc-mez je slabsi nez empiricka mez 2^k/k^C uz od k ~ {kk}")

# 4
print("\n## 4. Prazdnota bodu (84,53) pro 3n-1 a (65,41) pro 3n+1")
def check_point(d, k, u):
    lam = k * LN2 - u * LN3
    if d > 0:
        B = u * d / (3 * lam)
    else:
        B = abs(d) * (u + abs(lam)) / (3 * abs(lam))
    B = int(B * 1.01) + 3
    found = []
    for n in range(1, B + 1, 2):
        x, uu = n, 0
        for step in range(k):
            if x & 1:
                uu += 1
            x = T(x, d)
            if x < n:
                break
        else:
            if x == n and uu == u:
                found.append(n)
    return B, found
for d, k, u in ((-1, 84, 53), (1, 65, 41), (-1, 19, 12), (1, 8, 5), (-1, 11, 7)):
    B, f = check_point(d, k, u)
    print(f"   d = {d:+d}, (k,u) = ({k},{u}): mez n_min <= {B}, cykly s minimem a presne u lichymi kroky: {f}")

# 5
print("\n## 5. min |Lambda| pro k <= 40")
best = min((abs(k * LN2 - u * LN3), k, u) for k in range(1, 41) for u in range(1, k + 1))
print(f"   min |k ln2 - u ln3| = {best[0]:.5f} v bode ({best[1]},{best[2]})")

# 6
print("\n## 6. Veta: racionalni cyklus 3x+1 se vsemi cleny >= 1 => u >= k/2 (vycet k <= 16)")
viol = 0
eq = []
for k in range(1, 17):
    for bits in product((0, 1), repeat=k):
        u = sum(bits)
        D = 2 ** k - 3 ** u
        if D <= 0:
            continue
        S = 0
        for j, b in enumerate(bits):
            if b:
                S = 3 * S + (1 << j)
        ok = S >= D
        Sj = S
        for b in bits:
            Sj = (3 * Sj + D) >> 1 if b else Sj >> 1
            if Sj < D:
                ok = False
        if ok and 2 * u < k:
            viol += 1
        if ok and 2 * u == k:
            eq.append("".join(map(str, bits)))
print(f"   poruseni u >= k/2: {viol}; slova s u = k/2 a vsemi cleny >= 1: {sorted(set(eq))[:6]} ...")
