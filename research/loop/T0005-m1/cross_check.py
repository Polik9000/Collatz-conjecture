#!/usr/bin/env python3
"""Independent re-implementation (exact Fractions) of the small-d table of check_m1.c,
for all ordered pairs of odd q != r < 2^K.  Prints the same rows (t, d, #ordered pairs, min H,
sum of 1/(qr)) so that the two programs can be compared line by line."""
import sys
from fractions import Fraction
from math import log2
K = int(sys.argv[1]) if len(sys.argv) > 1 else 10
def step(x):
    y = 3 * x + 1; a = (y & -y).bit_length() - 1
    return y >> a, a
odds = list(range(1, 2 ** K, 2))
traj = {}
for q in odds:
    xs, es, x = [q], [], q
    while x != 1:
        x, a = step(x); es.append(a); xs.append(x)
    traj[q] = (xs, es)
def val(q, i):
    xs, es = traj[q]; return xs[i] if i < len(xs) else 1
def ex(q, i):
    xs, es = traj[q]; return es[i] if i < len(es) else 2
table = {}
for iq, q in enumerate(odds):
    for r in odds[iq + 1:]:
        t = 0
        while val(q, t) != val(r, t): t += 1
        d = sum(1 for i in range(t) if ex(q, i) != ex(r, i))
        assert t >= 1 and ex(q, t - 1) != ex(r, t - 1)
        alpha = log2(3)
        assert t * (alpha - 1) < log2(r + 1) * (alpha ** d - 1)
        if d <= 4 and t <= 40:
            c = table.setdefault((t, d), [0, 99.0, Fraction(0)])
            c[0] += 2; c[1] = min(c[1], log2(r + 1)); c[2] += Fraction(2, q * r)
print(f"K={K}: independent check, separation holds for all pairs")
for (t, d) in sorted(table):
    n, h, s = table[(t, d)]
    print(f" {t:2d} {d:2d} {n:10d}   {h:6.2f}   {float(s):.3e}")
