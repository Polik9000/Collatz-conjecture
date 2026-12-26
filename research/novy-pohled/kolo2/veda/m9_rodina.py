#!/usr/bin/env python3
"""Model 9 (ekologie/statistika rodiny): primitivni cykly 3x+q a 3x-q.

Cyklus zobrazeni T_q (x -> x/2, (3x+q)/2) s prvky x je "primitivni", kdyz gcd(x, q) = 1.
(Kdyz g = gcd(x, q) > 1, deli g vsechny prvky cyklu a cyklus je g-nasobkem cyklu T_{q/g}.)
Pro q nesoudelne s 6 porovnavame pocet kladnych primitivnich cyklu pro +q a -q.

Entropicky odhad: slov s danou delkou k a u lichymi kroky je binom(k, u). Tesne pod primkou
(u = floor(k log_3 2), strana 3x+q) je jich (u+1)/(k-u) ~ 1.71-krat vic nez tesne nad ni.

Spusteni: nice python3 m9_rodina.py   (asi 10 sekund)
"""
import math
import sys
from common import find_cycles

out = []


def P(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    out.append(s)
    sys.stdout.flush()


L = math.log(2) / math.log(3)
P('1. Pomer poctu slov tesne pod a tesne nad primkou: binom(k,u)/binom(k,u+1) = (u+1)/(k-u), u = floor(k log_3 2)')
for k in (10, 100, 1000, 10 ** 6):
    u = int(k * L)
    P(f'   k={k:>7}: u={u}, pomer = {(u + 1) / (k - u):.4f}')
P(f'   limita log_3 2 / (1 - log_3 2) = {L / (1 - L):.4f}')

P()
QMAX = 101
qs = [q for q in range(1, QMAX + 1) if math.gcd(q, 6) == 1]
P(f'2. Kladne cykly 3x+q a 3x-q, q <= {QMAX}, gcd(q,6)=1, minimum cyklu <= 3000 q')
P('   q   | vse +q  prim +q | vse -q  prim -q | primitivni minima (+q) | primitivni minima (-q)')
tp = tm = 0
pp = []
pm = []
for q in qs:
    cp = [c for c in find_cycles(d=q, nmax=3000 * q, maxsteps=20000) if c[0] > 0]
    cm = [c for c in find_cycles(d=-q, nmax=3000 * q, maxsteps=20000) if c[0] > 0]
    prp = [c for c in cp if math.gcd(c[0], q) == 1]
    prm = [c for c in cm if math.gcd(c[0], q) == 1]
    pp.append(len(prp))
    pm.append(len(prm))
    P(f'   {q:>3} | {len(cp):>5} {len(prp):>7} | {len(cm):>5} {len(prm):>7} | '
      f'{[c[0] for c in prp][:8]} | {[c[0] for c in prm][:8]}')
n = len(qs)
P(f'   prumer primitivnich: +q {sum(pp) / n:.3f}, -q {sum(pm) / n:.3f}  (pres {n} hodnot q)')
P(f'   prumer pro q > 1:    +q {sum(pp[1:]) / (n - 1):.3f}, -q {sum(pm[1:]) / (n - 1):.3f}')
P(f'   q=1: +1 ma {pp[0]} primitivnich cyklu (poradi mezi vsemi q: {sorted(pp).index(pp[0]) + 1}. nejmensi z {n}),'
  f' -1 ma {pm[0]} (pocet q s vice primitivnimi cykly na strane -: {sum(1 for x in pm if x > pm[0])})')
P(f'   pocet q s nejvyse 1 primitivnim cyklem: +q {sum(1 for x in pp if x <= 1)}, -q {sum(1 for x in pm if x <= 1)}')
P(f'   pocet q bez primitivniho cyklu: +q {sum(1 for x in pp if x == 0)}, -q {sum(1 for x in pm if x == 0)}')

with open(__file__.replace('.py', '_results.txt'), 'w') as f:
    f.write('\n'.join(out) + '\n')
