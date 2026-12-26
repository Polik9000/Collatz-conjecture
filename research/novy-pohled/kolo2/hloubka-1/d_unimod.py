"""Cast D(2): unimodularni slova.

Definice. Dvojice slov (X, Y) je unimodularni, kdyz E(X,Y) = +-2^a 3^b.
Cyklicke slovo W je unimodularni, kdyz ho lze rozriznout na dva neprazdne oblouky X, Y
(W ~ XY) s E(X,Y) = +-2^a 3^b.  Protoze E(X,Y) = S(YX) - S(XY), je to totez jako:
dve rotace W maji S lisici se o +-2^a 3^b.

(a) Neredukovatelne unimodularni dvojice do |X|+|Y| <= L (implicitne 12), dvema zpusoby:
    - "2 tahy" (jako vedouci): (X,Y) neni (X, XB) ani (AY, Y);
    - "4 tahy": navic neni (X, BX) ani (YA, Y)  (vsechny ctyri tahy nasobi E jednotkou).
(b) Hustota unimodularnich trid mezi primitivnimi nahrdelniky (Lyndonovymi slovy) delky k <= KMAX.
(c) Kontrola Vety U: pro unimodularni W, gcd(S(W), D(W)) = 1 (k <= 16).
Spusteni: nice python3 d_unimod.py [L] [KMAX] > d_unimod_vystup.txt
"""
import sys
from itertools import product
from math import gcd
from collections import Counter
from spolecne import S_of, D_of, E, is_unit, wstr, christ, canon, is_christoffel_class

L = int(sys.argv[1]) if len(sys.argv) > 1 else 12
KMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 22

# (a)
words = [w for n in range(1, L) for w in product((0, 1), repeat=n)]
uni = []
for X in words:
    for Y in words:
        if len(X) + len(Y) > L:
            continue
        e = E(X, Y)
        if is_unit(e):
            uni.append((X, Y, e))


def red2(X, Y):
    return (len(Y) > len(X) and Y[:len(X)] == X) or (len(X) > len(Y) and X[-len(Y):] == Y)


def red4(X, Y):
    return red2(X, Y) or (len(Y) > len(X) and Y[-len(X):] == X) or (len(X) > len(Y) and X[:len(Y)] == Y)


irr2 = [t for t in uni if not red2(t[0], t[1])]
irr4 = [t for t in uni if not red4(t[0], t[1])]
print(f"(a) |X|+|Y| <= {L}: unimodularnich dvojic {len(uni)}, neredukovatelnych (2 tahy) {len(irr2)}, "
      f"(4 tahy) {len(irr4)}")
# trideni neredukovatelnych (4 tahy) podle cyklickeho slova XY a podle toho, zda XY je Christoffelova trida
by_len = Counter(len(X) + len(Y) for X, Y, e in irr4)
print("    neredukovatelne (4 tahy) podle |X|+|Y|:", dict(sorted(by_len.items())))
nonchr = [(X, Y, e) for X, Y, e in irr4 if not is_christoffel_class(X + Y)]
print(f"    z toho XY neni Christoffelova trida: {len(nonchr)}")
print("    nejkratsi neredukovatelne (4 tahy) s XY ne-Christoffel (X, Y, E, D(XY)):")
for X, Y, e in sorted(nonchr, key=lambda t: (len(t[0]) + len(t[1]), t[0], t[1]))[:40]:
    print(f"       ({wstr(X)}, {wstr(Y)})  E={e}  k={len(X)+len(Y)} u={sum(X)+sum(Y)} D={D_of(X+Y)}")
# vsechna neredukovatelna do delky 5
print("    vsechna neredukovatelna (4 tahy) s |X|+|Y| <= 5:")
for X, Y, e in sorted(irr4, key=lambda t: (len(t[0]) + len(t[1]), t[0], t[1])):
    if len(X) + len(Y) <= 5:
        print(f"       ({wstr(X)}, {wstr(Y)})  E={e}  Christoffel trida XY: {is_christoffel_class(X+Y)}")


# (b) hustota
def lyndon_words(n):
    """Duvaluv algoritmus: Lyndonova slova nad {0,1} delky presne n."""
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


def unimodular_class(w):
    k = len(w)
    Ss = [S_of(w[r:] + w[:r]) for r in range(k)]
    for i in range(k):
        for j in range(i + 1, k):
            if is_unit(Ss[j] - Ss[i]):
                return True
    return False


print(f"\n(b) Hustota unimodularnich trid mezi primitivnimi nahrdelniky, k <= {KMAX}")
print("    k, primitivnich, unimodularnich, Christoffelovych (= phi(k)), podil unimod., podil ne-Christoffel unimod.")
for k in range(2, KMAX + 1):
    tot = uni_c = chr_c = 0
    for w in lyndon_words(k):
        tot += 1
        if is_christoffel_class(w):
            chr_c += 1
            uni_c += 1          # Christoffelovy tridy jsou unimodularni (Veta F)
        elif unimodular_class(w):
            uni_c += 1
    print(f"    {k:3d} {tot:8d} {uni_c:7d} {chr_c:4d}   {uni_c/tot:.5f}   {(uni_c-chr_c)/tot:.5f}")
    sys.stdout.flush()

# (c) Veta U: unimodularni => gcd(S, D) = 1
bad = cnt = 0
for k in range(2, 17):
    for w in lyndon_words(k):
        if unimodular_class(w):
            cnt += 1
            if gcd(S_of(w), abs(D_of(w))) != 1:
                bad += 1
print(f"\n(c) k <= 16: unimodularnich trid {cnt}, z toho gcd(S,D) != 1: {bad}")
