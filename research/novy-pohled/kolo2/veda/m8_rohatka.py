#!/usr/bin/env python3
"""Model 8 (fyzika: rohatka a zapadka). Znamenko d jako smer jednocestneho ventilu.

Pro start n a cas t: T^t(n) = (3^{u_t} n + d S_t) / 2^t, kde S_t >= 0 zavisi jen na
paritach (S_t = 0, dokud nebyl lichy krok).
  sigma(n) = prvni t >= 1 s T^t(n) < n        (skutecny pokles)
  kappa(n) = prvni t >= 1 s 3^{u_t} < 2^t      (pokles "koeficientu", jen podle parit)
Veta (dokazana v README): d > 0  =>  sigma >= kappa;   d < 0  =>  sigma <= kappa.
Duvod: T^t(n) - n = ((3^u - 2^t) n + d S_t) / 2^t a d S_t ma znamenko d.

Terrasova domnenka o koeficientovem stopping time (CST) pro 3n+1: sigma = kappa pro n >= 2.
Pro d > 0 z ni plyne, ze minimum kazdeho cyklu je jen n = 1 (u minima cyklu je sigma = oo,
ale kappa <= delka cyklu). Pro d < 0 je "zrcadlova CST" (sigma = kappa) s cykly slucitelna.

Pocitame:
 1. nerovnosti a vyjimky z rovnosti sigma = kappa pro d in {+-1, +-5, +-7, +-11}, n < 2^17
 2. nejtesnejsi pripady pro d = +1 (max T^kappa(n)/n) a d = -1 (min T^t(n)/n, t < kappa)
 3. tridovy test (vsechny tridy n mod 2^kappa s kappa <= K): CST pro d = +1, +5
    a zrcadlova CST pro d = -1.

Spusteni: nice python3 m8_rohatka.py [K]   (K = hloubka tridoveho testu, vychozi 32; asi 2 minuty)
"""
import sys
from fractions import Fraction
from common import T

out = []


