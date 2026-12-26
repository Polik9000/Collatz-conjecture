#!/usr/bin/env python3
"""Nezávislá kontrola definic z Lean projektu (hloubka-3) přesnou celočíselnou aritmetikou.

1. S podle rekurze z Leanu  ==  sum_i 3^(u-1-i) 2^(a_i)  (a_i = pozice i-té jedničky).
2. S_append, E_left, E_right na všech dvojicích slov do délky 6.
3. Strom SB([F],[T]) do délky 24: E(A,B) = -2^a 3^b, gcd(S, D) = 1 pro slovo i všechny rotace,
   a slovo A++B je dolní Christoffelovo slovo (floor definice z repa, cl A m 0 j).
4. Gersonides: 2^k - 3^u = +-1 pro k <= 400.
5. Rovnice cyklu n*D(w) = d*S(w) pro známé cykly 3n+1, 3n-1, 3n+5.
6. Výpis hodnot pro srovnání s `#eval` v Check.lean.
7. Všechny celočíselné cykly s |n| <= 20000 pro d = 1, -1, 5, 7, 13: které mají paritní slovo
   rotaci Christoffelova slova; kontrola D | d (christoffel_D_dvd) a klasifikace pro d = +-1.
Spuštění: python3 overeni_sde.py  (výstup: overeni_sde_vystup.txt)
"""
from itertools import product
from math import gcd


def ones(w):
    return sum(1 for b in w if b)


def S(w):  # rekurze přesně jako v Leanu: S(b::w) = (b ? 3^ones(w) : 0) + 2*S(w)
    if not w:
        return 0
    b, rest = w[0], w[1:]
    return (3 ** ones(rest) if b else 0) + 2 * S(rest)


def S_formula(w):  # sum_i 3^(u-1-i) 2^(a_i)
    pos = [i for i, b in enumerate(w) if b]
    u = len(pos)
    return sum(3 ** (u - 1 - i) * 2 ** a for i, a in enumerate(pos))


def D(w):
    return 2 ** len(w) - 3 ** ones(w)


def E(X, Y):
    return S(X) * D(Y) - S(Y) * D(X)


def rot(w, r):
    r %= len(w)
    return w[r:] + w[:r]


def cl(A, m, r, j):  # repo: Cycles/BlockChristoffelCore.lean
    return (j + r + 1) * A // m - (j + r) * A // m


def cw(a, m, r=0):
    return tuple(cl(a, m, r, j) == 1 for j in range(m))


def words(maxlen):
    for k in range(0, maxlen + 1):
        for w in product((False, True), repeat=k):
            yield w


def val23(x):
    a = b = 0
    while x % 2 == 0:
        x //= 2; a += 1
    while x % 3 == 0:
        x //= 3; b += 1
    return a, b, x


