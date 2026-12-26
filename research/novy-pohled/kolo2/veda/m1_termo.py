#!/usr/bin/env python3
"""Model 1 (termodynamika a statisticka mechanika).

Energie E = ln n. Krok: E' = E - w + q, kde
   prace  w = ln 2 (sudy krok),  w = ln 2 - ln 3 (lichy krok)   [nezavisi na d]
   teplo  q = 0 (sudy),          q = ln(1 + d/(3n)) (lichy)      [znamenko = znamenko d]
Prvni zakon na cyklu: Q = W = k ln2 - u ln3. Druhy zakon: realny zustatek
R_j = n_j 2^j / 3^{u_j} = n_0 e^{Q_j} je monotonni (roste pro d=+1, klesa pro d=-1).

Statisticka mechanika: "particni funkce" Z = sum pres slova 1/|D| (pravdepodobnost,
ze D | S) = heuristicky ocekavany pocet cyklu. Pocitame zvlast pod primkou (3n+1)
a nad primkou (3n-1). Entropie slova ~ H(log_3 2) = 0.9496 bitu/krok,
"energie" ln|D| ~ 1 bit/krok -> volna energie 0.0504 bitu/krok > 0.

Spusteni: nice python3 m1_termo.py   (asi 1-2 minuty)
"""
import math
import sys
from fractions import Fraction
from common import T, find_cycles, S_of_word

out = []


