"""T0029 red team of the Lean statement Cycles.Shift.SHyp.shift on positive cycles of U_d (d > 0).

The Lean proof uses the step 3x + 1 only through x_k tau_k <= x_0 E (Boehm-Sontacchi) and
3 Delta = 2^a Delta' on agreement positions; both hold verbatim for 3x + d, d > 0.  So the
statement must hold for every positive cycle of x -> (3x + d)/2^a.  Checked here, for every shift
0 < h < u (no filtering):
  (main)  (u + 1) log 2 < phi_0 * G(s + 1),  phi_0 = log(2 x_0 E^2 (3/2)^h),  G(N) = sum_{j<N} alpha^j,
          x_0 = cycle minimum, E = 2^n / 3^u, s = #{k < u : a_k != a_{k+h}} (cyclic);
  (exact, u <= EXACT_U) for every agreement segment [p, p+L) (p <= u, word read from the minimum):
          2^S divides Delta_p = x_{p+h} - x_p and 2^S < max(x_p, x_{p+h})          (two_pow_lt)
          max(x_p, x_{p+h}) tau_p <= K = x_0 E^2 (3/2)^h  (integer cross-multiplied)  (size)
Input: lines 'd u n x0 a_0 .. a_{u-1}' (research/loop/T0020-luca/cyc5001.txt).
Usage: python3 -I test29.py FILE [EXACT_U]"""
import sys, math
import numpy as np

AL = math.log2(3)
EXACT_U = int(sys.argv[2]) if len(sys.argv) > 2 else 120
ncyc = npairs = nexact = 0
viol = {"main": 0, "div": 0, "lt": 0, "size": 0}
tight = (1e9, None)   # min of phi_0 G(s+1) / ((u+1) log 2)
for line in open(sys.argv[1]):
    f = line.split(); d, u, n, x0 = map(int, f[:4]); w = list(map(int, f[4:]))
    if d <= 0 or x0 <= 0 or u < 2: continue
    x = [x0]
    for a in w[:-1]: x.append((3 * x[-1] + d) >> a)
    assert (3 * x[-1] + d) >> w[-1] == x0 and len(set(x)) == u and sum(w) == n
    for i in range(u): assert 3 * x[i] + d == (x[(i + 1) % u] << w[i])
    r = min(range(u), key=lambda t: x[t])           # rotate to the minimum
    x = x[r:] + x[:r]; w = w[r:] + w[:r]
    ncyc += 1
    W = np.array(w)
    lam = n * math.log(2) - u * math.log(3)
    assert lam > 0
    base = math.log(2 * x[0]) + 2 * lam
    for h in range(1, u):
        s = int(np.count_nonzero(W != np.roll(W, -h)))
        phi0 = base + h * math.log(1.5)
        G = (AL ** (s + 1) - 1) / (AL - 1)
        ratio = phi0 * G / ((u + 1) * math.log(2))
        npairs += 1
        if ratio < tight[0]: tight = (ratio, (d, u, h, s, x[0]))
        if ratio <= 1 + 1e-9: viol["main"] += 1
        if u <= EXACT_U:
            nexact += 1
            xx = lambda k: x[k % u]
            ww = lambda k: w[k % u]
            A = [0]
            for k in range(2 * u + 1): A.append(A[-1] + ww(k))
            p = 0
            while p <= u:
                L = 0
                while p + L < 2 * u and ww(p + L) == ww(p + L + h): L += 1
                S = A[p + L] - A[p]
                D = xx(p + h) - xx(p)
                M = max(xx(p), xx(p + h))
                if D == 0 or D % (1 << S) != 0: viol["div"] += 1
                if not (1 << S) < M: viol["lt"] += 1
                # M 2^{A_p} / 3^p <= x_0 2^{2n} 3^{h} / (3^{2u} 2^{h})
                if M * (1 << A[p]) * 3 ** (2 * u) * (1 << h) > x[0] * (1 << (2 * n)) * 3 ** h * 3 ** p:
                    viol["size"] += 1
                p = p + L + 1
print("positive cycles %d, (cycle, shift) pairs %d, exact segment checks on %d pairs (u <= %d)"
      % (ncyc, npairs, nexact, EXACT_U))
print("violations:", viol)
print("tightest main: phi_0 G(s+1) / ((u+1) log 2) = %.4f at (d, u, h, s, x_min) = %s" % tight)
