"""T0027 independent exact re-check of the virtual cycles written by build27.py (words27/virt_c*.txt): the general
2- and 3-adic size conditions of degree 1 (own code; no prefix computation, exact valuations):
  pairs:    for all i < j:  2^{v2(z)} 3^{v3(z)} <= |z|,  z = x_i - x_j       (an integer z != 0 is divisible by 2^{v2} 3^{v3})
  sums:     the same for z = x_i + x_j (i < j)
  partners: for all i and every periodic point rho = p/q of U_1 used in build27 (incl. -1, 1, -5, -7, -17):
            the same for z = x_i - rho, i.e. 2^{v2} 3^{v3} <= |x_i q - p|
  plus: minimality of x_0, strong L2 at run starts, delta = n - u alpha > 0, gcd(denominator, 6) = 1.
x_i = N_i / D exactly; for the rational x every condition is tested on the integer numerators over D.
Usage: python3 -I verify27.py FILE..."""
import sys, os, math
sys.set_int_max_str_digits(0)
from math import gcd
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from build27 import PART
def v2(z): return (z & -z).bit_length() - 1
for fn in sys.argv[1:]:
    f = open(fn).read().split(); u, n = int(f[1]), int(f[2]); w = list(map(int, f[4:]))
    assert len(w) == u and sum(w) == n
    D = (1 << n) - 3 ** u; assert D > 0
    S = 0; A = 0
    for a in w: S = 3 * S + (1 << A); A += a
    N = [S]
    for a in w[:-1]:
        t = 3 * N[-1] + D; assert t % (1 << a) == 0 and (t >> a) % 2 == 1; N.append(t >> a)
    assert (3 * N[-1] + D) >> w[-1] == S and (3 * N[-1] + D) % (1 << w[-1]) == 0
    assert min(N) == S and w[0] == 1 and w[-1] >= 2
    for i in range(u):
        if w[i] == 1 and w[i - 1] >= 2:
            r = 0
            while w[(i + r) % u] == 1: r += 1
            assert (1 << (r + 1)) * D <= N[i] + D, "strong L2"
    q = D // gcd(S, D); assert gcd(q, 6) == 1
    # pairs (exact): |N_i - N_j| >= 2^{v2(N_i - N_j)} D
    bad = 0; bads = 0
    Ns = sorted(N)
    for i in range(u):
        Ni = N[i]
        for j in range(i + 1, u):
            z = abs(Ni - N[j]); y = z >> v2(z)
            while y % 3 == 0: y //= 3
            if y < D: bad += 1                   # |z| / D < 2^{v2} 3^{v3}  <=>  odd-and-prime-to-3 part of z < D
            z = Ni + N[j]; y = z >> v2(z)        # sums x_i + x_j (partner -x_j, a point of a cycle of U_{-1})
            while y % 3 == 0: y //= 3
            if y < D: bads += 1
    # partners
    badp = 0; rhos = set(r for _, r in PART)
    for rho in rhos:
        p, qq = rho.numerator, rho.denominator
        for i in range(u):
            z = abs(N[i] * qq - p * D)
            if z == 0: continue
            y = z >> v2(z)
            while y % 3 == 0: y //= 3
            if y < D: badp += 1
    lam = n - u * math.log2(3)
    al = math.log2(3); Lam = lam * math.log(2)
    c_true = sum(1 for i in range(u) if w[i] == 1 and w[i - 1] >= 2)
    b = S.bit_length(); x0 = 2.0 ** ((b - 60) + math.log2(S >> (b - 60)) - ((D.bit_length() - 60) + math.log2(D >> (D.bit_length() - 60)))) if b > 60 else S / D
    Lb = math.log2(x0 * math.exp(Lam) + 1)
    Bb = Lb * (al ** c_true - 1) / ((al - 1) * (2 - al)) + Lam / ((2 - al) * math.log(2))
    print("%s: c=%d u=%d u/B=%.3f x0=%.1f L=%.2f n=%d delta=%.5f  differences: violations %d (of %d), sums: %d, partners: %d (of %d)  min-gap %.3f"
          % (os.path.basename(fn), c_true, u, u / Bb, x0, Lb, n, lam, bad, u * (u - 1) // 2, bads, badp, u * len(rhos),
             min(Ns[k + 1] - Ns[k] for k in range(u - 1)) / D), flush=True)
