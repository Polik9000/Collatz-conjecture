#!/usr/bin/env python3
"""Model 7 (biologie): strom predchudcu jako populace, cykly jako druhy.

Predchudci m: vzdy 2m; navic (2m - d)/3, kdyz je cele a liche (m = -d mod 3, tj.
m = 2 mod 3 pro d=+1, m = 1 mod 3 pro d=-1). Typy podle zbytku mod 3:
Leslieho matice (typy 1, 2; typ 0 je 'neplodny') ma vlastni cislo 4/3 pro obe znamenka.

a) velikost generaci G_C(t) stromu kazdeho cyklu C a konstanta c_C = G_C(t)/(4/3)^t
b) podil povodi (basin share) cyklu v dyadickych oknech [2^s, 2^{s+1}) -
   "souteziva koexistence" druhu u 3n-1 a 3n+5, "monopol" u 3n+1
c) test hypotezy: podil povodi ~ c_C / sum c

Spusteni: nice python3 m7_populace.py  (asi 2-4 minuty)
"""
import sys
from common import T, find_cycles

out = []


def P(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    out.append(s)
    sys.stdout.flush()


def preds(m, d):
    res = [2 * m]
    if (2 * m - d) % 3 == 0:
        x = (2 * m - d) // 3
        if x % 2 == 1 and x > 0:
            res.append(x)
    return res


TGEN = 42
SMAX = 22

for d in (1, -1, 5):
    cycles = find_cycles(d=d, nmax=5000)
    cycset = {x: c[0] for c in cycles for x in c}
    P(f'=== d = {d:+d}: cykly (minima) {[c[0] for c in cycles]}')
    # a) generace
    cs = {}
    for c in cycles:
        gen = [x for x in c]
        seen = set(c)
        G = []
        cur = set()
        for x in c:
            for p in preds(x, d):
                if p not in seen:
                    cur.add(p)
        for t in range(1, TGEN + 1):
            G.append(len(cur))
            seen |= cur
            nxt = set()
            for x in cur:
                for p in preds(x, d):
                    if p not in seen:
                        nxt.add(p)
            cur = nxt
        cs[c[0]] = G[-1] / (4 / 3) ** TGEN
        P(f'   cyklus {c[0]:>4}: G(t) pro t=10,20,30,{TGEN}: {G[9]}, {G[19]}, {G[29]}, {G[-1]};  '
          f'G({TGEN})/G({TGEN - 1}) = {G[-1] / G[-2]:.4f};  c = G/(4/3)^t = {cs[c[0]]:.4f}')
    tot_c = sum(cs.values())
    # b) povodi
    N = 1 << (SMAX + 1)
    label = bytearray(N)   # 0 = nezname, jinak index cyklu + 1
    idx = {c[0]: i + 1 for i, c in enumerate(cycles)}
    counts = {s: [0] * len(cycles) for s in range(SMAX + 1)}
    for n in range(1, N):
        if n in cycset:
            label[n] = idx[cycset[n]]
        else:
            x = n
            steps = 0
            while True:
                x = T(x, d)
                steps += 1
                if x < n:
                    label[n] = label[x]
                    break
                if x in cycset:
                    label[n] = idx[cycset[x]]
                    break
                if steps > 100000:
                    raise RuntimeError(f'draha {n} je prilis dlouha')
        s = n.bit_length() - 1
        counts[s][label[n] - 1] += 1
    P('   podily povodi v oknech [2^s, 2^(s+1)):')
    for s in (4, 8, 12, 16, 18, 20, 22):
        tot = sum(counts[s])
        P(f'      s={s:>2}: ' + ', '.join(f'{c[0]}: {counts[s][i] / tot:.4f}' for i, c in enumerate(cycles)))
    P('   hypoteza "podil ~ c": ' + ', '.join(f'{m}: {cs[m] / tot_c:.4f}' for m in cs))

with open(__file__.replace('.py', '_results.txt'), 'w') as f:
    f.write('\n'.join(out) + '\n')