def main():
    out = []
    p = out.append

    # 1
    n1 = 0
    for w in words(14):
        assert S(w) == S_formula(w), w
        n1 += 1
    p(f"1. S(rekurze) == sum 3^(u-1-i) 2^(a_i): OK pro všech {n1} slov délky <= 14")

    # 2
    n2 = 0
    W6 = list(words(6))
    for X in W6:
        for Y in W6:
            XY = X + Y
            assert S(XY) == 3 ** ones(Y) * S(X) + 2 ** len(X) * S(Y)
            assert E(X, XY) == 2 ** len(X) * E(X, Y)
            assert E(XY, Y) == 3 ** ones(Y) * E(X, Y)
            n2 += 1
    p(f"2. S_append, E_left, E_right: OK pro všech {n2} dvojic slov délky <= 6")

    # 3
    MAXL = 24
    seen = set()
    stack = [((False,), (True,))]
    nodes = 0
    while stack:
        A, B = stack.pop()
        W = A + B
        if len(W) > MAXL:
            continue
        nodes += 1
        a, b, rest = val23(-E(A, B))
        assert rest == 1, (A, B, E(A, B))
        assert gcd(S(W), D(W)) == 1
        for r in range(len(W)):
            assert gcd(S(rot(W, r)), D(W)) == 1
            assert D(rot(W, r)) == D(W)
        assert W == cw(ones(W), len(W)), (W, cw(ones(W), len(W)))
        assert len(A) * ones(B) - len(B) * ones(A) == 1
        seen.add(W)
        stack.append((A, A + B))
        stack.append((A + B, B))
    # každé dolní Christoffelovo slovo (gcd(a,m)=1, 0<a<m, m<=MAXL) je ve stromu
    allcw = {cw(a, m) for m in range(2, MAXL + 1) for a in range(1, m) if gcd(a, m) == 1}
    assert allcw == seen, (len(allcw), len(seen))
    p(f"3. strom SB([F],[T]) do délky {MAXL}: {nodes} uzlů; E = -2^a 3^b; gcd(S,D)=1 i pro rotace;"
      f" A++B = cw(u,k) (floor); množina slov = všechna dolní Christoffelova slova ({len(allcw)})")

    # 4
    plus = [(k, u) for k in range(0, 401) for u in range(0, 260) if 2 ** k - 3 ** u == 1]
    minus = [(k, u) for k in range(0, 401) for u in range(0, 260) if 3 ** u - 2 ** k == 1]
    p(f"4. 2^k - 3^u = 1: {plus};  3^u - 2^k = 1: {minus}  (k <= 400, u < 260)")
    assert plus == [(1, 0), (2, 1)] and minus == [(1, 1), (3, 2)]

    # 5
    def T(d, n):
        return n // 2 if n % 2 == 0 else (3 * n + d) // 2

    def pw(d, n, k):
        w = []
        for _ in range(k):
            w.append(n % 2 == 1)
            n = T(d, n)
        return tuple(w), n

    def period(d, n):
        m, k = T(d, n), 1
        while m != n:
            m, k = T(d, m), k + 1
            assert k < 10 ** 4
        return k

    tests = [(1, 1), (1, 2), (-1, 1), (-1, 5), (-1, 7), (-1, 10), (-1, 17),
             (5, 1), (5, 5), (5, 19), (5, 23), (5, 187), (5, 347), (1, -1), (1, -5), (1, -17)]
    tests = [(d, n, period(d, n)) for d, n in tests]
    p("   (d, n, k): " + str(tests))
    for d, n, k in tests:
        w, last = pw(d, n, k)
        assert last == n, (d, n, k)
        assert n * D(w) == d * S(w), (d, n, k)
    p(f"5. rovnice cyklu n*D = d*S: OK pro {len(tests)} cyklů (3n+1, 3n-1, 3n+5, záporné)")
    # cyklus 17 pro 3n-1 není rotací Christoffelova slova (gcd(S,D) = 139)
    w17, _ = pw(-1, 17, 11)
    p(f"   3n-1, cyklus přes 17: slovo {''.join('1' if b else '0' for b in w17)}, "
      f"S = {S(w17)}, D = {D(w17)}, gcd = {gcd(S(w17), D(w17))}; Christoffelovo? "
      f"{any(rot(w17, r) == cw(ones(w17), len(w17)) for r in range(len(w17)))}")

    # 7: všechny cykly s |n| <= 20000 pro d = 1, -1, 5, 7, 13; které mají Christoffelovo slovo?
    def is_christoffel_rot(w):
        if len(w) == 1:
            return True
        a, m = ones(w), len(w)
        if gcd(a, m) != 1:
            return False
        c = cw(a, m)
        return any(rot(c, r) == w for r in range(m))

    def cycles(d, N):
        found = {}
        for n0 in range(-N, N + 1):
            seen = {}
            n = n0
            while n not in seen and abs(n) < 10 ** 12:
                seen[n] = len(seen)
                n = T(d, n)
            if n in seen:
                cyc = [n]
                m = T(d, n)
                while m != n:
                    cyc.append(m)
                    m = T(d, m)
                key = min(cyc)
                found[key] = cyc
        return found

    for d in (1, -1, 5, 7, 13):
        cs = cycles(d, 20000)
        rows = []
        for key in sorted(cs):
            cyc = cs[key]
            n = min(cyc, key=abs)
            w, _ = pw(d, n, len(cyc))
            ch = is_christoffel_rot(w)
            rows.append(f"{n}(k={len(cyc)},D={D(w)}{',Ch' if ch else ''})")
            if ch:
                assert d % D(w) == 0, (d, n)           # christoffel_D_dvd
                if d in (1, -1):
                    assert d * n in (0, 1, 2, -1, -5, -7, -10)   # classification
        p(f"7. d = {d}: cykly (nejmenší |n| v cyklu; Ch = rotace Christoffelova slova): " + ", ".join(rows))

    # 6
    ex = [(True, False), (False, True), (True, True, False), (True, False, True), (False, True, True),
          (False, False, True, False, True), (True, True, True, False, True, True, False, False, False, True, True)]
    for w in ex:
        p(f"6. w = {''.join('1' if b else '0' for b in w)}: S = {S(w)}, D = {D(w)}")
    p(f"6. E([F],[T]) = {E((False,), (True,))}, E([F,T],[T]) = {E((False, True), (True,))}, "
      f"E([F],[F,T]) = {E((False,), (False, True))}")
    print("\n".join(out))


if __name__ == "__main__":
    main()
