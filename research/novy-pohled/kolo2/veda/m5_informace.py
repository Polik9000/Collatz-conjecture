#!/usr/bin/env python3
"""Model 5 (informatika, teorie informace, castice a diry).

a) Remiza pri zaokrouhleni: v promenne y = n + d je
      G_d(y) = 3y/2 (y sude),  (y + d)/2 (y liche),
   tj. 3n+1 a 3n-1 se lisi JEN pravidlem, kam zaokrouhlit y/2 pri remize.
b) Castice a diry: kladne n ma konecne mnoho jednickovych bitu (castic),
   zaporne n konecne mnoho nul (der). Pro zaporne x = -1-h je
   T_{+1}(x) = -1 - G_{-1}(h): 3n+1 na dirach = 3n-1 (v posunute promenne).
c) Informacni bilance: T je na Z_2 presne 2:1 (1 bit/krok se zapomene),
   na N ma vstupni stupen 1 nebo 2 (prumer 4/3); velikost se meni
   o log2(3/2) nebo -1 bit; poplatek pridava log2(1 + d/(3n)) bitu.
d) "Vysvetlene bity": pro kazde Lyndonovo slovo je cast |D| delici S
   mira "skoro-cyklu": b(w) = log2 gcd(S,D) / log2 |D|; cyklus <=> b = 1.

Spusteni: nice python3 m5_informace.py   (asi 1-2 minuty)
"""
import math
import sys
from common import T, S_of_word

out = []


def P(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    out.append(s)
    sys.stdout.flush()


def G(y, d):
    return 3 * y // 2 if y % 2 == 0 else (y + d) // 2


P('a) Konjugace s pravidlem remizy (n <= 10^6):')
okp = all(G(n + 1, 1) == T(n, 1) + 1 for n in range(1, 10 ** 6))
okm = all(G(n - 1, -1) == T(n, -1) - 1 for n in range(1, 10 ** 6))
P(f'   G_+(n+1) = T_+(n) + 1: {okp};   G_-(n-1) = T_-(n) - 1: {okm}')
line = '   G_+ = "pul nahoru", G_- = "pul dolu"; cykly:'
for d in (1, -1):
    cyc = set()
    for y0 in range(0, 3000):
        seen = {}
        y = y0
        for i in range(2000):
            if y in seen:
                c = [z for z, j in seen.items() if j >= seen[y]]
                cyc.add(min(c))
                break
            seen[y] = i
            y = G(y, d)
    line += f'  G_{"+" if d > 0 else "-"}: minima cyklu {sorted(cyc)}'
P(line)

P()
P('b) Castice a diry: pro zaporne x = -1 - h plati T_+(x) = -1 - G_-(h)  (|x| <= 10^6):')
okh = all(T(-1 - h, 1) == -1 - G(h, -1) for h in range(0, 10 ** 6))
P(f'   {okh}  -> dynamika der u 3n+1 je presne dynamika 3n-1 v promenne h = n - 1.')
P('   (Kladna cisla = konecne mnoho castic, zaporna = konecne mnoho der; zamena castic a der')
P('    = symetrie n -> -1-n, ktera vymeni pravidlo remizy nahoru za dolu.)')

P()
P('c) Informacni bilance')
for d in (1, -1):
    indeg = {}
    N = 3 * 10 ** 5
    for n in range(1, 2 * N):
        m = T(n, d)
        if m <= N:
            indeg[m] = indeg.get(m, 0) + 1
    vals = [indeg.get(m, 0) for m in range(1, N + 1)]
    P(f'   d={d:+d}: prumerny vstupni stupen na [1,{N}] = {sum(vals) / N:.5f} (4/3 = 1.33333), '
      f'podil vrcholu se 2 predchudci = {sum(1 for v in vals if v == 2) / N:.5f}')
P(f'   Velikost: lichy krok +{math.log2(1.5):.5f} bitu, sudy -1 bit; prumer (stejne pravdepodobne) '
  f'{0.5 * math.log2(0.75):+.5f} bitu/krok.')
P('   Poplatek na cyklu = sum log2(1 + d/(3n_i)) = k - u log2 3 bitu:')
for (d, c) in ((1, [1, 2]), (-1, [1]), (-1, [5, 7, 10]),
               (-1, [17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34])):
    k, u = len(c), sum(x % 2 for x in c)
    P(f'      d={d:+d} cyklus {c[0]}: {k - u * math.log2(3):+.5f} bitu na obeh ({k} bitu paritniho slova)')
# hypoteticky velky cyklus 3n+1
k, u = 114208327604, 72057431991
import mpmath
mpmath.mp.dps = 50
delta_bits = float(k - u * mpmath.log(3) / mpmath.log(2))
P(f'   Hypoteticky cyklus 3n+1 s k = {k}: poplatek = {delta_bits:.3e} bitu na {k} bitu slova;')
P(f'   slovo je urceno minimem (< 2^72), tj. komprimovatelne na < 72 + 37 bitu: pomer < {109 / k:.1e}.')

P()
P('d) Vysvetlene bity b(w) = log2 gcd(S,D)/log2|D| pro vsechna Lyndonova slova delky <= 20, |D| > 1')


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


best = {'+': [], '-': []}
hist = {'+': [0] * 11, '-': [0] * 11}
cnt = {'+': 0, '-': 0}
for k in range(2, 21):
    for w in lyndon_words(k):
        u = sum(w)
        if u == 0:
            continue
        D = 2 ** k - 3 ** u
        if abs(D) <= 1:
            continue
        # symetricke okno u primky: |D| < 2^(k-1), tj. 1/2 < 3^u/2^k < 3/2
        if 2 * abs(D) >= 2 ** k:
            continue
        S = S_of_word(w)
        g = math.gcd(S, abs(D))
        b = math.log2(g) / math.log2(abs(D))
        s = '+' if D > 0 else '-'
        cnt[s] += 1
        hist[s][min(10, int(b * 10))] += 1
        best[s].append((b, k, u, abs(D), g, ''.join(map(str, w))))
for s in '+-':
    best[s].sort(reverse=True)
    P(f'   strana {s} ({"3n+1" if s == "+" else "3n-1"}): {cnt[s]} slov s |D| < 2^(k-1); histogram b po desetinach:', hist[s])
    for (b, k, u, D, g, w) in best[s][:5]:
        P(f'      b = {b:.3f}  k={k} u={u} |D|={D} gcd={g}  w={w}')

with open(__file__.replace('.py', '_results.txt'), 'w') as f:
    f.write('\n'.join(out) + '\n')
