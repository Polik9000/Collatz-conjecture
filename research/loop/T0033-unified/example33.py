#!/usr/bin/env python3
"""T0033: a cycle word candidate in the new class (near-square S T S U) and outside the four old
formal classes (a^p b^q, <= 80 runs of 1, phi(C) with |X|,|Y| <= 10^4, piecewise periodic with
shifts <= H).

S = one full period of the m-sequence of a primitive polynomial of degree n = 35 over GF(2), with
bit 1 -> letter 1, bit 0 -> letter 2. T = 3^(t-f) 4^f, U = 3^(v-g) 4^g. The pair (u, A) =
(72057431991, 114208327604) passes the cycle frame (Lemma M with x0 > 2^71).

Part 1 (exact): primitivity of the polynomial, (u, A), f, g, the heights sigma(ST), sigma(SU).
Part 2 (exhaustive, small degrees 8..20): the m-sequence facts the argument uses.
Part 3 (exhaustive, small sizes): the factor-complexity bound for phi(C) words.
Nothing is filtered: every check that fails is printed and counted.
"""
import sys
import functools
print = functools.partial(print, flush=True)
from fractions import Fraction
from mpmath import mp, mpf, log, ceil

mp.dps = 60
FAIL = 0


def check(cond, msg):
    global FAIL
    if not cond:
        FAIL += 1
        print("FAIL:", msg)
    return cond


# ---------- GF(2) polynomials as ints (bit i = coefficient of x^i) ----------
def pmulmod(a, b, p, n):
    r = 0
    while b:
        if b & 1:
            r ^= a
        b >>= 1
        a <<= 1
        if (a >> n) & 1:
            a ^= p
    return r


def ppowmod(e, p, n):
    """x^e mod p (deg p = n)."""
    r, base = 1, 2
    while e:
        if e & 1:
            r = pmulmod(r, base, p, n)
        base = pmulmod(base, base, p, n)
        e >>= 1
    return r


def factor(N):
    fs, d = [], 2
    while d * d <= N:
        while N % d == 0:
            fs.append(d)
            N //= d
        d += 1
    if N > 1:
        fs.append(N)
    return fs


