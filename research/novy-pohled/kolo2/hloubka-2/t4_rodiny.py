"""t4: uplna klasifikace cyklu v rodinach phi(C) pro semena |X|+|Y| <= 12 (cast D2).

Spusteni: nice python3 t4_rodiny.py [LMAX=12]

Rodina semene (X,Y) = vsechna cyklicka slova phi(C), C Christoffelovo (a nul, b jednicek,
gcd(a,b)=1, a,b >= 1). Pro cyklus 3x+d v rodine plati (Veta S) D(W) | d E*(X,Y), tedy
|2^K - 3^U| <= |d| E*. Pro |d| <= 13 a E* < 2^19 to dava K <= K*(13 E*), kde K*(M) je nejvetsi K
s min_U |2^K - 3^U| <= M (presne pro K <= 3000; pro K > 3000 a U < 10^36 je |2^K - 3^U| >=
2^(K-1) ln2 / (2 q_{n+1}) > 10^800 podle retezoveho zlomku z t2, pro U >= 10^36 EffMeasure).
Pro kazde pripustne (a,b) se projdou vsechny rotace a hleda se cele n = d S(W_r)/D(W).

Semena: neprazdna X, Y, XY != YX, neredukovatelna (zadne z X,Y neni vlastni predponou ani
priponou druheho; jinak je rodina podrodinou rodiny mensiho semene), kanonicka vuci zamene
X <-> Y a vuci posunu spolecneho pismene ze zacatku na konec (to rodinu nemeni).
d probiha {1, 5, 13} a n probiha Z: kladne n = cyklus 3x+d, zaporne n = kladny cyklus 3x-d.
"""
import sys
from itertools import product
from math import gcd
from semena_lib import S, D, E, strip23, christ, phi, rotations, canon_rot, is_primitive

LMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 12
DS = [1, 5, 13]

# kontrola: tau(C) (0->0, 1->10) a sigma(C) (0->0, 1->01) jsou konjugovana Christoffelova slova
for a in range(1, 15):
    for b in range(1, 15):
        if gcd(a, b) != 1:
            continue
        C = christ(a, b)
        for img in (C.replace('1', '#').replace('#', '10'), C.replace('1', '#').replace('#', '01')):
            A, B = img.count('0'), img.count('1')
            assert canon_rot(img) == canon_rot(christ(A, B)), (a, b, img)
        sw = C.translate(str.maketrans('01', '10'))
        assert canon_rot(sw) == canon_rot(christ(b, a))
print('kontrola: obrazy Christoffelovych slov pri 1->10, 1->01 a zamene pismen jsou konjugovana Christoffelova slova: OK')

# minD[K] = min_U |2^K - 3^U|
KS = 3000
minD = [None]
for K in range(1, KS + 1):
    U = int(K / 1.584962500721156)
    best = min(abs(2 ** K - 3 ** u) for u in (U - 1, U, U + 1, U + 2) if u >= 0)
    minD.append(best)


def Kstar(M):
    return max(K for K in range(1, KS + 1) if minD[K] <= M)


def shift_orbit(X, Y):
    """Vsechny dvojice ziskane posouvanim spolecneho prvniho/posledniho pismene."""
    seen = {(X, Y)}
    stack = [(X, Y)]
    while stack:
        x, y = stack.pop()
        nxt = []
        if x[0] == y[0]:
            nxt.append((x[1:] + x[0], y[1:] + y[0]))
        if x[-1] == y[-1]:
            nxt.append((x[-1] + x[:-1], y[-1] + y[:-1]))
        for p in nxt:
            if p not in seen:
                seen.add(p)
                stack.append(p)
    return seen


def key(p):
    x, y = p
    if (len(y), y) < (len(x), x):
        x, y = y, x
    return (len(x), x, len(y), y)


def reducible(X, Y):
    if len(X) < len(Y):
        return Y.startswith(X) or Y.endswith(X)
    if len(X) > len(Y):
        return X.startswith(Y) or X.endswith(Y)
    return False


