"""Napad (2b): rovnice cyklu v okruhu Z[x]/(x^k - 3^u) (telese Q(alpha), alpha^k = 3^u).

Tvrzeni (dokazano v README): pro slovo w a racionalni periodicky bod n_0 mapy T_d
(d = +-1) s cleny n_j a t_j = pocet jednicek mezi w_0..w_{j-1} plati v
Q[x]/(x^k - 3^u):
      S_w(x) = d * (2 - x) * B(x),
      S_w(x) = sum_i 3^(u-1-i) x^(a_i),
      B(x)   = n_0 x^(k-1) + sum_{j=1}^{k-1} n_j 3^(u - t_j) x^(j-1).
Dosazenim x = 2 dostaneme S(w) = d*(2^k-3^u)*... (rovnici cyklu); v realnem vnoreni
x -> 3^(u/k) je znamenko 2 - alpha rovne znamenku D.
Celociselny cyklus <=> koeficienty B jsou cela cisla <=> (2 - alpha) | S_w(alpha) v Z[alpha].
Vynucene cykly (|D| = 1) <=> 2 - alpha je jednotka (norma +-1).
Tento skript identitu presne overi (Fraction) pro vsechna slova k <= 9 a obe d.
Vystup: a7_vystup.txt
"""
from fractions import Fraction
from itertools import product
from sympy import symbols, Poly, rem, resultant

out = open("a7_vystup.txt", "w")


def P(*a):
    print(*a)
    print(*a, file=out)


def reduce_mod(coeffs, k, c):
    """koeficienty polynomu (seznam) redukuj modulo x^k - c."""
    r = [Fraction(0)] * k
    for i, a in enumerate(coeffs):
        q, j = divmod(i, k)
        r[j] += a * Fraction(c) ** q
    return r


def polymul(a, b):
    r = [Fraction(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            r[i + j] += x * y
    return r


def check(word, d):
    k = len(word)
    u = sum(word)
    D = 2 ** k - 3 ** u
    pos = [i for i, b in enumerate(word) if b]
    S = sum(3 ** (u - 1 - i) * 2 ** a for i, a in enumerate(pos))
    n = [Fraction(d * S, D)]
    for j in range(k - 1):
        x = n[-1]
        n.append((3 * x + d) / 2 if word[j] else x / 2)
    # kontrola periodicity
    last = (3 * n[-1] + d) / 2 if word[k - 1] else n[-1] / 2
    assert last == n[0]
    t = [0]
    for j in range(k):
        t.append(t[-1] + word[j])
    B = [Fraction(0)] * k
    B[k - 1] += n[0]
    for j in range(1, k):
        B[j - 1] += n[j] * 3 ** (u - t[j])
    Sx = [Fraction(0)] * k
    for i, a in enumerate(pos):
        Sx[a] += 3 ** (u - 1 - i)
    rhs = reduce_mod(polymul([Fraction(2 * d), Fraction(-d)], B), k, 3 ** u)
    return Sx == rhs, all(b.denominator == 1 for b in B), all(x.denominator == 1 for x in n)


cnt = bad = 0
mism = 0
for k in range(1, 10):
    for word in product((0, 1), repeat=k):
        if sum(word) == 0:
            continue
        for d in (1, -1):
            ok, Bint, nint = check(list(word), d)
            cnt += 1
            if not ok:
                bad += 1
            if Bint != nint:
                mism += 1
P(f"Identita S_w = d(2-x)B overena pro {cnt} dvojic (slovo, d), k <= 9: chyb {bad}")
P(f"'B ma cele koeficienty' <=> 'vsechna n_j cela': nesouhlasu {mism}")

x = symbols("x")
P("")
P("Norma N(2 - alpha) = Res(x^k - 3^u, 2 - x) a znamenko 2 - alpha v realnem vnoreni:")
for (k, u) in [(1, 1), (2, 1), (3, 2), (5, 3), (8, 5), (11, 7), (19, 12)]:
    N = resultant(Poly(x ** k - 3 ** u, x), Poly(2 - x, x))
    alpha = 3 ** (u / k)
    P(f"  (k,u)=({k},{u}): N(2-alpha) = {N}, 2^k-3^u = {2 ** k - 3 ** u}, "
      f"2 - alpha_R = {2 - alpha:+.5f}, jednotka: {abs(N) == 1}")
