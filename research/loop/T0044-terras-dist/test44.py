"""T0044 red team for Cycles/TerrasDist.lean (exact integer arithmetic).

* desc_iff: for 4^k < n < 4^k + 2^(k+8), k <= 6: a drop within k steps iff 3^{a_j(n mod 2^k)} < 2^j
  for some j <= k
* the library's FCount(1..11) = [1,3,6,13,28,56,115,237,474,960,1920] recomputed
* empirical density of {n < 2^20 : drop within k} against F(k), k = 1..11
Usage: python3 -I test44.py
"""
import sys

def T(n):
    return n // 2 if n % 2 == 0 else (3 * n + 1) // 2

def crit(r, k):
    a, m = 0, r
    for j in range(k + 1):
        if 3 ** a < 2 ** j:
            return True
        if j < k:
            a += m % 2; m = T(m)
    return False

def drop(n, k):
    m = n
    for j in range(k + 1):
        if m < n:
            return True
        m = T(m)
    return False

fails = 0
for k in range(0, 7):
    for n in range(4 ** k + 1, 4 ** k + 2 ** (k + 8)):
        if drop(n, k) != crit(n % 2 ** k, k):
            print("DESC_IFF FAIL", k, n); fails += 1
lib = [1, 3, 6, 13, 28, 56, 115, 237, 474, 960, 1920]
FC = [sum(1 for r in range(2 ** k) if crit(r, k)) for k in range(1, 12)]
print("FCount 1..11:", FC, "library match:", FC == lib)
fails += FC != lib
X = 2 ** 20
for k in range(1, 12):
    D = sum(1 for n in range(X) if drop(n, k))
    print(f"k={k:2d}: density below 2^20 = {D / X:.6f}, F(k) = {FC[k-1] / 2 ** k:.6f}, |D - F X| = {abs(D - FC[k-1] * X // 2 ** k)}  (<= 4^k + 1 = {4 ** k + 1})")
    if abs(D * 2 ** k - FC[k - 1] * X) > (4 ** k + 1) * 2 ** k:
        print("DENSITY FAIL", k); fails += 1
print("FAILS:", fails)
sys.exit(1 if fails else 0)
