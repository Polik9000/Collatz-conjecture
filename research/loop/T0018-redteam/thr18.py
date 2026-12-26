#!/usr/bin/env python3
"""T0018: independent recomputation of the K5 threshold (T0015): for a^p b^q the shift-1 decomposition has k = 2 blocks
a^p, b^q with empty windows (h = 1, q = 0).  Theorem A with exact constants and, for a positive cycle,
log2(1/|1 - mu|) <= log2(1 + 1/Lambda) <= log2(1 + 1092.27 n^13.3) (Lagarias Lemma 2.2(1): 1/Lambda <= (1200/ln 3) n^13.3),
log2(1/mu) = Lambda/ln 2 <= (1 + ln u)/(3 ln 2), n <= alpha u + (1 + ln u)/(3 ln 2).  Prints the largest u with bound >= u."""
import math
AL = math.log2(3)
def bound(u):
    n = AL*u + (1 + math.log(u))/(3*math.log(2))
    lam = (AL*1 + math.log2(4.5)*1 + 0 + math.log2(1 + 1200/math.log(3)*n**13.3) + 0 + math.log2(2) + 0
           + math.log2(5) + ((1 + math.log(u))/(3*math.log(2)))/(AL - 1))
    return (lam + 0)*(AL**2 - 1)/(AL - 1)
last = max(u for u in range(2, 5000) if bound(u) >= u)
print(f"largest u with Theorem-A bound >= u (two runs, exact constants, n <= alpha u + drift): {last}; "
      f"bound(last) = {bound(last):.2f}; bound(400) = {bound(400):.2f}")
