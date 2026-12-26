#!/usr/bin/env python3
"""Model 4 (hudba): cyklus jako uzavreny kruh temperovanych kvint.

Lichy krok n -> (3n+d)/2 = n * (3/2) * (1 + d/(3n)): cista kvinta 3/2,
temperovana o faktor (1 + d/(3n)) (zvysena pro d>0, snizena pro d<0).
Sudy krok n -> n/2: oktava dolu. Cyklus (k krok, u lichych) = u kvint
a (k-u) oktav, ktere se presne uzavrou:  prod (1 + d/(3 n_i)) = 2^k / 3^u.
Rozdil k*1200 - u*1901.955 centu je "koma" (pythagorejske pro k=19, u=12).

u kvint v kruhu = u-EDO (rovnomerne ladeni s u tony): kvinta EDO
ma (k-u)*1200/u centu. Pod primkou (2^k > 3^u) jsou kvinty EDO zvysene
-> svet 3n+1; nad primkou snizene -> svet 3n-1.

Spusteni: python3 m4_hudba.py   (par sekund)
"""
import math
import sys
from fractions import Fraction
from common import find_cycles

out = []


def P(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    out.append(s)


C = 1200 / math.log(2)        # centy na prirozeny logaritmus
FIFTH = C * math.log(1.5)     # 701.955 centu

P(f'Cista kvinta 3/2 = {FIFTH:.3f} centu.')
P()
P('1. Existujici cykly jako ladeni (kazda licha cast = jedna temperovana kvinta)')
for d in (1, -1, 5):
    for c in find_cycles(d=d, nmax=1000):
        k, u = len(c), sum(x % 2 for x in c)
        fifths = []
        for x in c:
            if x % 2:
                fifths.append(C * math.log(Fraction(3 * x + d, 2 * x)))
        comma = C * (k * math.log(2) - u * math.log(3))
        P(f'   3n{d:+d}, cyklus {c[0]} (k={k}, u={u}): {u} kvint, {k - u} oktav; koma {comma:+.2f} c;'
          f' kvinty v centech: ' + ', '.join(f'{f:.1f}' for f in fifths))

P()
P('2. Nejlepsi aproximace k/u (sblizene a vedlejsi zlomky log_2 3 + 1 ... tj. 2^k ~ 3^u)')
P('   u = pocet kvint (EDO), k-u = oktav; strana; kvinta EDO; temperovani na kvintu;')
P('   "prumerny ton" N: kdyby vsechny liche cleny byly N, u*ln(1+1/(3N)) = |delta|;')
P('   mez min. clenu: 3n+1: n_min <= u/(3 delta);  3n-1: n_min <= (u/|delta| + 1)/3')
P('   k       u   strana  kvinta EDO [c]  odchylka [c]   N          mez n_min    log2(mez)')
import mpmath
mpmath.mp.dps = 80
L23 = mpmath.log(3) / mpmath.log(2)
# retezovy zlomek log_2 3 a vsechny jednostranne nejlepsi aproximace k/u
# (sblizene a vedlejsi zlomky) s u <= UMAX
UMAX = 10 ** 12
cf = []
x = L23
for _ in range(40):
    a = int(mpmath.floor(x))
    cf.append(a)
    x = 1 / (x - a)
P('   retezovy zlomek log_2 3 = [' + ', '.join(map(str, cf[:20])) + ', ...]')
pm2, qm2, pm1, qm1 = 0, 1, 1, 0
cands = []
for a in cf:
    for t in range(1, a + 1):
        pk, qk = t * pm1 + pm2, t * qm1 + qm2
        if qk > UMAX:
            break
        cands.append((qk, pk))
    pm2, qm2, pm1, qm1 = pm1, qm1, a * pm1 + pm2, a * qm1 + qm2
    if qm1 > UMAX:
        break
rows = []
rec = {'+': mpmath.inf, '-': mpmath.inf}
for (u, k) in sorted(set(cands)):
    if u < 1:
        continue
    delta = k * mpmath.log(2) - u * mpmath.log(3)
    side = '+' if delta > 0 else '-'
    if abs(delta) < rec[side]:
        rec[side] = abs(delta)
        rows.append((k, u, side, float(delta)))
VER = 2 ** 71
first_ok = {}
for (k, u, side, delta) in rows:
    edo = (k - u) * 1200 / u
    dev = edo - FIFTH
    N = 1 / (3 * math.expm1(abs(delta) / u))
    if side == '+':
        bound = u / (3 * delta)
    else:
        bound = (u / abs(delta) + 1) / 3
    if side not in first_ok and bound >= VER:
        first_ok[side] = (k, u)
    if u < 10 ** 7:
        P(f'   {k:<7} {u:<7} {"3n+1" if side == "+" else "3n-1":6} {edo:12.4f}  {dev:+11.5f}  {N:12.4g}  {bound:12.4g}  {math.log2(bound):7.2f}')
P()
P('3. Prvni jednostranne nejlepsi aproximace, u ktere mez n_min presahne overeni 2^71:')
for s, (k, u) in first_ok.items():
    P(f'   strana {s}: k = {k}, u = {u} ')
P('   (pro uplne vylouceni vsech mensich k je treba osetrit i ne-rekordni dvojice (k,u): standardni krok)')
P('   (Tohle je znama Eliahouova / Simons-de Wegerova cesta, jen v hudebnim jazyce.)')

with open(__file__.replace('.py', '_results.txt'), 'w') as f:
    f.write('\n'.join(out) + '\n')
