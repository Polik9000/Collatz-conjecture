#!/usr/bin/env python3
"""Model 2 (ekonomie): +1 jako poplatek, -1 jako sleva.

A. zaokrouhleni: (3n+1)/2 = ceil(3n/2), (3n-1)/2 = floor(3n/2) pro liche n
B. "rozvaha" cyklu: sum(sudych) - sum(lichych) = d*u, a druhy moment
C. aritmeticky vs geometricky prumer (volatility drag), presne na blocich 2^K
D. sipka casu: cyklus 3n+1 = soucet minulych poplatku (konverguje v R i Q_3),
   cyklus 3n-1 = soucet budoucich slev (konverguje v R i Q_2)
E. realny zustatek R_j = 2^j n_j / a^{u_j}: 3n+1 -> nekonecno, 3n-1 cyklus -> 0,
   5n+1 (divergentni draha 7) -> konecna limita R_inf (bonus d)
F. rodina 3x+q: prumerny pocet kladnych a zapornych cyklu pres q

Spusteni: nice python3 m2_ekonomie.py  (asi 2-3 minuty)
"""
import math
import sys
from fractions import Fraction
from common import T, find_cycles, S_of_word, v_p

out = []


def P(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    out.append(s)
    sys.stdout.flush()


# ---------------------------------------------------------------- A
P('A. Zaokrouhleni')
ok = all((3 * n + 1) // 2 == -((-3 * n) // 2) and (3 * n - 1) // 2 == (3 * n) // 2
         for n in range(1, 10 ** 6, 2))
P('   (3n+1)/2 = ceil(3n/2) a (3n-1)/2 = floor(3n/2) pro vsechna licha n < 10^6:', ok)

# ---------------------------------------------------------------- B
P()
P('B. Rozvaha cyklu: sum_sude - sum_liche = d*u ; 3*sum_sude n^2 = 5*sum_liche n^2 + 6d*sum_liche n + d^2 u')
allcyc = {}
for d in (1, -1, 5, -5, 7, -7, 11, 13):
    cycs = find_cycles(d=d, nmax=3000 if abs(d) > 1 else 20000)
    allcyc[d] = cycs
    for c in cycs:
        ev = [x for x in c if x % 2 == 0]
        od = [x for x in c if x % 2 == 1]
        u = len(od)
        b1 = sum(ev) - sum(od) == d * u
        b2 = 3 * sum(x * x for x in ev) == 5 * sum(x * x for x in od) + 6 * d * sum(od) + d * d * u
        P(f'   d={d:+d}: cyklus min {c[0]:>5}, k={len(c):>3}, u={u:>3}: '
          f'sum_sude-sum_liche = {sum(ev) - sum(od):+d} (= d*u: {b1}), druhy moment: {b2}')

# ---------------------------------------------------------------- C
P()
P('C. Prumer posunu na bloku [2^K q, 2^K (q+1)): Delta_K(d) = mean T^K(n) - mean n (nezavisi na q)')
sym_ok = True
for K in range(1, 13):
    row = []
    for d in (1, -1):
        M = 1 << K
        tot = Fraction(0)
        for r in range(M):
            x = r
            for _ in range(K):
                x = T(x, d)
            tot += x
        delta = tot / M - Fraction(M - 1, 2)
        row.append(delta)
    # kontrola nezavislosti na q pro jedno q
    q = 12345
    chk = []
    for d in (1, -1):
        M = 1 << K
        tot = 0
        for r in range(M):
            x = M * q + r
            for _ in range(K):
                x = T(x, d)
            tot += x
        chk.append(Fraction(tot, M) - (M * q + Fraction(M - 1, 2)))
    P(f'   K={K:>2}: Delta(+1) = {str(row[0]):>8} = {float(row[0]):7.4f},  Delta(-1) = {str(row[1]):>8} = {float(row[1]):7.4f}'
      f'   (q=12345 stejne: {chk == row})')
    sym_ok = sym_ok and (row[0] + row[1] == 1 - Fraction(1, 2 ** K))
P(f'   Zrcadlo: Delta_K(+1) + Delta_K(-1) = 1 - 2^-K pro vsechna K <= 12: {sym_ok}')
# presna stredni hodnota poplatkove casti d*S(w)/2^K pres vsechna slova delky K
for K in (1, 2, 3, 5, 8, 12):
    tot = Fraction(0)
    for r in range(1 << K):
        w = [(r >> i) & 1 for i in range(K)]
        tot += S_of_word(w)
    P(f'   K={K:>2}: prumer S(w)/2^K pres vsech 2^K slov = {tot / (1 << K) / (1 << K)}  (K/4 = {Fraction(K, 4)})')
# geometricky prumer
P('   geometricky prumer T^K(n)/n pro n v [2^40, 2^40 + 2^14), K = 14:')
for d in (1, -1):
    N0 = 1 << 40
    s = 0.0
    M = 1 << 14
    for r in range(M):
        n = N0 + r
        x = n
        for _ in range(14):
            x = T(x, d)
        s += math.log(x / n)
    P(f'     d={d:+d}: mean log(T^14 n / n) = {s / M:+.5f}, ocekavano 14*0.5*ln(3/4) = {14 * 0.5 * math.log(0.75):+.5f}')

# ---------------------------------------------------------------- D
P()
P('D. Sipka casu: hodnota cyklu jako soucet poplatku')
P('   minuly soucet  n_0 = sum_{m>=1, krok -m lichy} (d/2) * prod_{s=-m+1}^{-1} mu_s   (mu = 3/2 lichy, 1/2 sudy)')
P('   budouci soucet n_0 = -d * sum_{t>=0, krok t lichy} 2^t / 3^(u_t+1)          (u_t = pocet lichych kroku pred t)')


def past_partial(cyc, d, M):
    k = len(cyc)
    # kroky pred n_0: index -1 -> cyc[k-1], ...
    s = Fraction(0)
    prod = Fraction(1)
    for m in range(1, M + 1):
        x = cyc[(-m) % k]
        if x % 2 == 1:
            s += Fraction(d, 2) * prod
            prod *= Fraction(3, 2)
        else:
            prod *= Fraction(1, 2)
    return s


def future_partial(cyc, d, M):
    k = len(cyc)
    s = Fraction(0)
    u = 0
    for t in range(M):
        x = cyc[t % k]
        if x % 2 == 1:
            s += Fraction(2 ** t, 3 ** (u + 1))
            u += 1
    return -d * s


for d in (1, -1, 5):
    for c in allcyc[d]:
        k, u = len(c), sum(x % 2 for x in c)
        side = 'pod primkou (2^k > 3^u)' if 2 ** k > 3 ** u else 'nad primkou (3^u > 2^k)'
        n0 = c[0]
        M = 40 * k
        pp = past_partial(c, d, M)
        fp = future_partial(c, d, M)
        P(f'   d={d:+d} cyklus {n0} (k={k}, u={u}, {side}), M={M} kroku:')
        P(f'      minuly:  realna chyba {float(abs(pp - n0)):.3e}, v_3(n0 - soucet) = {v_p(n0 - pp, 3)}')
        P(f'      budouci: realna hodnota {float(fp):.4e} (n0 = {n0}), v_2(n0 - soucet) = {v_p(n0 - fp, 2)}')

# ---------------------------------------------------------------- E
P()
P('E. Realny zustatek R_j = 2^j n_j / a^{u_j} (inflaci ocisteny zustatek)')


def R_track(n0, d, a, J, every):
    n = n0
    u = 0
    rows = []
    for j in range(J + 1):
        if j % every == 0:
            rows.append((j, n, Fraction(2 ** j * n, a ** u)))
        if n % 2:
            u += 1
        n = T(n, d, a)
    return rows


for (n0, d, a) in ((27, 1, 3), (27, -1, 3), (7, 1, 5)):
    P(f'   start {n0}, zobrazeni ({a}n{d:+d})/2:')
    for (j, n, R) in R_track(n0, d, a, 400, 50):
        P(f'      j={j:>4}  n_j = {str(n)[:22]:>22}{"..." if len(str(n)) > 22 else "   "}  R_j = {float(R):.10g}')

# presnejsi limita R_inf pro 5n+1 z 7 a kontrola F_j
P('   5n+1 z n=7: limita R_inf (presne zlomky, 3000 kroku) a "zbytek" F_j = x_j - n_j, x_j = R_inf * 5^{u_j}/2^j')
n = 7
u = 0
Rs = []
seq = []
for j in range(3001):
    Rs.append(Fraction(2 ** j * n, 5 ** u))
    seq.append((n, u))
    if n % 2:
        u += 1
    n = T(n, 1, 5)
Rinf = Rs[-1]
P(f'      R_1000 = {float(Rs[1000]):.15f}, R_2000 = {float(Rs[2000]):.15f}, R_3000 = {float(Rs[3000]):.15f}')
P(f'      |R_3000 - R_2000| = {float(abs(Rs[3000] - Rs[2000])):.3e}')
Fs = []
for j in range(0, 2000):
    nj, uj = seq[j]
    xj = Rinf * Fraction(5 ** uj, 2 ** j)
    Fs.append(float(xj - nj))
rel = [Fs[j] / seq[j][0] for j in range(2000)]
P(f'      F_j pro j < 2000: min {min(Fs):.4f}, max {max(Fs):.4f}; vzdy F_j > 0, tj. n_j = x_j - F_j < x_j')
P(f'      relativni F_j / n_j: max {max(rel):.4f}, max pro j >= 200: {max(rel[200:]):.3e}')
P('   2-adicky je tataz rada rovna -n_0 (Lagariasova inverze); realne dava R_inf - n_0 > 0.')

# ---------------------------------------------------------------- F
P()
P('F. Rodina 3x+q (q = +-1 mod 6): prumerny pocet kladnych cyklu pro +q a pro -q')
P('   presne: cykly 3x+q <-> racionalni cykly 3x+1 se jmenovatelem delicim q;')
P('   A_+ = sum pres Lyndonova slova pod primkou gcd(S,D)/|D|, A_- totez nad primkou.')


def lyndon_words(k):
    """Duvalova generace binarnich Lyndonovych slov delky presne k."""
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


KF = 22
Ap = Fraction(0)
Am = Fraction(0)
Ap_f = 0.0
Am_f = 0.0
rows = []
for k in range(1, KF + 1):
    ap = 0.0
    am = 0.0
    for w in lyndon_words(k):
        u = sum(w)
        if u == 0:
            continue
        D = 2 ** k - 3 ** u
        S = S_of_word(w)
        g = math.gcd(S, abs(D))
        val = g / abs(D)
        if D > 0:
            ap += val
        else:
            am += val
    Ap_f += ap
    Am_f += am
    rows.append((k, ap, am, Ap_f, Am_f))
for (k, ap, am, cp, cm) in rows:
    P(f'   k={k:>2}: prispevek A_+ {ap:.5f}, A_- {am:.5f};  kumulativne A_+ = {cp:.5f}, A_- = {cm:.5f}')

P('   kontrola hrubou silou: prumerny pocet kladnych cyklu 3x+q a 3x-q, q <= 61, q = +-1 mod 6, min <= 3000*q')
qs = [q for q in range(1, 62) if q % 6 in (1, 5)]
cp = []
cm = []
for q in qs:
    cp.append(len([c for c in find_cycles(d=q, nmax=3000 * q, maxsteps=20000) if c[0] > 0]))
    cm.append(len([c for c in find_cycles(d=-q, nmax=3000 * q, maxsteps=20000) if c[0] > 0]))
P('   q:     ', qs)
P('   C_+(q):', cp)
P('   C_-(q):', cm)
P(f'   prumer C_+ = {sum(cp) / len(qs):.3f}, prumer C_- = {sum(cm) / len(qs):.3f}')

with open(__file__.replace('.py', '_results.txt'), 'w') as f:
    f.write('\n'.join(out) + '\n')
