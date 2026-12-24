"""T0027: where do the sum violations (2^{v2(z)} 3^{v3(z)} > z, z = x_i + x_j) of the virtual cycles sit?
For each violating pair: log2 x_i, log2 x_j, v2, v3, and the excess log2(2^{v2}3^{v3}/z).  Usage: python3 -I sumloc27.py FILE..."""
import sys, math, os
sys.set_int_max_str_digits(0)
def v2(z): return (z & -z).bit_length() - 1
def lg(m):
    b = m.bit_length(); return b - 60 + math.log2(m >> (b - 60)) if b > 60 else math.log2(m)
for fn in sys.argv[1:]:
    f = open(fn).read().split(); u, n = int(f[1]), int(f[2]); w = list(map(int, f[4:]))
    D = (1 << n) - 3 ** u; S = 0; A = 0
    for a in w: S = 3 * S + (1 << A); A += a
    N = [S]
    for a in w[:-1]: N.append((3 * N[-1] + D) >> a)
    lD = lg(D); out = []
    for i in range(u):
        for j in range(i + 1, u):
            z = N[i] + N[j]; e2 = v2(z); y = z >> e2; e3 = 0
            while y % 3 == 0: y //= 3; e3 += 1
            if y < D:
                out.append("(%.1f, %.1f; v2=%d v3=%d excess %.2f bits)" % (lg(N[i]) - lD, lg(N[j]) - lD, e2, e3, e2 + e3 * math.log2(3) - (lg(z) - lD)))
    print(os.path.basename(fn), "u=%d" % u, "sum violations:", len(out), " ".join(out))
