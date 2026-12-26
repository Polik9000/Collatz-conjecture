#!/usr/bin/env python3
"""Nezavisle overeni nekolika tvrzeni ze zpravy veda/README.md (oponent).

A. M8: pocet trid s kappa <= 32 nezavisle (dynamicke programovani na (t, u)).
B. M8: hypoteza "pomer rho(n) = d S / (n (2^kappa - 3^u)) <= 1/2" (README, Co z toho plyne, bod 4)
       primo pro vsechna 2 <= n < 2^NB (kappa libovolne, ne jen <= 32).
C. M8: veta 8.2 na vsech nalezenych protiprikladech CST pro d = +5, +7, +11 (n < 2^17).
D. M8: presne 3^94/2^149 a r(432923).
E. M1: "presna" heuristika do k = 20 s podminkou velikosti. README bere S(w) >= |D| jen pro
       jednu rotaci (Lyndonovo slovo). Spravne je: VSECHNY prvky cyklu >= 1, tj. min pres rotace.
F. M3: znamenko driftu pocitane z PRESNEHO p (README tiskne drift z numerickeho p).
G. M9: rozklad primitivnich cyklu 3x+-q na "vynucene" (|D| = q, tedy x = S) a ostatni;
       pocet malych hodnot |2^k - 3^u| na obou stranach primky (s 1 <= u <= k).
H. M8: veta 8.2 + prima kontrola => CST pro vsechna n s kappa(n) pod hranici K*.
I. M1: robustnost asymetrie E_+ > E_- pri vynechani malych k.

Spusteni: nice python3 m_overeni.py [NB]   (vychozi NB = 22; asi 5-10 minut)
Vystup: m_overeni_results.txt
"""
import math
import sys
import itertools
from fractions import Fraction

import sympy

sys.path.insert(0, __file__.rsplit('/', 1)[0])
from common import T, find_cycles, S_of_word  # noqa: E402

out = []


