#!/usr/bin/env python3
"""T0016: one block-Christoffel word at a realistic size (illustration of Corollary B, not needed for the proof).
C = lower Christoffel word with A letters a, B letters b, m = A + B = 151000, phi(a) = 10, phi(b) = 11, so k = 302000
and x = m + B; B is the largest integer with gcd(B, m) = 1 and k > alpha x (a positive 3x+1 cycle needs 2^k > 3^x).
(Note: this (k, x) has eps = 2.83, so it cannot be a cycle (a cycle needs eps <= tau x); the demo only shows
the size of p_w(n*).)  Prints k, x, H*(w) (exact walk), the bound of Lemma O, n* of Corollary B (with the true eps), the exact cyclic
complexity p_w(n*) (set of all k cyclic factors as strings), the Lemma K bound, and whether p_w(n*) < k."""
import math, time
from math import gcd
import mpmath
mpmath.mp.dps = 40
AL = mpmath.log(3)/mpmath.log(2)
t0 = time.time()
m = 151000
B = int(m*(2/math.log2(3) - 1))
while gcd(B, m) != 1 or not 2*m > float(AL)*(m + B): B -= 1
A = m - B
C = ''.join('b' if ((j+1)*B)//m - (j*B)//m == 1 else 'a' for j in range(m))
w = ''.join('10' if c == 'a' else '11' for c in C)
k, x = len(w), w.count('1')
assert 2**k > 3**x and k == 2*m and x == m + B
eps = k - AL*x
o, S = 0, [mpmath.mpf(0)]
for i, c in enumerate(w):
    o += (c == '1'); S.append(AL*o - (i+1))
Hs = max(S) - min(S)
sig = {'a': AL - 2, 'b': 2*AL - 2}
Rp = max(mpmath.mpf(0), AL - 1, 2*AL - 2); Rm = mpmath.mpf(0)   # prefixes of 10: 1 -> a-1; of 11: 1, 11 -> a-1, 2a-2
Hb = Rp + Rm + abs(sig['a'] - sig['b']) + abs(eps)
Lam = k*mpmath.log(2) - x*mpmath.log(3)
nstar = int(mpmath.ceil(Hb + abs(eps) + mpmath.log(x/mpmath.mpf(3), 2) + mpmath.log(1092.3, 2) + 13.3*mpmath.log(k, 2)))
ss = w + w[:nstar]
p = len({ss[i:i+nstar] for i in range(k)})
lam = mu = 2
bound = lam*(-(-(nstar-1)//mu) + 2)
print(f"A = {A}, B = {B}, k = {k}, x = {x}, eps = k - alpha x = {mpmath.nstr(eps, 6)}, Lambda = {mpmath.nstr(Lam, 6)}")
print(f"H*(w) = {mpmath.nstr(Hs, 8)} <= Lemma O bound {mpmath.nstr(Hb, 8)}")
print(f"n* = {nstar};  p_w(n*) = {p} <= Lemma K bound {bound};  p_w(n*) < k: {p < k}")
print(f"(1/Lambda for this (k, x) is {mpmath.nstr(1/Lam, 6)}, Rhin allows up to {mpmath.nstr(1092.3*mpmath.mpf(k)**13.3, 6)})")
print(f"time {time.time()-t0:.1f} s")
