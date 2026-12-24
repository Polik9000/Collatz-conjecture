"""T0045 red team: stopping time sigma(n) vs coefficient stopping time kappa(n) for n < 2^20,
and sigma_eq_kappa (n > 4^k, kappa(n) <= k  =>  sigma(n) = kappa(n)) exhaustively on a window.
Exact integers.  Usage: python3 -I test45.py
"""
import sys

def T(n):
    return n // 2 if n % 2 == 0 else (3 * n + 1) // 2

def sigma(n, cap=10 ** 4):
    m = n
    for k in range(cap):
        if m < n:
            return k
        m = T(m)
    return None

def kappa(n, cap=10 ** 4):
    a, m = 0, n
    for k in range(cap):
        if 3 ** a < 2 ** k:
            return k
        a += m % 2; m = T(m)
    return None

fails = 0
diff = [n for n in range(2, 2 ** 20) if sigma(n) != kappa(n)]
print("n in [2, 2^20) with sigma != kappa:", diff[:20], len(diff))
print("n = 0, 1: sigma =", sigma(0), sigma(1), " kappa =", kappa(0), kappa(1))
for k in range(0, 8):
    for n in range(4 ** k + 1, 4 ** k + 2 ** (k + 8)):
        kk = kappa(n)
        if kk is not None and kk <= k and sigma(n) != kk:
            print("SIGMA_EQ_KAPPA FAIL", k, n); fails += 1
print("FAILS:", fails)
sys.exit(1 if fails else 0)