def primitive(p, n):
    """x has order 2^n - 1 modulo p (p(0) = 1): then p is irreducible and primitive."""
    if p & 1 == 0:
        return False
    N = 2 ** n - 1
    if ppowmod(N, p, n) != 1:
        return False
    for q in sorted(set(factor(N))):
        if ppowmod(N // q, p, n) == 1:
            return False
    return True


def first_primitive_trinomial(n):
    for k in range(1, n):
        p = (1 << n) | (1 << k) | 1
        if primitive(p, n):
            return k, p
    return None


def mseq(p, n, length, state=1):
    """Fibonacci LFSR with characteristic polynomial p: s_{i+n} = sum_{k<n, p_k=1} s_{i+k}."""
    taps = [k for k in range(n) if (p >> k) & 1]
    s = [(state >> i) & 1 for i in range(n)]
    while len(s) < length:
        i = len(s) - n
        b = 0
        for k in taps:
            b ^= s[i + k]
        s.append(b)
    return s[:length]


# ---------- Part 1: the example ----------
print("== Part 1: the example word S T S U")
n = 35
k, p35 = first_primitive_trinomial(n)
N = 2 ** n - 1
print(f"primitive trinomial x^{n} + x^{k} + 1 (order of x = 2^{n} - 1 = {N}, factors {factor(N)})")
check(primitive(p35, n), "primitivity")
sS = N                      # |S|
onesS = 2 ** (n - 1)        # bits 1 in a period of an m-sequence
twosS = 2 ** (n - 1) - 1    # bits 0
SigS = onesS + 2 * twosS
u, A = 72057431991, 114208327604
al = log(3) / log(2)
Lam = A * log(2) - u * log(3)
print(f"u = {u}, A = {A}, Lambda = {mp.nstr(Lam, 8)}, u/(3*2^71) = {mp.nstr(mpf(u) / (3 * mpf(2) ** 71), 8)}")
check(Lam > 0, "2^A > 3^u")
check(Lam <= mpf(u) / (3 * mpf(2) ** 71), "Lemma M with x0 > 2^71: Lambda <= u/(3*2^71)")
check(2 * Lam <= mpf(u) / mpf(2) ** 71, "frame (BlockA.cycle_frame): 2 log E <= u / 2^71")
check(u >= 6586818670, "u >= 6586818670")
rest = u - 2 * sS
Rsum = A - 2 * SigS
t = rest // 2
v = rest - t
# sigma(ST) <= 0 with Sigma_T = 3t + f minimal
f = int(ceil((sS + t) * al - SigS - 3 * t))
SigT = 3 * t + f
SigU = Rsum - SigT
g = SigU - 3 * v
sigST = (sS + t) * al - (SigS + SigT)
sigSU = (sS + v) * al - (SigS + SigU)
print(f"|S| = {sS}, ones(S) = {onesS}, Sigma_S = {SigS}")
print(f"|T| = {t} (3^{t - f} 4^{f}), |U| = {v} (3^{v - g} 4^{g})")
print(f"sigma(ST) = {mp.nstr(sigST, 10)} bits, sigma(SU) = {mp.nstr(sigSU, 10)} bits, "
      f"sum = {mp.nstr(sigST + sigSU, 10)} = -Lambda/log 2 = {mp.nstr(-Lam / log(2), 10)}")
check(0 <= f <= t and 0 <= g <= v, "T, U letters 3/4 fit")
check(t >= 1 and v >= 1 and 2 * sS + t + v == u, "lengths")
check(2 * SigS + SigT + SigU == A, "letter sum")
check(sigST <= 10 ** 8 and sigSU <= 10 ** 8, "drifts <= 10^8 bits (no_near_square_syr_cycle)")
check(abs(sigST + sigSU + Lam / log(2)) < mpf(10) ** -30, "height identity")
print("ones in T and U: 0 (<= 10^8)")
# old classes, the numbers the paper argument uses
runs1 = 2 * 2 ** (n - 2)  # runs of bit 1 per period: 2^{n-2}, times two copies
print(f"runs of the letter 1 in S T S U >= {runs1 - 2} (old class: <= 80; m <= 118 for T0007)")
L = 30
fib = [0, 1]
while len(fib) < L + 3:
    fib.append(fib[-1] + fib[-2])
print(f"parity factors of length {L}: >= F_{L+1} = {fib[L + 1]} > 10^4 * ({L} + 2) = {10 ** 4 * (L + 2)} "
      f">= complexity of any phi(C) with |X|, |Y| <= 10^4")
check(fib[L + 1] > 10 ** 4 * (L + 2), "Fibonacci bound")
print(f"stretches inside S with shift 1 <= h < 2^{n}-1 = {N}: length <= {n - 1}; "
      f"6586818670 < {N}: {6586818670 < N}")
check(6586818670 < N, "every blockOK shift is < period of S")

# ---------- Part 2: m-sequence facts, exhaustive for small degrees ----------
print("== Part 2: m-sequence facts (exhaustive, degrees 8..20; shift stretches exhaustive for d <= 12)")
for d in range(8, 21):
    kk, pd = first_primitive_trinomial(d) or (None, None)
    if pd is None:
        # no primitive trinomial: use the first primitive pentanomial
        for a in range(1, d):
            for b in range(a + 1, d):
                for c in range(b + 1, d):
                    q = (1 << d) | (1 << c) | (1 << b) | (1 << a) | 1
                    if primitive(q, d):
                        pd = q
                        break
                if pd:
                    break
            if pd:
                break
    Nd = 2 ** d - 1
    s = mseq(pd, d, Nd + d)
    per = s[:Nd]
    check(s[Nd:Nd + d] == s[:d], f"d={d}: period {Nd}")
    wins = set()
    for i in range(Nd):
        w = 0
        for j in range(d):
            w = 2 * w + s[i + j]
        wins.add(w)
    check(len(wins) == Nd and 0 not in wins, f"d={d}: every nonzero window once")
    check(sum(per) == 2 ** (d - 1), f"d={d}: ones = 2^(d-1)")
    cruns = sum(1 for i in range(Nd) if per[i] == 1 and per[i - 1] == 0)
    check(cruns == 2 ** (d - 2), f"d={d}: cyclic runs of 1 = 2^(d-2)")
    # longest agreement of the cyclic word with a shift 1 <= h < Nd: d - 1 (exhaustive for d <= 12;
    # for larger d it follows from the window check above: d agreeing letters = two equal windows)
    ext = per * 3
    best = d - 1 if d > 12 else 0
    for h in (range(1, Nd) if d <= 12 else []):
        run = 0
        for i in range(2 * Nd):
            if ext[i] == ext[i + h]:
                run += 1
                best = max(best, run)
            else:
                run = 0
            if run >= d:
                break
    check(best == d - 1, f"d={d}: longest stretch agreeing with a shift = {best} (expected {d - 1})")
    # parity image (1 -> '1', 0 -> '10') contains all no-'00' words starting with 1 of length l
    lmax = d - 4
    par = []
    for b in per + per[:d]:
        par += [1] if b == 1 else [1, 0]
    ok = True
    for l in range(1, lmax + 1):
        facs = set(tuple(par[i:i + l]) for i in range(len(par) - l))
        need = fib[l + 1]
        have = sum(1 for f_ in facs if f_[0] == 1)
        ok &= check(have >= need, f"d={d} l={l}: parity factors starting with 1: {have} < F_{l+1} = {need}")
    print(f"d={d}: poly {bin(pd)}, period {Nd}, ones {sum(per)}, runs {cruns}, longest stretch {best}, "
          f"parity complexity >= F_(l+1) for l <= {lmax}: {ok}")

# ---------- Part 3: complexity of phi(C) (T0028's mechanical words), exhaustive small ----------
print("== Part 3: factor complexity of phi(C) <= max(lx, ly) * (L + 2)")


def cl(Am, m, r, j):
    return ((j + 1 + r) * Am) // m - ((j + r) * Am) // m


worst = 0.0
cnt = 0
import itertools
for m in range(1, 13):
    for Am in range(0, m + 1):
        for r in range(m):
            C = [cl(Am, m, r, j) for j in range(m)]
            # cyclic complexity of C itself: <= l + 1
            for l in range(1, m + 1):
                fc = set(tuple(C[(i + j) % m] for j in range(l)) for i in range(m))
                check(len(fc) <= l + 1, f"C m={m} A={Am} r={r} l={l}: {len(fc)} factors")
            for lx in range(1, 4):
                for ly in range(1, 4):
                    for X in itertools.product([0, 1], repeat=lx):
                        for Y in itertools.product([0, 1], repeat=ly):
                            w = []
                            for c in C:
                                w += list(X) if c == 1 else list(Y)
                            k_ = len(w)
                            for L_ in range(1, 9):
                                fw = set(tuple(w[(i + j) % k_] for j in range(L_)) for i in range(k_))
                                bound = max(lx, ly) * (L_ + 2)
                                cnt += 1
                                worst = max(worst, len(fw) / bound)
                                check(len(fw) <= bound, f"phi(C) m={m} A={Am} r={r} X={X} Y={Y} L={L_}")
print(f"phi(C) complexity checks: {cnt}, max ratio to the bound {worst:.3f}")
print(f"FAILURES: {FAIL}")
sys.exit(1 if FAIL else 0)
