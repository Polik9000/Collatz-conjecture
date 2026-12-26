"""t3: cykly 3x+d, |d| <= 100, a jejich semenna slozitost (cast D1, D3) + red team Vety S.

Spusteni: nice python3 t3_cykly.py [N=100000] [KMAX=400]

1. Pro kazde d > 0, gcd(d,6) = 1, d <= 100, najde vsechny cykly T_d(n) = n/2, (3n+d)/2 na Z,
   jejichz prvek s nejmensi absolutni hodnotou ma |n| <= N (starty serazene podle |n|; trajektorie
   konci, kdyz |n| klesne pod |start|). Cyklus se zapornymi cleny = kladny cyklus 3x-d.
2. Pro kazdy cyklus se slovem W (K <= KMAX): vsechny reprezentace rotace W jako phi(C), |C| >= 3,
   semenna slozitost sigma(W) = min |X|+|Y|, porovnani s K/log2 3.
3. Red team: pro KAZDOU reprezentaci over D(W) | d * E*(X,Y) (Veta S) a pro min(a,b) >= 2 over,
   ze (K,U) splnuje (*) D^2 < d^2 2^(K-U) 3^U (Dusledek B). Kofaktor q = d E*/D (|q| = 1: mez tesna).
"""
import sys
from math import gcd, log2
from semena_lib import S, D, E, h, strip23, representations, canon_rot, is_primitive, cycle_word, T

N = int(sys.argv[1]) if len(sys.argv) > 1 else 100000
KMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 400
ALPHA = log2(3)


def find_cycles(d, N):
    cycles = {}
    unresolved = 0
    for m in range(1, N + 1):
        for n0 in (m, -m):
            if n0 % 2 == 0:
                continue                      # sudy start hned klesne
            n = n0
            seen = None
            steps = 0
            while True:
                n = T(n, d)
                steps += 1
                if abs(n) < m:
                    break
                if n == n0:
                    w = cycle_word(n0, d)
                    cycles[canon_rot(w)] = (n0, w)
                    break
                if steps > 3000:
                    if seen is None:
                        seen = set()
                    if n in seen or abs(n) > 10 ** 60 or steps > 200000:
                        if abs(n) > 10 ** 60 or steps > 200000:
                            unresolved += 1
                        break
                    seen.add(n)
    return cycles, unresolved


def admissible(K, U, d):
    Dv = 2 ** K - 3 ** U
    return Dv * Dv < d * d * 2 ** (K - U) * 3 ** U


ds = [d for d in range(1, 101) if gcd(d, 6) == 1]
total = 0
viol_S = 0
viol_B = 0
nreps_total = 0
nclass2 = 0
tight = []
rows = []
for d in ds:
    cyc, unres = find_cycles(d, N)
    for cw, (n0, w) in sorted(cyc.items(), key=lambda t: (len(t[0]), abs(t[1][0]))):
        K, U = len(w), w.count('1')
        Dv = D(w)
        sgn = '+' if n0 > 0 else '-'          # '+': kladny cyklus 3x+d, '-': kladny cyklus 3x-d
        assert n0 * Dv == d * S(w)
        total += 1
        if K > KMAX:
            rows.append((d, sgn, abs(n0), K, U, None, None, None, None))
            continue
        reps = representations(w)
        nreps_total += len(reps)
        best = None
        cls2 = 0
        for (r, X, Y, a, b) in reps:
            e = E(X, Y)
            if e == 0:
                continue
            es = strip23(e)
            if (d * es) % Dv != 0:
                viol_S += 1
                print('PORUSENI VETY S', d, n0, w, X, Y, a, b)
            q = d * es // Dv
            if min(a, b) >= 2:
                cls2 += 1
                nclass2 += 1
                if not admissible(K, U, d):
                    viol_B += 1
                    print('PORUSENI MEZE B', d, n0, w, X, Y, a, b)
            key = (len(X) + len(Y), abs(q))
            if best is None or key < best[0]:
                best = (key, X, Y, a, b, q)
            if abs(q) == 1:
                tight.append((d, sgn, abs(n0), w, X, Y, a, b, q))
        if best is None:
            rows.append((d, sgn, abs(n0), K, U, '-', '', '', 0))
        else:
            (_, X, Y, a, b, q) = best
            slack = h(X) + h(Y) - (log2(abs(Dv)) - log2(d))
            rows.append((d, sgn, abs(n0), K, U, len(X) + len(Y), f'({X},{Y},a={a},b={b},q={q})', f'{slack:.2f}', cls2))
    print(f'd={d}: {len(cyc)} cyklu (|min| <= {N}), neukoncenych trajektorii {unres}', flush=True)

print()
print('Tabulka: d, znamenko (+ kladny cyklus 3x+d, - kladny cyklus 3x-d), min|n|, K, U, sigma(W), K/log2(3),')
print('         semeno s nejmensim |X|+|Y| (a pri shode nejmensim |q|), rezerva v bitech h(X)+h(Y)-log2(|D|/d),')
print('         pocet reprezentaci s min(a,b) >= 2')
for row in rows:
    d, sgn, n0, K, U, sig, rep, slack, c2 = row
    if sig is None:
        print(f'{d:>3} {sgn} {n0:>7} K={K:>4} U={U:>4}  (K > {KMAX}, preskoceno)')
    else:
        print(f'{d:>3} {sgn} {n0:>7} K={K:>4} U={U:>4} sigma={sig!s:>4} K/a={K / ALPHA:7.2f} {rep} rezerva={slack} min(a,b)>=2: {c2}')

print()
print('Tesne reprezentace (|q| = 1, tj. |D| = d E*):')
for t in tight:
    print('  ', t)
print()
print(f'cyklu celkem {total}; reprezentaci {nreps_total}; s min(a,b)>=2: {nclass2}')
print(f'poruseni Vety S: {viol_S}; poruseni meze (*): {viol_B}')
