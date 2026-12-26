#!/usr/bin/env python3
"""
Farkas / Applegate-Lagarias "3x+d semigroup" -- exact membership certificates.

For an odd d, the 3x+d map is T_d(n) = n/2 (n even), (3n+d)/2 (n odd).
The 3x+d semigroup is
    S_d = < n / T_d(n) : n >= 1 >   (multiplicative, positive rationals)
        = < 2 > + < (2k+1) / ((6k+3+d)/2) : k >= 0 >.
Its inverse W_d = S_d^{-1} is the "wild semigroup".

d = +1 : Applegate-Lagarias (J. Number Theory 2006) proved S_1 = {a/b : 3 does not divide b}.
d = -1 : S_{-1} = < 2, (2k+1)/(3k+1) >  (3x-1 on positive integers = 3x+1 on negatives).

Question: does the weak conjecture (all positive integers lie in S_d) and the
wild-numbers conjecture (1/m in S_d for 3 not dividing m) also hold for d = -1, 5 ?
If yes, the semigroup does not see the extra cycles of 3x-1 / 3x+5.

Method: 1/2 lies in S_d (see check_half), so powers of 2 are free.  We look for
nonnegative integers c_n with
      sum_n c_n * (vec(n) - vec(odd(T_d(n)))) = vec(target)
over odd primes (vec = exponent vector).  Then target = prod (n/T_d(n))^{c_n} * 2^e.
This is an integer program, solved with scipy.optimize.milp.  Every certificate
found is re-checked with exact Fraction arithmetic (including the power of 2,
which is then supplied by the generators 2 and 1/2).

Usage: python3 semigroup_certificates.py
"""
from fractions import Fraction
from math import prod
import sys
import numpy as np
from scipy.optimize import milp, LinearConstraint, Bounds
from sympy import factorint, primerange


def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2


def oddpart(n):
    while n % 2 == 0:
        n //= 2
    return n


def check_half(d):
    """Return a list of odd n whose generators multiply to 1/2^e (e>=1), proving 1/2 in S_d."""
    # follow a cycle: product of n/T(n) over a cycle is 1, the even steps contribute 2 each.
    # so the odd steps alone give 1/2^(#even steps).
    for start in range(1, 2000):
        seen = {}
        x = start
        path = []
        for _ in range(10000):
            if x in seen:
                cyc = path[seen[x]:]
                odd = [y for y in cyc if y % 2]
                ev = [y for y in cyc if y % 2 == 0]
                if ev:
                    val = prod(Fraction(y, T(y, d)) for y in odd)
                    return odd, val
                break
            seen[x] = len(path)
            path.append(x)
            x = T(x, d)
            if abs(x) > 10**12:
                break
    return None, None


def certificate(target, d, N=20000, P=60, sign=+1):
    """target: positive rational (Fraction). Look for prod (n/T(n))^{c_n} = target * 2^e."""
    primes = [p for p in primerange(3, P)]
    pidx = {p: i for i, p in enumerate(primes)}
    cols, ns = [], []
    for n in range(3, N, 2):
        m = oddpart(T(n, d))
        if m <= 0:
            continue
        fn, fm = factorint(n), factorint(m)
        if any(p not in pidx for p in fn if p != 2) or any(p not in pidx for p in fm if p != 2):
            continue
        v = np.zeros(len(primes))
        for p, e in fn.items():
            v[pidx[p]] += e
        for p, e in fm.items():
            v[pidx[p]] -= e
        if not v.any():
            continue
        cols.append(v)
        ns.append(n)
    A = np.array(cols).T
    b = np.zeros(len(primes))
    for p, e in factorint(target.numerator).items():
        if p == 2:
            continue
        if p not in pidx:
            return None
        b[pidx[p]] += e
    for p, e in factorint(target.denominator).items():
        if p == 2:
            continue
        if p not in pidx:
            return None
        b[pidx[p]] -= e
    nvar = A.shape[1]
    res = milp(c=np.ones(nvar), constraints=LinearConstraint(A, b, b),
               integrality=np.ones(nvar), bounds=Bounds(0, 50),
               options={"time_limit": 120})
    if res.status != 0 or res.x is None:
        return None
    sol = {ns[i]: int(round(res.x[i])) for i in range(nvar) if round(res.x[i]) > 0}
    # exact re-check
    val = prod((Fraction(n, T(n, d)) ** c for n, c in sol.items()), start=Fraction(1))
    q = val / target
    # q must be a power of 2 (possibly negative exponent)
    num, den = q.numerator, q.denominator
    assert num & (num - 1) == 0 and den & (den - 1) == 0, (sol, q)
    return sol, q



if __name__ == "__main__":
    out = []
    for d in (+1, -1, +5):
        odd, half = check_half(d)
        out.append(f"=== d = {d:+d} ===")
        out.append(f"1/2 in S_d: odd steps of a cycle {odd} give product {half} (times 2's from even steps of other generators)")
        targets_S = [Fraction(n) for n in (5, 7, 11, 13, 17, 19, 23, 25, 29, 31, 37, 41, 43, 47)]
        targets_W = [Fraction(1, n) for n in (5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47)]
        for t in targets_S + targets_W:
            r = certificate(t, d)
            if r is None:
                out.append(f"  {str(t):>6}: no certificate found (N=20000, primes<60)")
            else:
                sol, q = r
                gens = " ".join(f"[{n}/{T(n,d)}]^{c}" if c > 1 else f"[{n}/{T(n,d)}]" for n, c in sorted(sol.items()))
                out.append(f"  {str(t):>6}: = {gens}  * (power of 2 correction {1/q})  [#generators {sum(sol.values())}]")
        out.append("")
    txt = "\n".join(out)
    print(txt)
    with open(__file__.replace(".py", "_results.txt"), "w") as f:
        f.write(txt + "\n")