def P(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    out.append(s)
    sys.stdout.flush()


NB = int(sys.argv[1]) if len(sys.argv) > 1 else 22

# ------------------------------------------------------------------ A
P('A. Pocet paritnich vektoru (= trid n mod 2^t) s kappa = t, nezavisle pres DP na (t, u)')
# stav: pocet vektoru delky t s 3^{u_s} >= 2^s pro vsechna 1 <= s <= t (jeste nezastavenych), podle u
alive = {0: 1}           # t = 0
leaves_total = 0
for t in range(1, 33):
    new = {}
    leaves_t = 0
    for u, c in alive.items():
        for b in (0, 1):
            u2 = u + b
            if 3 ** u2 < 2 ** t:
                leaves_t += c
            else:
                new[u2] = new.get(u2, 0) + c
    alive = new
    leaves_total += leaves_t
P(f'   soucet pres t <= 32: {leaves_total}  (README: 9 003 202)')
P(f'   otevrenych trid v hloubce 32: {sum(alive.values())}  (README pro d = -1: 41 347 483)')

# ------------------------------------------------------------------ B
P()
P(f'B. Hypoteza rho(n) <= 1/2 pro d = +1, vsechna 2 <= n < 2^{NB} (kappa libovolne)')
worst = []
over_half = []
for n in range(2, 1 << NB):
    x, u, p2, p3, S = n, 0, 1, 1, 0
    while True:
        if x & 1:
            S = 3 * S + p2
            u += 1
            p3 *= 3
            x = (3 * x + 1) >> 1
        else:
            x >>= 1
        p2 <<= 1
        if p3 < p2:
            break
    # rho = S / (n (2^kappa - 3^u)); CST <=> rho < 1
    num, den = S, n * (p2 - p3)
    if 2 * num > den:
        over_half.append((n, p2.bit_length() - 1, num / den))
    if len(worst) < 10 or num * worst[-1][2] > worst[-1][1] * den:
        worst.append((n, num, den, p2.bit_length() - 1))
        worst.sort(key=lambda w: -Fraction(w[1], w[2]))
        worst = worst[:10]
P(f'   pocet n s rho(n) > 1/2: {len(over_half)}')
P(f'   prvnich 15 (n, kappa, rho): {[(a, b, round(c, 4)) for a, b, c in over_half[:15]]}')
P('   10 nejvetsich rho (n, kappa, rho):')
for (n, num, den, k) in worst:
    P(f'      n = {n:>8}, kappa = {k:>3}, rho = {num / den:.6f}')

# ------------------------------------------------------------------ C
P()
P('C. Veta 8.2 (n <= d u/(3 delta_kappa)) na protiprikladech CST pro d = +5, +7, +11, 2 <= n < 2^17')
for d in (5, 7, 11):
    bad = []
    for n in range(2, 1 << 17):
        x, u, p2, p3, S = n, 0, 1, 1, 0
        t = 0
        while True:
            if x % 2:
                S = 3 * S + p2
                u += 1
                p3 *= 3
            x = T(x, d)
            p2 *= 2
            t += 1
            if p3 < p2:
                break
            if t > 20000:
                break
        if p3 < p2 and n * (p2 - p3) <= d * S:      # CST selze v n (T^kappa(n) >= n)
            delta = t * math.log(2) - u * math.log(3)
            bound = d * u / (3 * delta)
            bad.append((n, t, u, round(bound, 1), n <= bound))
    P(f'   d=+{d}: {len(bad)} selhani; vsechna splnuji mez: {all(b[4] for b in bad)}; (n, kappa, u, mez): '
      f'{[b[:4] for b in bad][:12]}')

# ------------------------------------------------------------------ D
P()
P('D. Presne hodnoty pro n = 432923 (README: "3^94/2^149 ~ 0,9906 a poplatek prida jen 0,0001")')
n = 432923
x, u, p2, p3 = n, 0, 1, 1
while True:
    if x % 2:
        u += 1
        p3 *= 3
    x = T(x, 1)
    p2 *= 2
    if p3 < p2:
        break
coef = Fraction(p3, p2)
r = Fraction(x, n)
P(f'   kappa = {p2.bit_length() - 1}, u = {u}, 3^u/2^kappa = {float(coef):.7f}, r = T^kappa(n)/n = {float(r):.7f},'
  f' poplatek r - 3^u/2^kappa = {float(r - coef):.2e}')

# ------------------------------------------------------------------ E
P()
P('E. M1: heuristika sum 1/|D| do k = 20 s ruznymi podminkami velikosti')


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


acc = {key: [0.0, 0.0, 0, 0] for key in ('jen Lyndon S>=|D| (README)', 'min pres rotace >= |D| (vsechny prvky >= 1)',
                                          'min pres rotace >= |D| a okno 1/2<3^u/2^k<2')}
by_k = {}
for k in range(1, 21):
    for w in lyndon_words(k):
        u = sum(w)
        if u == 0:
            continue
        D = 2 ** k - 3 ** u
        if abs(D) == 1:
            continue
        S0 = S_of_word(w)
        side = 0 if D > 0 else 1
        if S0 >= abs(D):
            a = acc['jen Lyndon S>=|D| (README)']
            a[side] += 1 / abs(D)
            a[2 + side] += 1
        Smin = min(S_of_word(w[i:] + w[:i]) for i in range(k))
        if Smin >= abs(D):
            a = acc['min pres rotace >= |D| (vsechny prvky >= 1)']
            a[side] += 1 / abs(D)
            a[2 + side] += 1
            by_k.setdefault(k, [0.0, 0.0])[side] += 1 / abs(D)
            if abs(u * math.log(3) - k * math.log(2)) < math.log(2):
                a = acc['min pres rotace >= |D| a okno 1/2<3^u/2^k<2']
                a[side] += 1 / abs(D)
                a[2 + side] += 1
for key, (ep, em, nP, nM) in acc.items():
    P(f'   {key:48s}: pod primkou {nP:>6} slov, E_+ = {ep:.4f};  nad primkou {nM:>6} slov, E_- = {em:.4f}')
P('   prispevky (spravna podminka) po k: ' + ', '.join(f'k={k}: +{v[0]:.3f}/-{v[1]:.3f}' for k, v in sorted(by_k.items()) if v[0] + v[1] > 0.01))

# ------------------------------------------------------------------ F
P()
P('F. M3: drift p ln3 - ln2 z PRESNEHO p (j = 2, 3, 4) proti numerickemu p z README')


def stationary(j, e):
    M = 1 << j
    M2 = M >> 1
    Pm = sympy.zeros(M, M)
    for r in range(M):
        f = (r // 2) % M2 if r % 2 == 0 else ((3 * r + e[r]) // 2) % M2
        Pm[r, f] += sympy.Rational(1, 2)
        Pm[r, f + M2] += sympy.Rational(1, 2)
    ns = (Pm.T - sympy.eye(M)).nullspace()
    if len(ns) != 1:
        return None
    w = ns[0] / sum(ns[0])
    return sum(w[r] for r in range(1, M, 2))


L3 = sympy.log(3)
L2 = sympy.log(2)
for j in (2, 3, 4):
    odd = list(range(1, 1 << j, 2))
    near = []
    for signs in itertools.product((1, -1), repeat=len(odd)):
        e = dict(zip(odd, signs))
        p = stationary(j, e)
        if p is None:
            continue
        drift = sympy.N(p * L3 - L2, 30)
        if abs(drift) < 0.002:
            near.append((''.join('+' if s == 1 else '-' for s in signs), str(p), float(drift)))
    P(f'   j={j}: pravidla s |drift| < 0,002: {near}')
P(f'   kontrola: 53/84 * ln3 - ln2 = {float(sympy.N(sympy.Rational(53, 84) * L3 - L2, 30)):+.3e};'
  f' log_3 2 = {float(sympy.N(L2 / L3, 20)):.7f} < 53/84 = {53 / 84:.7f}')

# ------------------------------------------------------------------ G
P()
P('G. M9: kolik primitivnich cyklu je "vynucenych" (|D| = q, pak x = S) a male hodnoty |D|')
qs = [q for q in range(1, 102) if math.gcd(q, 6) == 1]
tot = {'+': [0, 0], '-': [0, 0]}
for q in qs:
    for sgn in (1, -1):
        d = sgn * q
        cs = [c for c in find_cycles(d=d, nmax=3000 * q, maxsteps=20000) if c[0] > 0 and math.gcd(c[0], q) == 1]
        for c in cs:
            k, u = len(c), sum(x % 2 for x in c)
            D = abs(2 ** k - 3 ** u)
            key = '+' if sgn > 0 else '-'
            if D == q:
                tot[key][0] += 1
            else:
                tot[key][1] += 1
P(f'   strana +q: vynucenych {tot["+"][0]}, ostatnich {tot["+"][1]};  strana -q: vynucenych {tot["-"][0]}, ostatnich {tot["-"][1]}')
P(f'   prumer bez vynucenych: +q {tot["+"][1] / len(qs):.3f}, -q {tot["-"][1] / len(qs):.3f}')
for X in (101, 10 ** 4, 10 ** 8, 10 ** 16):
    pos = neg = 0
    kmax = int(math.log2(X)) + 2
    for k in range(1, 4 * kmax):
        for u in range(1, k + 1):
            D = 2 ** k - 3 ** u
            if 1 < D <= X:
                pos += 1
            elif 1 < -D <= X:
                neg += 1
    P(f'   dvojic (k, u), 1 <= u <= k, s 1 < D <= {X:.0e}: pod primkou {pos}, nad primkou {neg}, pomer {pos / max(neg, 1):.2f}')
P('   (heuristicky pomer pro velke X: log2(3)/(log2(3) - 1) = %.3f)' % (math.log2(3) / (math.log2(3) - 1)))

# ------------------------------------------------------------------ H
P()
P('H. Veta 8.2 + prima kontrola malych n => CST pro vsechna n s kappa(n) < K* (README tuto kombinaci nevyuziva)')
import mpmath
mpmath.mp.dps = 40
LN2m, LN3m = mpmath.log(2), mpmath.log(3)
for (d, N, popis) in ((1, 1 << NB, f'd=+1, prima kontrola rho<1 pro 2 <= n < 2^{NB} (oddil B)'),
                      (-1, 1 << 21, 'd=-1, prima kontrola sigma=kappa pro n < 2^21 (m6_renorm)')):
    first_bad = None
    u = 0
    worst = 0
    for t in range(1, 200001):
        while 3 ** (u + 1) < 2 ** t:
            u += 1
        # u = nejvetsi s 3^u < 2^t (strana pod primkou), u+1 = nejmensi s 3^(u+1) > 2^t
        if d > 0:
            delta = t * LN2m - u * LN3m
            bound = u / (3 * delta)
        else:
            uu = u + 1
            delta = abs(t * LN2m - uu * LN3m)
            bound = (uu / delta + uu) / 3
        if bound >= N:
            first_bad = (t, int(bound))
            break
        worst = max(worst, float(bound))
    P(f'   {popis}: mez z vety 8.2 je < N pro vsechna t < {first_bad[0]} (max mez {worst:.4g});'
      f' prvni t s mezi >= N: t = {first_bad[0]} (mez {first_bad[1]})')
P('   Dusledek: CST (resp. zrcadlova CST) plati pro vsechna n s kappa(n) (resp. t) pod touto hranici, nejen do 32.')

# ------------------------------------------------------------------ I
P()
P('I. M1: robustnost asymetrie E_+ > E_- (okno 1/2 < 3^u/2^k < 2, jako README), soucet jen pres k >= K0')


def lyndon_count(k, u):
    g = math.gcd(k, u)
    tot = 0
    for dd in range(1, g + 1):
        if g % dd == 0:
            mu = int(sympy.mobius(dd))
            tot += mu * math.comb(k // dd, u // dd)
    return tot // k


for K0 in (1, 6, 9, 12, 20, 30, 50):
    Ep = Em = 0.0
    for k in range(K0, 1500):
        u0 = int(k * math.log(2) / math.log(3))
        for u in (u0 - 1, u0, u0 + 1, u0 + 2):
            if u < 1 or u > k or abs(u * math.log(3) - k * math.log(2)) > math.log(2):
                continue
            D = 2 ** k - 3 ** u
            if abs(D) == 1:
                continue
            l = lyndon_count(k, u)
            if l == 0:
                continue
            v = math.exp(math.log(l) - math.log(abs(D)))
            if D > 0:
                Ep += v
            else:
                Em += v
    P(f'   k >= {K0:>2}: E_+ = {Ep:.4f}, E_- = {Em:.4f}  ({"+ vic" if Ep > Em else "- vic"})')

with open(__file__.replace('.py', '_results.txt'), 'w') as f:
    f.write('\n'.join(out) + '\n')
