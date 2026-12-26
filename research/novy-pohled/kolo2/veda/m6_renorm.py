#!/usr/bin/env python3
"""Model 6 (renormalizace): je znamenko poplatku 'relevantni' na velkych meritkach?

Hrubnuti: cislo n = 2^K q + r. Presne (Terras): T^K(2^K q + r) = 3^{u(r)} q + T^K(r).
Na urovni zbytku je obraz 3n+1 a 3n-1 zrcadlovy: paritni vektor zbytku r pro +1
je paritni vektor zbytku -r pro -1 (overime).

Merime, kde se znamenko projevi na skutecne dynamice:
  sigma(n) = prvni t s T^t(n) < n       (stopping time)
  kappa(n) = prvni t s 3^{u_t} < 2^t    (koeficientovy stopping time, zavisi jen na paritach)
Veta (snadna): pro d=+1 je sigma >= kappa, pro d=-1 je sigma <= kappa.
Podil n v [2^s, 2^{s+1}) se sigma != kappa ukazuje, jak rychle znamenko 'odumira'.

Spusteni: nice python3 m6_renorm.py  (asi 2-4 minuty)
"""
import sys
from common import T

out = []


def P(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    out.append(s)
    sys.stdout.flush()


def parity_vector(r, K, d):
    v = []
    x = r
    for _ in range(K):
        v.append(x % 2)
        x = T(x, d)
    return tuple(v)


P('1. Zrcadlo na urovni zbytku: Q_{+1}(r) = Q_{-1}(2^K - r) pro vsechna r mod 2^K')
for K in (4, 8, 12, 16):
    M = 1 << K
    ok = all(parity_vector(r, K, 1) == parity_vector((M - r) % M, K, -1) for r in range(M))
    P(f'   K={K:>2}: {ok}')

P()
P('2. sigma vs kappa (do 200000 kroku; inf = nikdy)')
LIMIT = 100000


def sig_kap(n, d):
    x = n
    u = 0
    p2 = 1
    p3 = 1
    sig = None
    kap = None
    for t in range(1, LIMIT):
        if x % 2:
            u += 1
            p3 *= 3
        x = T(x, d)
        p2 *= 2
        if sig is None and x < n:
            sig = t
        if kap is None and p3 < p2:
            kap = t
        if sig is not None and kap is not None:
            break
        if t > 3000 and sig is None and kap is None:
            break
    return sig, kap


for d in (1, -1):
    viol = 0
    bad_examples = []
    P(f'   d={d:+d}:')
    for s in range(1, 21):
        lo, hi = 1 << s, 1 << (s + 1)
        neq = 0
        for n in range(lo, hi):
            sg, kp = sig_kap(n, d)
            sg = sg if sg is not None else 10 ** 9
            kp = kp if kp is not None else 10 ** 9
            if (d == 1 and sg < kp) or (d == -1 and sg > kp):
                viol += 1
            if sg != kp:
                neq += 1
                if len(bad_examples) < 12:
                    bad_examples.append((n, sg if sg < 10 ** 9 else 'inf', kp if kp < 10 ** 9 else 'inf'))
        P(f'      s={s:>2}: podil n v [2^s,2^(s+1)) se sigma != kappa: {neq}/{hi - lo} = {neq / (hi - lo):.2e}')
    P(f'      poruseni nerovnosti (d=+1: sigma>=kappa, d=-1: sigma<=kappa): {viol}')
    P(f'      priklady (n, sigma, kappa): {bad_examples}')

with open(__file__.replace('.py', '_results.txt'), 'w') as f:
    f.write('\n'.join(out) + '\n')