canon = set()
nraw = 0
for L in range(2, LMAX + 1):
    for lx in range(1, L):
        ly = L - lx
        if lx > ly:
            continue
        for X in map(''.join, product('01', repeat=lx)):
            for Y in map(''.join, product('01', repeat=ly)):
                nraw += 1
                if X + Y == Y + X:
                    continue
                orb = shift_orbit(X, Y)
                if any(reducible(x, y) for (x, y) in orb):
                    continue
                c = min(key(p) for p in orb)
                canon.add((c[1], c[3]))
seeds = sorted(canon, key=lambda p: (len(p[0]) + len(p[1]), p))
print(f'dvojic (|X| <= |Y|, |X|+|Y| <= {LMAX}): {nraw}; kanonickych primitivnich neredukovatelnych semen: {len(seeds)}')

full = open('t4_rodiny_vypis.txt', 'w')
full.write('semeno X Y | E | E* | (a,b,K,U) s |2^K-3^U| <= 13 E* a znamenko D | cykly (d, n, rotace)\n')
found = {}         # (d, sign) -> list
fam_with = {(d, s): set() for d in DS for s in '+-'}
maxK = 0
count_pairs = 0
for (X, Y) in seeds:
    e = E(X, Y)
    es = strip23(e)
    M = 13 * es
    Ks = Kstar(M)
    lx, ly = len(X), len(Y)
    items = []
    for a in range(1, Ks // lx + 1):
        for b in range(1, (Ks - a * lx) // ly + 1):
            if gcd(a, b) != 1:
                continue
            K = a * lx + b * ly
            C = christ(a, b)
            W = phi(C, X, Y)
            U = W.count('1')
            if U == 0:
                continue
            Dv = D(W)
            if abs(Dv) > M:
                continue
            count_pairs += 1
            maxK = max(maxK, K)
            cyc = []
            for d in DS:
                if (d * es) % Dv:
                    continue
                for Wr in set(rotations(W)):
                    num = d * S(Wr)
                    if num % Dv == 0:
                        n = num // Dv
                        cyc.append((d, n, Wr))
            items.append((a, b, K, U, '+' if Dv > 0 else '-', cyc))
            for (d, n, Wr) in cyc:
                sgn = '+' if n > 0 else '-'
                found.setdefault((d, sgn), {}).setdefault(canon_rot(Wr), set()).add((X, Y, a, b, is_primitive(Wr)))
                fam_with[(d, sgn)].add((X, Y))
    full.write(f'{X} {Y} | {e} | {es} | ' + '; '.join(
        f'({a},{b},{K},{U},{s})' + (' CYKLY ' + ','.join(f'd={d}:n={n}' for d, n, _ in cyc) if cyc else '')
        for (a, b, K, U, s, cyc) in items) + '\n')
full.close()
print(f'pripustnych (semeno, a, b): {count_pairs}; nejvetsi K mezi nimi: {maxK}')
print()
for d in DS:
    for sgn in '+-':
        name = f'3x+{d}' if sgn == '+' else f'3x-{d}'
        cyc = found.get((d, sgn), {})
        print(f'{name} (kladne cykly): {len(fam_with[(d, sgn)])} rodin obsahuje cyklus; ruzne cykly: {len(cyc)}')
        for w, reps in sorted(cyc.items(), key=lambda t: (len(t[0]), t[0])):
            sd = d if sgn == '+' else -d
            n = min(abs(sd * S(r) // D(r)) for r in rotations(w))
            r2 = sorted(reps, key=lambda t: (len(t[0]) + len(t[1]), t))
            m2 = [t for t in r2 if min(t[2], t[3]) >= 2]
            print(f'   cyklus min n = {n}, slovo {w} (K={len(w)}, U={w.count("1")}): {len(reps)} (semeno,a,b); '
                  f'priklad {r2[0][:4]}; s min(a,b)>=2: {len(m2)} {m2[:3]}')
