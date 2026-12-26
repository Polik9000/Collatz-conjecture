#!/usr/bin/env python3
"""Convergents p/q of log2(3) and on which side they lie.
p/q > log2 3  <=>  2^p > 3^q  (side of positive cycles, 3x+1);  p/q < log2 3  <=>  3^q > 2^p (side of 3x-1).
Side test: exact integer comparison for p < 4000, else sign of p - q*log2(3) at 80 digits."""
from mpmath import mp, log
mp.dps = 80
x = log(3) / log(2)
a = []
y = x
for _ in range(20):
    ai = int(mp.floor(y)); a.append(ai); y = 1 / (y - ai)
h0, h1, k0, k1 = 0, 1, 1, 0
rows = []
for ai in a:
    h0, h1 = h1, ai * h1 + h0
    k0, k1 = k1, ai * k1 + k0
    p, q = h1, k1
    side = "2^p>3^q (strana 3x+1)" if (2 ** p > 3 ** q if p < 4000 else p - q * x > 0) else "3^q>2^p (strana 3x-1)"
    rows.append(f"p/q = {p}/{q}: {side}")
print("partial quotients:", a)
print("\n".join(rows))