def P(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    out.append(s)
    sys.stdout.flush()


LN2, LN3 = math.log(2), math.log(3)

# ------------------------------------------------------------ 1. prvni zakon
P('1. Prvni zakon na cyklech: prod (3n_i+d)/(3n_i) = 2^k/3^u presne; teplo Q = prace W')
for d in (1, -1, 5):
    for c in find_cycles(d=d, nmax=5000):
        od = [x for x in c if x % 2]
        k, u = len(c), len(od)
        prod = Fraction(1)
        for x in od:
            prod *= Fraction(3 * x + d, 3 * x)
        W = k * LN2 - u * LN3
        P(f'   d={d:+d} cyklus {c[0]:>4}: k={k:>2} u={u:>2}  prod == 2^k/3^u: {prod == Fraction(2 ** k, 3 ** u)}'
          f'  W = Q = {W:+.6f}  (znamenko Q = znamenko d: {(W > 0) == (d > 0)})')

# ------------------------------------------------------------ 2. druhy zakon
P()
P('2. Druhy zakon: R_j monotonni pro vsechna n0 <= 3000, 300 kroku')
for d in (1, -1):
    ok = True
    for n0 in range(1, 3001):
        n, u = n0, 0
        R = Fraction(n0)
        for j in range(300):
            if n % 2:
                u += 1
            n = T(n, d)
            Rn = Fraction(n * 2 ** (j + 1), 3 ** u)
            if (d == 1 and Rn < R) or (d == -1 and Rn > R):
                ok = False
            R = Rn
    P(f'   d={d:+d}: R_j {"neklesa" if d == 1 else "neroste"} vzdy: {ok}')

# ------------------------------------------------------------ 3. Jarzynski
P()
P('3. Jarzynskiho rovnost presne: prumer e^{-W_K} = prumer 3^u/2^K pres zbytky mod 2^K = 1')
for K in (4, 8, 12, 16):
    for d in (1, -1):
        tot = 0
        for r in range(1 << K):
            x, u = r, 0
            for _ in range(K):
                if x % 2:
                    u += 1
                x = T(x, d)
            tot += 3 ** u
        P(f'   K={K:>2} d={d:+d}: sum 3^u = {tot} = 4^K: {tot == 4 ** K}')
P(f'   Jensen: <W> = K*(ln2 - ln3/2) = K*{LN2 - LN3 / 2:.5f} > 0 (prumerna "disipace", stejna pro obe znamenka)')

# ------------------------------------------------------------ 4. particni funkce
P()
P('4. Particni funkce: heuristicky ocekavany pocet cyklu = sum L(k,u)/|D| po stranach primky')
P('   L(k,u) = pocet Lyndonovych slov (primitivnich nahrdelniku); okno 1/2 < 3^u/2^k < 2;')
P('   |D| = 1 (vynucene cykly: (2,1) pod, (1,1),(3,2) nad) zapocteno zvlast.')


def mobius(n):
    res, p, m = 1, 2, n
    while p * p <= m:
        if m % p == 0:
            m //= p
            if m % p == 0:
                return 0
            res = -res
        p += 1
    if m > 1:
        res = -res
    return res


def log_lyndon(k, u):
    g = math.gcd(k, u)
    tot = 0
    for dd in range(1, g + 1):
        if g % dd == 0:
            mu = mobius(dd)
            if mu:
                tot += mu * math.comb(k // dd, u // dd)
    return (math.log(tot) - math.log(k)) if tot > 0 else None


def log_absD(k, u):
    D = abs(2 ** k - 3 ** u)
    return math.log(D) if D > 0 else None, D


KMAX = 4000
Ep = Em = 0.0
contrib = []
checkpoints = {}
for k in range(1, KMAX + 1):
    u0 = int(k * LN2 / LN3)
    for u in (u0 - 1, u0, u0 + 1, u0 + 2):
        if u < 1 or u > k:
            continue
        r = u * LN3 - k * LN2
        if abs(r) > LN2:
            continue
        lD, D = log_absD(k, u)
        if D == 1:
            continue
        lL = log_lyndon(k, u)
        if lL is None:
            continue
        val = math.exp(lL - lD)
        if 2 ** k > 3 ** u:
            Ep += val
        else:
            Em += val
        contrib.append((val, k, u, '+' if 2 ** k > 3 ** u else '-'))
    if k in (10, 20, 30, 50, 100, 200, 500, 1000, 2000, 4000):
        checkpoints[k] = (Ep, Em)
for k, (a, b) in checkpoints.items():
    P(f'   do k={k:>4}: E_+ (pod primkou, 3n+1) = {a:.5f},  E_- (nad primkou, 3n-1) = {b:.5f}')
contrib.sort(reverse=True)
P('   nejvetsi prispevky (hodnota, k, u, strana):')
for v, k, u, s in contrib[:12]:
    P(f'      {v:.4f}  k={k:>3} u={u:>3} strana {s}  |D| = {abs(2 ** k - 3 ** u)}')
P('   skutecnost: pod primkou zadny nevynuceny cyklus (overeno do 2^71), nad primkou 1 (k=11, |D|=139).')

# presna verze s podminkou velikosti x_w = S/|D| >= 1 pro k <= 20
P()
P('   Presne do k=20 se zapoctenim podminky velikosti S >= |D| (cyklus musi mit prvky >= 1):')


def lyndon_words(k):
    w = [-1]
    res = []
    while w:
        w[-1] += 1
        m = len(w)
        if m == k:
            res.append(tuple(w))
        while len(w) < k:
            w.append(w[len(w) - m])
        while w and w[-1] == 1:
            w.pop()
    return res


Hp = Hm = 0.0
Np = Nm = 0
for k in range(1, 21):
    for w in lyndon_words(k):
        u = sum(w)
        if u == 0:
            continue
        D = 2 ** k - 3 ** u
        if abs(D) == 1:
            continue
        S = S_of_word(w)
        if S < abs(D):
            continue
        if D > 0:
            Hp += 1 / D
            Np += 1
        else:
            Hm += 1 / abs(D)
            Nm += 1
P(f'   pod primkou: {Np} slov s S >= D, heuristika E_+ = {Hp:.4f};  nad primkou: {Nm} slov, E_- = {Hm:.4f}')

# ------------------------------------------------------------ 5. bonus 3n+5
P()
P('5. Bonus 3n+5: podminka D | 5 S, heuristika sum L * gcd(5,D)/|D| (bez S >= |D|), do k = 40')
E5p = E5m = 0.0
for k in range(1, 41):
    for u in range(1, k + 1):
        D = 2 ** k - 3 ** u
        if abs(D) <= 5:
            continue
        lL = log_lyndon(k, u)
        if lL is None:
            continue
        val = math.exp(lL) * math.gcd(5, abs(D)) / abs(D)
        if abs(3 ** u / 2 ** k - 1) > 0.5:
            continue
        if D > 0:
            E5p += val
        else:
            E5m += val
P(f'   E_+ = {E5p:.4f}, E_- = {E5m:.4f} (vynucene |D| in {{1,5}} vynechany)')
c5 = find_cycles(d=5, nmax=5000)
P('   skutecne kladne cykly 3n+5 (min, k, u, D):',
  [(c[0], len(c), sum(x % 2 for x in c), 2 ** len(c) - 3 ** sum(x % 2 for x in c)) for c in c5])

with open(__file__.replace('.py', '_results.txt'), 'w') as f:
    f.write('\n'.join(out) + '\n')
