#!/usr/bin/env python3
"""Thresholds for Theorem 3 of m1.tex: least L = log2 t (step 0.01) after which the three
conditions (eq:teps) hold, scanned up to L = 10000.  kappa = (alpha-1) t^eps for (a),
kappa = (alpha-1) t / alpha^d for (b) (there also t >= 2^d)."""
from math import log, log2
alpha = log2(3)
def ok(L, kappa):
    return (kappa - 1 >= 40 and kappa - 1 >= 2 * L / log(2)
            and (kappa - 1) / 2 >= L * (3 + 2 * L + log2(kappa)))
def threshold(kap, Lmin=1.0, Lmax=10000.0, step=0.01):
    # beyond log2(kappa) ~ 900 the left sides exceed 2^900 while the right sides are < 2^40: all hold
    last_bad = None; L = Lmin
    while L <= Lmax:
        try:
            k = kap(L)
        except OverflowError:
            break
        if k > 2.0 ** 900: break
        if not ok(L, k): last_bad = L
        L += step
    return None if last_bad is None else last_bad + step
for eps in (0.9, 0.75, 0.5, 0.25, 0.1):
    L = threshold(lambda L: (alpha - 1) * 2 ** (eps * L))
    print(f"(a) eps={eps}: conditions hold for all log2 t >= {L:.2f}  (t_eps ~ 2^{L:.1f})")
for d in range(1, 7):
    L = threshold(lambda L: (alpha - 1) * 2 ** L / alpha ** d, Lmin=float(d))
    print(f"(b) d={d}: conditions hold for all log2 t >= {L:.2f}  (t_d ~ 2^{L:.1f}, about {2**L:.0f})")

# The explicit bound of Theorem 2 (valid for every t, d), summed over layers until the terms are negligible.
from math import lgamma, exp, ceil
def logC(n, k):
    return lgamma(n + 1) - lgamma(k + 1) - lgamma(n - k + 1) if 0 <= k <= n else float('-inf')
def bound2(t, d):
    k0 = max(0, int((alpha - 1) * t / (alpha ** d - 1) - 1) )
    while not (k0 + 1 > (alpha - 1) * t / (alpha ** d - 1)): k0 += 1
    tot = 0.0; k = k0; peak = float('-inf')
    while True:
        inner = max(logC(t, j) + logC(k + 1 + 2 * t, j) for j in range(1, d + 1))
        lt = log(2 * (1 + (k + 1) * log(2))) - k * log(2) + inner + log(d)   # crude: d * max term
        peak = max(peak, lt)
        tot += exp(lt) if lt > -700 else 0.0
        if lt < peak - 60 and k > k0 + 10: break
        k += 1
    return tot
print("\nTheorem 2 bound (sum over j <= d replaced by d * max term, so slightly larger):")
print("   t " + " ".join(f"   d={d:<6}" for d in (1, 2, 3, 4, 6)))
for t in (5, 10, 20, 50, 100, 200, 500, 1000):
    print(f"{t:4d} " + " ".join(f"{bound2(t, d):10.3e}" for d in (1, 2, 3, 4, 6)))
