"""Nezavisla kontrola zpravy hloubka-2 (oponent). Spusteni: nice python3 nezavisla_kontrola_overeni.py

Zamerne NEpouziva semena_lib.py (vlastni S, D, Christoffelova slova a hledani reprezentaci hrubou silou).

 1. Christoffelova slova: kazdy rozklad C = C1 C2 na dve dolni Christoffelova slova; C2 C1 se lisi
    od C1 C2 jen prohozenim jedne sousedni dvojice 01 -> 10 (vsechna gcd(a,b)=1, a+b <= 40).
 2. Reprezentace hrubou silou: rotace W = phi(C), C = christ(a,b), |C| >= 3, X, Y neprazdna;
    porovnani s representations() ze semena_lib na nahodnych slovech (jen pro kontrolu jejich funkce).
 3. Pripustna (K,U) pro |d| = 1 z nerovnosti D^2 < d^2 2^(K-U) 3^U, U <= 3000, vlastni pruchod.
 4. d = +-1: vsechna slova s pripustnymi (K,U), cele n, a trida min(a,b) >= 2, E != 0 hrubou silou.
 5. Retezovy zlomek log2 3 pri dvou presnostech (mpmath 3000 a 4000 bitu), nejvetsi clen pro q_n < 10^36.
 6. Red team Vety S a Dusledku B: cykly 3x+d pro 1 <= |d| <= 301 (n v Z), K <= 34, reprezentace hrubou silou.
 7. Konkretni tvrzeni: cyklus 17 (3n-1) = phi(001), X = 1110, Y = 001, E = 139 = |D|; cykly 23, 187, 347
    cisla 3x+5; cyklus 319 cisla 3x+13.
 8. Kontrola "opravy (a)" (repo-styl Terras + Lemma M s presnym oknem |X|+|Y| <= K/2): jaka mez na K vyjde.
"""
import random
import sys
from math import gcd, log, log2, ceil
from itertools import combinations

random.seed(7)


def S(w):
    u = w.count('1')
    s, i = 0, 0
    for p, c in enumerate(w):
        if c == '1':
            s += 3 ** (u - 1 - i) * 2 ** p
            i += 1
    return s


def D(w):
    return 2 ** len(w) - 3 ** w.count('1')


def E(X, Y):
    return S(Y + X) - S(X + Y)


def star(x):
    x = abs(x)
    while x and x % 2 == 0:
        x //= 2
    while x and x % 3 == 0:
        x //= 3
    return x


def christ(a, b):
    # dolni Christoffelovo slovo jako cesta pod primkou y = b x / a (nezavisly zapis)
    out = []
    y = 0
    for i in range(1, a + b + 1):
        # krok: 1, pokud (pocet jednicek+1)*(a+b) <= i*b
        if (y + 1) * (a + b) <= i * b:
            out.append('1')
            y += 1
        else:
            out.append('0')
    return ''.join(out)


def is_christ(w):
    a, b = w.count('0'), w.count('1')
    if a == 0 or b == 0:
        return len(w) == 1
    return gcd(a, b) == 1 and christ(a, b) == w


fails = 0


def check(c, msg):
    global fails
    if not c:
        fails += 1
        if fails < 30:
            print('FAIL', msg)


# 1
n1 = 0
for L in range(2, 41):
    for a in range(1, L):
        b = L - a
        if gcd(a, b) != 1:
            continue
        C = christ(a, b)
        splits = [(C[:s], C[s:]) for s in range(1, L) if is_christ(C[:s]) and is_christ(C[s:])]
        check(len(splits) >= 1, ('1 bez rozkladu', C))
        for C1, C2 in splits:
            R = C2 + C1
            diff = [i for i in range(L) if R[i] != C[i]]
            check(len(diff) == 2 and diff[1] == diff[0] + 1 and C[diff[0]:diff[0] + 2] == '01', ('1', C1, C2))
            n1 += 1
print(f'1. rozkladu C = C1C2 (a+b <= 40): {n1}; C2C1 = C1C2 s jednim prohozenim 01->10')


