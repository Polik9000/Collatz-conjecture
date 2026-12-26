"""Cast D(3): slova ve vzdalenosti 1 (jedna sousedni vymena) od Christoffelova slova.

c = c(k,u) = 0 m 1 (dolni), Fareyovi rodice (k1,u1),(k2,u2), D = 2^k - 3^u, D1 = 2^k1 - 3^u1.
Veta F dava S(c) D1 = 2^{k-1} 3^{u1} (mod D).  Vnitrni vymena posune i-tou jednicku (na pozici a):
  doleva (a -> a-1):  S' = S - 3^{u-1-i} 2^{a-1};  D | S'  <=>  D1 = +2^{k-a} 3^{u1+i+1-u}   (mod D)
  doprava (a -> a+1): S' = S + 3^{u-1-i} 2^{a};    D | S'  <=>  D1 = -2^{k-1-a} 3^{u1+i+1-u} (mod D)
Vymena pres okraj (posledni 1 na zacatek) da horni Christoffelovo slovo 1 m 0 = rotaci c.
(Pro obecne d: cyklus 3x+d <=> (|D|/gcd(D,d)) | S', tj. stejna kongruence modulo |D|/gcd(D,d).)

Vystup: (1) kontrola kriteria proti primemu vypoctu, (2) nejmensi |d| = |D|/gcd(S',D), pro ktere
ma soused cyklus, (3) vzdalenost cyklu 17 (3n-1) od c(11,7) (BFS pres cyklicke vymeny).
Spusteni: nice python3 e_jedna_vymena.py [K] > e_jedna_vymena_vystup.txt
"""
import sys
from math import gcd
from spolecne import christ, S_of, D_of, farey_parents, canon, wstr, T

K = int(sys.argv[1]) if len(sys.argv) > 1 else 150


def mpow(b, e, m):
    return pow(b, e, m) if e >= 0 else pow(pow(b, -1, m), -e, m)


bad = 0
tot = 0
small = []     # (dmin, k, u, slovo)
d1_cycles = []
for k in range(3, K + 1):
    for u in range(1, k):
        if gcd(k, u) != 1:
            continue
        c = christ(k, u)
        D = D_of(c)
        aD = abs(D)
        S = S_of(c)
        (k1, u1), _ = farey_parents(k, u)
        D1 = 2 ** k1 - 3 ** u1
        ones = [p for p in range(k) if c[p]]
        seen = set()
        for p in range(k - 1):
            if c[p] == c[p + 1]:
                continue
            w = list(c)
            w[p], w[p + 1] = w[p + 1], w[p]
            w = tuple(w)
            if c[p] == 0:          # jednicka z a = p+1 doleva
                a = p + 1
                i = ones.index(a)
                Sp = S - 3 ** (u - 1 - i) * 2 ** (a - 1)
                crit = (D1 - mpow(2, k - a, aD) * mpow(3, u1 + i + 1 - u, aD)) % aD == 0
            else:                  # jednicka z a = p doprava
                a = p
                i = ones.index(a)
                Sp = S + 3 ** (u - 1 - i) * 2 ** a
                crit = (D1 + mpow(2, k - 1 - a, aD) * mpow(3, u1 + i + 1 - u, aD)) % aD == 0
            assert Sp == S_of(w)
            tot += 1
            direct = Sp % aD == 0
            if crit != direct:
                bad += 1
            cw = canon(w)
            if cw in seen or cw == canon(c):   # vymena muze dat zpet rotaci c: vynechat
                continue
            seen.add(cw)
            dmin = aD // gcd(Sp, aD)
            if dmin <= 200:
                small.append((dmin, k, u, wstr(cw) if k <= 30 else "..."))
            if dmin == 1:
                d1_cycles.append((k, u, wstr(cw)))
print(f"(1) k <= {K}: {tot} vnitrnich vymen; kriterium (kongruence pro D1) != primy test D | S': {bad}")
print(f"(2) sousede (ruzni od tridy c) s cyklem 3x+-1 (|D| | S'): {d1_cycles}")
small.sort()
print("    sousede, kteri jsou cyklem 3x+d pro |d| = |D|/gcd(S',D) <= 200 (dmin, k, u, slovo):")
for s in small[:40]:
    print("      ", s)


# (3) vzdalenost cyklu 17 (3n-1) od c(11,7)
def neighbors(w):
    k = len(w)
    out = set()
    for p in range(k):
        q = (p + 1) % k
        if w[p] != w[q]:
            v = list(w)
            v[p], v[q] = v[q], v[p]
            out.add(canon(tuple(v)))
    return out


n = 17
w17 = []
m = n
while True:
    w17.append(m % 2)
    m = (3 * m - 1) // 2 if m % 2 else m // 2
    if m == n:
        break
w17 = canon(tuple(w17))
start = canon(christ(11, 7))
dist = {start: 0}
frontier = [start]
while frontier and w17 not in dist:
    nxt = []
    for w in frontier:
        for v in neighbors(w):
            if v not in dist:
                dist[v] = dist[w] + 1
                nxt.append(v)
    frontier = nxt
print(f"(3) cyklus 17 pro 3n-1: slovo {wstr(w17)} (k={len(w17)}, u={sum(w17)}); c(11,7) = {wstr(christ(11,7))};"
      f" vzdalenost (cyklicke sousedni vymeny) = {dist.get(w17)}; Christoffel? {w17 == start}")
