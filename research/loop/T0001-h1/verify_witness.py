#!/usr/bin/env python3
"""Independent check of the lower-bound witnesses for B3(N): plain iteration of the Collatz map
T(n) = (3n+1)/2 (n odd), n/2 (n even), with Marshall's definitions (Collatz/HercherMinima.lean):
orun n = number of odd steps before the first even value; nextMin n = first odd value after the
following even run.  Exact integers, no code shared with the PES / Join3 generators.

usage: verify_witness.py witness_3499_3519.txt N
each line: <claimed sum> <bit length> <n>"""
import sys

def T(n): return (3 * n + 1) // 2 if n % 2 else n // 2

def orun(n):
    t = 0
    while n % 2 == 1:
        n = T(n); t += 1
    return t, n

def next_min(n):
    _, m = orun(n)          # first even value
    m = T(m)
    while m % 2 == 0 and m > 0:
        m = T(m)
    return m

N = int(sys.argv[2]); best = 0
for line in open(sys.argv[1]):
    s, bl, n = line.split(); s, n = int(s), int(n)
    assert n % 2 == 1 and 0 < n < 2 ** N, "not an odd n < 2^N"
    r0, _ = orun(n); n1 = next_min(n); r1, _ = orun(n1); n2 = next_min(n1); r2, _ = orun(n2)
    print(f"n ({n.bit_length()} bits): rises {r0} + {r1} + {r2} = {r0 + r1 + r2} (claimed {s})")
    assert r0 + r1 + r2 == s
    best = max(best, s)
print(f"OK: B3({N}) >= {best}")