def reps_brute(W, need_min2=False):
    """Vsechny (r, X, Y, a, b): rotace W o r = phi(christ(a,b), X, Y), a+b >= 3."""
    K = len(W)
    rots = [W[r:] + W[:r] for r in range(K)]
    out = []
    for a in range(1, K):
        for b in range(1, K):
            if a + b < 3 or gcd(a, b) != 1 or a + b > K:
                continue
            if need_min2 and min(a, b) < 2:
                continue
            C = christ(a, b)
            for lx in range(1, K):
                rest = K - a * lx
                if rest < b or rest % b:
                    continue
                ly = rest // b
                for r, Wr in enumerate(rots):
                    X = Wr[:lx]          # C zacina 0
                    Y = Wr[K - ly:]      # C konci 1
                    if ''.join(X if c == '0' else Y for c in C) == Wr:
                        out.append((r, X, Y, a, b))
    return out


# 2 (porovnani s knihovnou agenta)
sys.path.insert(0, '.')
try:
    from semena_lib import representations
    n2 = 0
    for t in range(400):
        X = ''.join(random.choice('01') for _ in range(random.randint(1, 5)))
        Y = ''.join(random.choice('01') for _ in range(random.randint(1, 5)))
        a = random.randint(1, 6)
        b = random.randint(1, 6)
        if gcd(a, b) != 1 or a + b < 3:
            continue
        W = ''.join(X if c == '0' else Y for c in christ(a, b))
        r0 = random.randrange(len(W))
        W = W[r0:] + W[:r0]
        mine = set(reps_brute(W))
        theirs = set(representations(W))
        check(mine == theirs, ('2', W, len(mine), len(theirs)))
        n2 += 1
    print(f'2. reprezentace hrubou silou = representations() agenta na {n2} nahodnych slovech')
except ImportError:
    print('2. semena_lib nenalezena, preskoceno')


# 3
def admissible(K, U, d):
    Dv = 2 ** K - 3 ** U
    return Dv != 0 and Dv * Dv < d * d * 2 ** (K - U) * 3 ** U


adm = {}
for dabs in (1, 5, 13):
    lst = []
    for U in range(1, 3001):
        k0 = (3 ** U).bit_length()   # 2^(k0-1) <= 3^U < 2^k0
        for K in range(max(U, k0 - 8), k0 + 8):
            if admissible(K, U, dabs):
                lst.append((K, U))
    adm[dabs] = lst
    print(f'3. |d|={dabs}: pripustnych (K,U) s U <= 3000: {len(lst)}, max U = {max(u for _, u in lst)}, '
          f'max K = {max(k for k, _ in lst)}, max K pro D>0 = {max(k for k, u in lst if 2**k > 3**u)}')
print('   |d|=1:', adm[1])

