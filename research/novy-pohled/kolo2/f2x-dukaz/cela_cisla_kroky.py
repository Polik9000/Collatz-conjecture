"""
Kontroly celociselnych obdob kroku dukazu (presna aritmetika, Python int).
T_d(n) = n/2 pro sude n, (3n+d)/2 pro liche n, d = +1 nebo -1.

  K1  T_{-1}(n) = floor(3^e n / 2),  T_{+1}(n) = ceil(3^e n / 2),  e = n mod 2   (n >= 1)
  K2  beh lichych kroku:  T_d^m(n) + d = 3^m (n + d) / 2^m,  m = v2(n + d)
  K3  zmena log2 velikosti v lichem kroku: log2 T(n) - log2 n = log2(3/2) + log2(1 + d/(3n))
  K4  bitova podoba: (3n-1)/2 = n + (n>>1),  (3n+1)/2 = n + (n>>1) + 1  (n liche),
      kdezto v F2[x]: ((x+1)f+1)/x = f XOR (f>>1)
  K5  symetrie T_{-1}(n) = -T_{+1}(-n) pro vsechna cela n
"""
from math import log2

def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2

def v2(n):
    return (n & -n).bit_length() - 1

LIM = 200000
for n in range(1, LIM):
    e = n % 2
    assert T(n, -1) == (3**e * n) // 2
    assert T(n, +1) == -((-(3**e) * n) // 2)          # ceil
print("K1 ok: 3n-1 = floor(3^e n/2), 3n+1 = ceil(3^e n/2) pro 1 <= n <", LIM)

for d in (+1, -1):
    for n in range(-LIM + 1, LIM, 2):                   # licha n
        if n + d == 0:
            continue                                    # pevny bod n = -d
        m = v2(n + d)
        h = n
        for _ in range(m):
            assert h % 2 != 0
            h = T(h, d)
        assert h % 2 == 0
        assert (h + d) * 2**m == 3**m * (n + d)
print("K2 ok: T_d^m(n)+d = 3^m (n+d)/2^m pro licha |n| <", LIM, "a d = +-1")

for n in (1, 3, 5, 7, 101, 10**6 + 1):
    for d in (+1, -1):
        lhs = log2(T(n, d)) - log2(n) if T(n, d) > 0 else float('-inf')
        rhs = log2(1.5) + log2(1 + d / (3 * n))
        assert abs(lhs - rhs) < 1e-12
print("K3 ok (vzorek)")

for n in range(1, LIM, 2):
    assert T(n, -1) == n + (n >> 1)
    assert T(n, +1) == n + (n >> 1) + 1
print("K4 ok: (3n-1)/2 = n + (n>>1), (3n+1)/2 = n + (n>>1) + 1")

for n in range(-LIM, LIM):
    assert T(n, -1) == -T(-n, +1)
print("K5 ok: T_{-1}(n) = -T_{+1}(-n)")
