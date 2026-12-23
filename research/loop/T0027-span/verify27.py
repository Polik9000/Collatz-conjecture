"""T0027 independent exact re-check of the virtual cycles written by build27.py (words27/virt_c*.txt), with the
STRONGER general form of the 2-adic size condition (no prefix computation, exact valuations):
  pairs:    for all i < j:  2^{v2(x_i - x_j)} <= |x_i - x_j|          (an integer z != 0 has |z| >= 2^{v2(z)})
  partners: for all i and every periodic point rho = p/q of U_1 used in build27 (and also rho = -1, 1, -5, -7, -17):
            2^{v2(x_i q - p)} <= |x_i q - p|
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
    bad = 0; worst = -1e9
    Ns = sorted(N)
    for i in range(u):
        Ni = N[i]
        for j in range(i + 1, u):
            z = abs(Ni - N[j]); e = v2(z)
            if (z >> e) < D:                     # |z| < 2^e D  <=>  violation
                if (z >> e) * 1 < D and z < (D << e): bad += 1
    # partners
    badp = 0; rhos = set(r for _, r in PART)
    for rho in rhos:
        p, qq = rho.numerator, rho.denominator
        for i in range(u):
            z = abs(N[i] * qq - p * D)
            if z == 0: continue
            if z < (D << v2(z)): badp += 1
    lam = n - u * math.log2(3)
    print("%s: u=%d n=%d delta=%.5f  pair violations %d (of %d)  partner violations %d (of %d)  min-gap %.3f"
          % (os.path.basename(fn), u, n, lam, bad, u * (u - 1) // 2, badp, u * len(rhos),
             min(Ns[k + 1] - Ns[k] for k in range(u - 1)) / D), flush=True)