# 4
found = {}
nw = 0
for K, U in adm[1]:
    Dv = D('0' * K) if U == 0 else 2 ** K - 3 ** U
    for ones in combinations(range(K), U):
        w = ['0'] * K
        for i in ones:
            w[i] = '1'
        w = ''.join(w)
        nw += 1
        s = S(w)
        if s % Dv == 0:
            c = min(w[r:] + w[:r] for r in range(K))
            found.setdefault(c, set()).add(s // Dv)
print(f'4. d=+-1: slov {nw}; cyklicka slova s celym n (pro 3x+1; 3x-1 ma -n):')
for c, ns in sorted(found.items(), key=lambda t: len(t[0])):
    r2 = [t for t in reps_brute(c, need_min2=True) if E(t[1], t[2]) != 0]
    print(f'   {c}: n = {sorted(ns)}; reprezentaci s min(a,b)>=2 a E!=0: {len(r2)}')
    check(len(r2) == 0, ('4', c))

# 5
try:
    from mpmath import mp, mpf, log as mlog, floor as mfloor

    def cf(bits):
        mp.prec = bits
        x = mlog(3) / mlog(2)
        out = []
        p1, p0, q1, q0 = 1, 0, 0, 1
        while True:
            a = int(mfloor(x))
            out.append(a)
            p1, p0 = a * p1 + p0, p1
            q1, q0 = a * q1 + q0, q1
            if q1 > 10 ** 40:
                return out
            x = 1 / (x - a)

    c1, c2 = cf(3000), cf(4000)
    check(c1 == c2, '5 retezovy zlomek zavisi na presnosti')
    # q_n a nasledujici clen
    q1, q0 = 0, 1
    mx = 0
    qs = []
    for i, a in enumerate(c1):
        q1, q0 = a * q1 + q0, q1
        qs.append(q1)
    for i in range(len(c1) - 1):
        if qs[i] < 10 ** 36:
            mx = max(mx, c1[i + 1])
    print(f'5. retezovy zlomek log2 3 ({len(c1)} clenu, shoda 3000/4000 bitu: {c1 == c2}); '
          f'nejvetsi a_(n+1) pro q_n < 10^36: {mx}')
except ImportError:
    print('5. mpmath chybi')


# 6
def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2


def cycles(d, N, KMAX):
    res = {}
    for m in range(1, N + 1):
        for n0 in (m, -m):
            n = n0
            for _ in range(4 * KMAX):
                n = T(n, d)
                if abs(n) < m or n == n0:
                    break
            if n != n0:
                continue
            w = []
            n = n0
            while True:
                w.append('1' if n % 2 else '0')
                n = T(n, d)
                if n == n0:
                    break
            w = ''.join(w)
            if len(w) <= KMAX:
                res[min(w[r:] + w[:r] for r in range(len(w)))] = n0
    return res


ncyc = nrep = nB = vS = vB = 0
inclass = []
for d in range(1, 302, 2):
    if d % 3 == 0:
        continue
    cyc = cycles(d, 3000, 34)
    for w, n0 in cyc.items():
        ncyc += 1
        K, U = len(w), w.count('1')
        Dv = D(w)
        for (r, X, Y, a, b) in reps_brute(w):
            e = E(X, Y)
            if e == 0:
                continue
            nrep += 1
            if (d * star(e)) % Dv:
                vS += 1
                print('PORUSENI S', d, n0, w, X, Y, a, b)
            if min(a, b) >= 2:
                nB += 1
                if not admissible(K, U, d):
                    vB += 1
                    print('PORUSENI B', d, n0, w, X, Y, a, b)
                inclass.append((d, n0, K, U))
print(f'6. cykly 3x+d, d <= 301 kladne liche nedelitelne 3, n v Z, |min| <= 3000, K <= 34: {ncyc} cyklu,'
      f' {nrep} reprezentaci s E != 0, z toho {nB} s min(a,b) >= 2; poruseni S: {vS}, poruseni B: {vB}')
print('   max U ve tride min(a,b)>=2:', max(u for *_, u in inclass) if inclass else None,
      '; cykly ve tride s d <= 13:', sorted({(d, n0, K, U) for d, n0, K, U in inclass if d <= 13}))

# 7
w17 = '00011110111'
X, Y = '1110', '001'
phi = X + X + Y
print('7. cyklus 17 (3n-1): phi(001) =', phi, 'je rotace', w17, ':', phi in (w17 + w17),
      '; E =', E(X, Y), '; D =', D(w17))
for d, n0 in ((5, 23), (5, 187), (5, 347), (13, 319)):
    w = []
    n = n0
    while True:
        w.append('1' if n % 2 else '0')
        n = T(n, d)
        if n == n0:
            break
    w = ''.join(w)
    r2 = [t for t in reps_brute(w, need_min2=True) if E(t[1], t[2]) != 0]
    print(f'   3x+{d}, cyklus {n0}: slovo {w}, K = {len(w)}, U = {w.count("1")}, D = {D(w)}, '
          f'reprezentaci s min(a,b)>=2: {len(r2)}' + (f', priklad {r2[0]}' if r2 else ''))

# 8: oprava (a) bez (b): x - (|X|+|Y|) <= log2(x/(3 Lambda)), |X|+|Y| <= K/2,
#    log2(1/Lambda) <= 163 (T0022, x < 10^36), K = ceil(x log2 3) (nejhorsi pripad pro mez)
best = 0
for x in range(1, 20000):
    K = ceil(x * log2(3))
    if x - K / 2 <= log2(x / 3) + 163:
        best = x
print(f'8. oprava (a) sama (Terras + Lemma M + T0022, okno <= K/2): nevyloucena x <= {best}, '
      f'tj. K <= {ceil(best * log2(3))}')

print('CHYB CELKEM:', fails)