def P(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    out.append(s)
    sys.stdout.flush()


INF = 10 ** 9


def sig_kap(n, d, limit=5000):
    x, u, p2, p3 = n, 0, 1, 1
    sig = kap = None
    for t in range(1, limit):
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
    return (sig if sig is not None else INF), (kap if kap is not None else INF)


# ------------------------------------------------------------------ 1
NMAX = 1 << 17
P(f'1. sigma vs kappa pro 2 <= n < 2^17 (oo = do 5000 kroku nenastalo)')
for d in (1, -1, 5, -5, 7, -7, 11, -11):
    viol = 0
    exc = []
    for n in range(2, NMAX):
        s, k = sig_kap(n, d)
        if (d > 0 and s < k) or (d < 0 and s > k):
            viol += 1
        if s != k:
            exc.append((n, 'oo' if s == INF else s, 'oo' if k == INF else k))
    P(f'   d={d:+d}: poruseni vety: {viol};  vyjimek z sigma=kappa: {len(exc)};  prvnich 12 (n, sigma, kappa): {exc[:12]}')
    if exc:
        P(f'          nejvetsi vyjimka n = {exc[-1][0]}; vyjimky se sigma = oo: {sum(1 for e in exc if e[1] == "oo")}')

# ------------------------------------------------------------------ 2
P()
P('2. Nejtesnejsi pripady')
P('   d=+1: r(n) = T^kappa(n)/n  (CST <=> r(n) < 1); maximum v oknech [2^s, 2^(s+1))')
for s in range(2, 19, 2):
    best = (Fraction(0), None, None)
    for n in range(1 << s, 1 << (s + 1)):
        x, u, p2, p3 = n, 0, 1, 1
        for t in range(1, 5000):
            if x % 2:
                u += 1
                p3 *= 3
            x = T(x, 1)
            p2 *= 2
            if p3 < p2:
                break
        r = Fraction(x, n)
        if r > best[0]:
            best = (r, n, t)
    P(f'      s={s:>2}: max r = {float(best[0]):.6f} pri n = {best[1]}, kappa = {best[2]}')
P('   d=-1: q(n) = min_{1 <= t < kappa} T^t(n)/n  (zrcadlova CST <=> q(n) >= 1); minimum v oknech')
for s in range(2, 19, 2):
    best = (Fraction(10 ** 9), None, None)
    for n in range(1 << s, 1 << (s + 1)):
        x, u, p2, p3 = n, 0, 1, 1
        for t in range(1, 3000):
            if x % 2:
                u += 1
                p3 *= 3
            x = T(x, -1)
            p2 *= 2
            if p3 < p2:
                break
            r = Fraction(x, n)
            if r < best[0]:
                best = (r, n, t)
    P(f'      s={s:>2}: min q = {float(best[0]):.6f} pri n = {best[1]}, t = {best[2]}')

# ------------------------------------------------------------------ 3


CYC_M1 = {1, 5, 7, 10, 17, 25, 37, 55, 82, 41, 61, 91, 136, 68, 34}   # prvky cyklu 3n-1


def class_test(d, K):
    """Projde vsechny tridy r mod 2^t (stromem), dokud nenastane kappa nebo t = K.
    Pro d > 0 v listu (kappa = t) testuje CST: n_min (2^t - 3^u) > d S.
    Pro d < 0 v kazdem vnitrnim uzlu (3^u > 2^t) testuje T^t(n) >= n pro n_min.
    n_min = nejmensi n >= 2 ve tride (staci: podminka je monotonni v n).
    Vraci (pocet listu, protipriklady, nejhorsi podil (citatel, jmenovatel, n, t),
    pocet otevrenych trid v hloubce K, uzly s rovnosti T^t(n) = n)."""
    stack = []
    leaves = 0
    bad = []
    wn, wd, wnmin, wt = 0, 1, None, None       # nejhorsi podil wn/wd < 1
    equal = set()
    open_at_K = 0
    for r in (0, 1):
        # (t, r, u, 3^u, S, y = T^t(r), 2^t); r je zbytek mod 2^(t+1)
        stack.append((0, r, 0, 1, 0, r, 1))
    while stack:
        t, r, u, p3, S, y, p2 = stack.pop()
        if y % 2 == 0:
            y2, u2, p32, S2 = y // 2, u, p3, S
        else:
            y2, u2, p32, S2 = (3 * y + d) // 2, u + 1, 3 * p3, 3 * S + p2
        t2, p22 = t + 1, 2 * p2
        nmin = r if r >= 2 else r + p22
        if p32 < p22:                       # kappa = t2
            leaves += 1
            if d > 0:
                # CST: nmin (2^t - 3^u) > d S  <=>  T^kappa(nmin) < nmin
                num, den = d * S2, nmin * (p22 - p32)
                if den <= num:
                    bad.append((nmin, t2))
                elif num * wd > wn * den:
                    wn, wd, wnmin, wt = num, den, nmin, t2
            continue
        if d < 0:
            # T^t2(n) - n = ((3^u - 2^t) n + d S) / 2^t >= 0  <=>  n (3^u - 2^t) >= -d S
            num, den = -d * S2, nmin * (p32 - p22)
            if den < num:
                bad.append((nmin, t2))
            elif den == num:
                equal.add((nmin, t2))
            elif nmin not in CYC_M1 and num * wd > wn * den:
                wn, wd, wnmin, wt = num, den, nmin, t2
        if t2 >= K:
            open_at_K += 1
            continue
        # rozvetveni: tridy r a r + 2^t2 mod 2^(t2+1); y pro r + 2^t2 je y2 + 3^u2
        stack.append((t2, r, u2, p32, S2, y2, p22))
        stack.append((t2, r + p22, u2, p32, S2, y2 + p32, p22))
    return leaves, bad, (wn, wd, wnmin, wt), open_at_K, sorted(equal)


P()
KDEEP = int(sys.argv[1]) if len(sys.argv) > 1 else 32
P('3. Tridovy test pres vsechny tridy n mod 2^t do hloubky K')
for d, K in ((1, KDEEP), (5, 27), (-1, KDEEP)):
    leaves, bad, worst, open_K, equal = class_test(d, K)
    bad.sort()
    if d > 0:
        P(f'   d={d:+d}, K={K}: tridy s kappa <= K: {leaves}; protipriklady CST (n, kappa): {len(bad)} {bad[:20]}')
        P(f'          nejhorsi podil d S / (n_min (2^kappa - 3^u)) mezi proslymi tridami = {worst[0] / worst[1]:.6f}'
          f' (trida n_min = {worst[2]}, kappa = {worst[3]})')
    else:
        P(f'   d={d:+d}, K={K}: listu (kappa <= K): {leaves}, otevrenych trid v hloubce K: {open_K};'
          f' protipriklady zrcadlove CST (n, t): {len(bad)} {bad[:20]}')
        P(f'          rovnost T^t(n) = n (navrat cyklu) v uzlech (n, t): {equal[:10]}')
        P(f'          nejhorsi podil -d S / (n_min (3^u - 2^t)) < 1 mezi uzly s n_min mimo cykly = {worst[0] / worst[1]:.6f}'
          f' (n_min = {worst[2]}, t = {worst[3]})')
    for (n, t) in bad[:6]:
        s, k = sig_kap(n, d)
        P(f'          kontrola primo: n={n}: sigma={s if s < INF else "oo"}, kappa={k if k < INF else "oo"}')

with open(__file__.replace('.py', '_results.txt'), 'w') as f:
    f.write('\n'.join(out) + '\n')
