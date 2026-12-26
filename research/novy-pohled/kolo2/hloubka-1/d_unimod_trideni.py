"""Cast D(2), doplnek: trideni unimodularnich trid (k <= KMAX) podle mechanismu.

Pro unimodularni cyklicke slovo W najdu dvojici rotaci R_i, R_j s S(R_j) - S(R_i) = +-2^a 3^b.
Typ 0: Christoffelova trida (dve rotace se lisi jednou sousedni vymenou 01 <-> 10; Pirillo).
Typ 1: dve rotace se lisi presunem jedne jednicky o 2 mista pres dve nuly (100 <-> 001):
       rozdil S je 3^c (2^{p+2} - 2^p) = 3^{c+1} 2^p, vzdy jednotka.
Typ 2: jine (rozdil je soucet vice clenu, ktery je "nahodou" jednotka).
Spusteni: nice python3 d_unimod_trideni.py [KMAX] > d_unimod_trideni_vystup.txt
"""
import sys
from spolecne import S_of, is_unit, is_christoffel_class, wstr, D_of

KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 22


def lyndon_words(n):
    w = [-1]
    while w:
        w[-1] += 1
        m = len(w)
        if m == n:
            yield tuple(w)
        while len(w) < n:
            w.append(w[len(w) - m])
        while w and w[-1] == 1:
            w.pop()


def utype(w):
    k = len(w)
    R = [w[r:] + w[:r] for r in range(k)]
    Ss = [S_of(r) for r in R]
    found = 0
    ex = None
    for i in range(k):
        for j in range(i + 1, k):
            if is_unit(Ss[j] - Ss[i]):
                diff = [p for p in range(k) if R[i][p] != R[j][p]]
                if len(diff) == 2 and diff[1] - diff[0] == 2:
                    return 1, (R[i], R[j])
                if not found:
                    found, ex = 2, (R[i], R[j])
    return found, ex


if __name__ == "__main__":
    print("k, primitivnich, unimod., Christoffel, typ 1 (100<->001), typ 2 (jine), podil typu 2")
    examples2 = []
    for k in range(2, KMAX + 1):
        tot = c0 = c1 = c2 = 0
        for w in lyndon_words(k):
            tot += 1
            if is_christoffel_class(w):
                c0 += 1
                continue
            t, ex = utype(w)
            if t == 1:
                c1 += 1
            elif t == 2:
                c2 += 1
                if k <= 9 and len(examples2) < 30:
                    examples2.append((wstr(w), wstr(ex[0]), wstr(ex[1]), S_of(ex[1]) - S_of(ex[0]), D_of(w)))
        print(f"{k:3d} {tot:8d} {c0+c1+c2:6d} {c0:5d} {c1:5d} {c2:5d}   {c2/tot:.6f}")
        sys.stdout.flush()
    print("\nPriklady typu 2 (k <= 9): slovo, rotace R_i, R_j, S(R_j)-S(R_i), D")
    for e in examples2:
        print("  ", e)
