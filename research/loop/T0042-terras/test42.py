"""T0042 red team: the finite ingredients of Cycles/Terras.lean, checked exhaustively.

* sum_{r < 2^k} 2^{a_k(r)} = 3^k                      (sum_two_pow_oddCount)
* |bad k|^5 * 8^k <= 243^k                            (bad_card)
* survivors of the library's sieve are bad residues   (2^16 - FCount 16 = 2114)
* descent: n > 4^k, 3^{a_k(n)} < 2^k  =>  T^k(n) < n  (descent), exhaustive on a window
* compl_card for x <= 2^18 and every k <= 9
* the same for 3x+d (d = 5, 7): the proof never uses d = 1
Exact integer arithmetic only.  Usage: python3 -I test42.py
"""
import sys

def T(n, d=1):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2

def a_k(n, k, d=1):
    a = 0
    for _ in range(k):
        a += n % 2
        n = T(n, d)
    return a, n

fails = 0
for d in (1, 5, 7):
    for k in range(0, 21):
        s = 0
        bad = 0
        for r in range(2 ** k):
            a, _ = a_k(r, k, d)
            s += 2 ** a
            if 2 ** k <= 3 ** a:
                bad += 1
        if s != 3 ** k:
            print("SUM FAIL", d, k, s); fails += 1
        if bad ** 5 * 8 ** k > 243 ** k:
            print("CHERNOFF FAIL", d, k, bad); fails += 1
        if d == 1 and k in (10, 16, 20):
            print(f"d={d} k={k}: bad={bad}, bad/2^k={bad/2**k:.4f}, (243/256)^(k/5)={(243/256)**(k/5):.4f}")
    # descent window, generalised bound 2^k T^k n < 3^a (n + d 2^k), so n > d 4^k suffices
    for k in range(1, 9):
        lo = d * 4 ** k
        for n in range(lo + 1, lo + 2 ** (k + 6)):
            a, t = a_k(n, k, d)
            if 2 ** k * t >= 3 ** a * (n + d * 2 ** k):
                print("AFFINE FAIL", d, k, n); fails += 1
            if 3 ** a < 2 ** k and not t < n:
                print("DESCENT FAIL", d, k, n); fails += 1

# survivors of the library's 2^16 sieve
k = 16
surv = 0; bad16 = 0; notbad = 0
for r in range(2 ** k):
    n = r; a = 0; stops = False
    for j in range(k + 1):
        if 3 ** a < 2 ** j:
            stops = True
        if j < k:
            a += n % 2; n = T(n)
    isbad = 2 ** k <= 3 ** a
    bad16 += isbad
    if not stops:
        surv += 1
        if not isbad:
            notbad += 1
print("sieve survivors 2^16:", surv, "(library: 2114); survivors not bad:", notbad, "; bad:", bad16)
if surv != 2114 or notbad:
    fails += 1

# compl_card: numbers below x without any descent (searched up to 10^4 steps)
X = 2 ** 18
nodesc = []
for n in range(X):
    m, ok = n, False
    for _ in range(10000):
        m = T(m)
        if m < n:
            ok = True; break
    if not ok:
        nodesc.append(n)
print("n < 2^18 without descent:", nodesc)
for k in range(0, 10):
    B = sum(1 for r in range(2 ** k) if 2 ** k <= 3 ** a_k(r, k)[0])
    for x in (1, 2, 3, 100, 4 ** k + 2, X):
        c = sum(1 for n in nodesc if n < x)
        if c > 4 ** k + 1 + (x // 2 ** k + 1) * B:
            print("COMPL FAIL", k, x); fails += 1
print("FAILS:", fails)
sys.exit(1 if fails else 0)
