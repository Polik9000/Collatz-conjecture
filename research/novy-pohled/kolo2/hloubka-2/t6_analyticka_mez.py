"""t6: explicitni (analyticka) verze meze z casti B. Spusteni: nice python3 t6_analyticka_mez.py

Pro 1 <= U < 10^36 plati |Lambda| > ln2 / (57 U)  (Lagrange + nejvetsi clen retezoveho zlomku
log2 3 pred q_n > 10^36 je 55, tedy q_n + q_{n+1} <= 57 q_n <= 57 U). Odtud
   log2 |D| > K - 1 - log2(57 U / ln 2) = K - log2 U - 7.36   (oboji znamenko D)
a z Vety S (|D| < |d| 2^(h(X)+h(Y))):
   (B1)  K < h(X) + h(Y) + log2|d| + log2 U + 7.36 .
Pro min(a,b) >= 2 je h(X)+h(Y) <= (K + (log2 3 - 1) U)/2 a |K - U log2 3| < |d| 2^(-U/2)/ln 2, takze
   (B2)  U < 2 log2|d| + 2 log2 U + 14.72 + |d| 2^(-U/2) / ln 2 .
Skript: (1) overi tvrzeni o clenech retezoveho zlomku, (2) najde nejvetsi U splnujici (B2) pro
nekolik |d| (analyticka mez, slabsi nez presna U0 z t2), (3) overi (B1) na vsech reprezentacich
cyklu 3x+d, |d| <= 100 (vystup t3 se znovu nepocita; bere se znovu hledani do 2000).
"""
from math import log2, log, gcd
from mpmath import iv, mp, mpf, floor
from semena_lib import S, D, E, h, representations, cycle_word, canon_rot, T

iv.prec = 600
mp.prec = 600
alpha = iv.log(3) / iv.log(2)
x = alpha
p_2, p_1, q_2, q_1 = 0, 1, 1, 0
terms = []
while True:
    a = int(floor(mpf(x.a)))
    assert a == int(floor(mpf(x.b)))
    p, q = a * p_1 + p_2, a * q_1 + q_2
    terms.append((a, q))
    p_2, p_1, q_2, q_1 = p_1, p, q_1, q
    if q > 10 ** 37:
        break
    x = 1 / (x - a)
# a_{n+1} pro vsechna n s q_n < 10^36
mx = max(terms[i + 1][0] for i in range(len(terms) - 1) if terms[i][1] < 10 ** 36)
print('(1) nejvetsi clen a_{n+1} s q_n < 10^36:', mx, '=> q_n + q_{n+1} <= %d q_n' % (mx + 2))
print('    konstanta: log2(57/ln 2) + 1 =', round(log2(57 / log(2)) + 1, 4))

print('(2) analyticka mez (B2): nejvetsi U, ktere (B2) nevylouci')
for dabs in (1, 5, 13, 101, 5001):
    best = 0
    for U in range(1, 2000):
        if U < 2 * log2(dabs) + 2 * log2(U) + 14.72 + dabs * 2 ** (-U / 2) / log(2):
            best = U
    print(f'    |d| = {dabs:>5}: U <= {best}')

print('(3) kontrola (B1) na cyklech 3x+d, |d| <= 100, |min| <= 2000:')
bad = 0
cnt = 0
worst = None
for d in [d for d in range(1, 101) if gcd(d, 6) == 1]:
    seen = set()
    for m in range(1, 2001):
        for n0 in (m, -m):
            n = n0
            for _ in range(500):
                n = T(n, d)
                if abs(n) < m or n == n0:
                    break
            if n != n0:
                continue
            w = cycle_word(n0, d)
            c = canon_rot(w)
            if c in seen:
                continue
            seen.add(c)
            K, U = len(w), w.count('1')
            for (r, X, Y, a, b) in representations(w):
                if E(X, Y) == 0:
                    continue
                cnt += 1
                rhs = h(X) + h(Y) + log2(d) + log2(U) + 7.36
                if not K < rhs:
                    bad += 1
                gap = rhs - K
                if worst is None or gap < worst[0]:
                    worst = (gap, d, n0, X, Y, a, b)
print(f'    reprezentaci {cnt}, poruseni (B1): {bad}, nejmensi rezerva {worst[0]:.2f} bitu u {worst[1:]}')
