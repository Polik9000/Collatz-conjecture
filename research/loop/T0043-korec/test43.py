"""T0043 red team for Cycles/Korec.lean (exact integer arithmetic).

* variance: sum_{r<2^k} (2 a_k(r) - k)^2 = k 2^k, k <= 20, d in {1, 5, 7}
* many_card: #{r : a_k(r) >= (1/2+delta) k} <= 2^k / (4 delta^2 k) for delta in {0.05, 0.1, 0.2}
* T_iter_eq_C_iter: the first 300 T-iterates of n < 10^4 occur in the C-orbit, in order
* good_lt at theta = 4/5 (beta, delta, gamma as in the proof, s = 3): random n with
  2^k <= n < 2^(k+s+1), a_k(n) < beta k and k above the threshold give T^k(n)^5 < n^4
* empirical Korec fraction for theta = 4/5 on n < 2^16 (information only)
Usage: python3 -I test43.py
"""
import math, random, sys
from fractions import Fraction

def T(n, d=1):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2

def C(n):
    return n // 2 if n % 2 == 0 else 3 * n + 1

def run(n, k, d=1):
    a = 0
    for _ in range(k):
        a += n % 2
        n = T(n, d)
    return a, n

fails = 0
for d in (1, 5, 7):
    for k in range(0, 21):
        A = [run(r, k, d)[0] for r in range(2 ** k)]
        V = sum((2 * a - k) ** 2 for a in A)
        if V != k * 2 ** k:
            print("VARIANCE FAIL", d, k, V); fails += 1
        if k > 0:
            for delta in (Fraction(1, 20), Fraction(1, 10), Fraction(1, 5)):
                many = sum(1 for a in A if (Fraction(1, 2) + delta) * k <= a)
                if many * 4 * delta ** 2 * k > 2 ** k:
                    print("CHEBYSHEV FAIL", d, k, delta, many); fails += 1
    if d == 1:
        k = 20
        A = [run(r, k)[0] for r in range(2 ** k)]
        print("k=20: #a>=0.6k =", sum(1 for a in A if 10 * a >= 6 * k), "Chebyshev bound", 2 ** k / (4 * 0.01 * k))

for n in range(1, 10 ** 4):
    m, t = n, n
    for _ in range(300):
        t = T(t)
        steps = 0
        while m != t:
            m = C(m); steps += 1
            if steps > 2:
                print("T->C FAIL", n); fails += 1; break
        if steps > 2:
            break

theta = 0.8
L2, L3 = math.log(2), math.log(3)
beta = (0.5 + theta * L2 / L3) / 2
gamma = theta * L2 - beta * L3
s = 3
K = math.ceil(L2 * (1 + (1 - theta) * (s + 1)) / gamma) + 1
print(f"theta=4/5: beta={beta:.6f}, delta={beta-0.5:.6f}, gamma={gamma:.6f}, threshold k >= {K}")
random.seed(43)
checked = 0
for k in (K, K + 37, 2 * K):
    for _ in range(40):
        n = random.randrange(2 ** k, 2 ** (k + s + 1))
        a, t = run(n, k)
        if a < beta * k:
            checked += 1
            if not t ** 5 < n ** 4:
                print("GOOD_LT FAIL", k, n); fails += 1
print("good_lt checked:", checked)

X = 2 ** 16
hit = 0
for n in range(X):
    m, ok = n, False
    for _ in range(2000):
        if m ** 5 < n ** 4:
            ok = True; break
        m = C(m)
    hit += ok
print(f"n < 2^16 with a C-iterate below n^(4/5): {hit} of {X}")
print("FAILS:", fails)
sys.exit(1 if fails else 0)
