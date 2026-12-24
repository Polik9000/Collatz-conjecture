"""T0031 red team of Cycles.Shift.SHyp.cover (block theorem, min frame) and SHyp.block_step on positive
cycles of U_d (d > 0), where the Lean statements hold verbatim (d enters only the numerics: Lemma M, hX).

For each positive cycle (rotated to its minimum x_0) and each (Hm, Q) with Hm < u:
  (1) (cycles with u <= UB = 120) every block: for every start p < u, shift 1 <= h <= Hm, stretch length L (maximal agreement,
      and also L = 0) and gap g <= Q with p + L + 1 + g <= u, check
        (L + 1 + g) log 2 < psi_p   and   psi_{p+L+1+g} <= alpha psi_p,
      psi_p = phi_p + Q log 2, phi_p = log(2 x_0 E^2 (3/2)^Hm) + h_p, h_p = p log 3 - A_p log 2;
  (2) the minimum number m of blocks of a cover of [0, u) (dynamic programming: from p every
      p' in [p+1, p + Lmax(p) + 1 + Q] is reachable), and check
        u log 2 <= psi_0 G(m),  G(m) = sum_{j<m} alpha^j.
The minimum over all covers is the hardest case of (2). Floating point with logs; margins reported.
Input: lines 'd u n x0 a_0 .. a_{u-1}' (research/loop/T0020-luca/cyc5001.txt).
Usage: python3 -I test31.py FILE"""
import sys, math

AL = math.log2(3); L2 = math.log(2); L3 = math.log(3)
GRID_H = (1, 2, 3, 5, 10, 30); GRID_Q = (0, 1, 3, 10, 30); UB = 120
ncyc = ntest = nblk = 0
viol_blk = viol_cov = 0
tight_cov = (1e18, None); tight_blk1 = (1e18, None); tight_blk2 = (1e18, None)
for line in open(sys.argv[1]):
    f = line.split(); d, u, n, x0 = map(int, f[:4]); w = list(map(int, f[4:]))
    if d <= 0 or x0 <= 0 or u < 2: continue
    x = [x0]
    for a in w[:-1]: x.append((3 * x[-1] + d) >> a)
    assert (3 * x[-1] + d) >> w[-1] == x0 and len(set(x)) == u and sum(w) == n
    assert all((3 * x[k] + d) == (x[(k + 1) % u] << w[k]) for k in range(u))
    r = min(range(u), key=lambda t: x[t])
    x = x[r:] + x[:r]; w = w[r:] + w[:r]
    ncyc += 1
    lam = n * L2 - u * L3
    A = [0]
    for a in w: A.append(A[-1] + a)
    hgt = [p * L3 - A[p] * L2 for p in range(u + 1)]
    for Hm in GRID_H:
        if Hm >= u: break
        # maximal agreement run from p for shift h (cyclic word)
        run = []
        for h in range(1, Hm + 1):
            rr = [0] * (u + 1)
            # run lengths on the doubled word, capped later
            ww = w + w
            eq = [1 if ww[j] == ww[j + h] else 0 for j in range(u + u - h)]
            cur = 0; rl = [0] * (2 * u)
            for j in range(len(eq) - 1, -1, -1):
                cur = cur + 1 if eq[j] else 0
                rl[j] = cur
            run.append(rl)
        lmax = [max(run[h - 1][p] for h in range(1, Hm + 1)) for p in range(u)]
        for Q in GRID_Q:
            ntest += 1
            base = math.log(2 * x[0]) + 2 * lam + Hm * math.log(1.5)
            psi = [base + hgt[p] + Q * L2 for p in range(u + 1)]
            # (1) blocks
            for p in (range(u) if u <= UB else ()):
                for h in range(1, Hm + 1):
                    Lm = run[h - 1][p]
                    for Lc in {0, Lm}:
                        for g in range(Q + 1):
                            if p + Lc + 1 + g > u: break
                            q2 = p + Lc + 1 + g
                            nblk += 1
                            m1 = psi[p] - (Lc + 1 + g) * L2
                            m2 = AL * psi[p] - psi[q2]
                            if m1 <= 1e-9: viol_blk += 1
                            if m2 < -1e-9: viol_blk += 1
                            if m1 < tight_blk1[0]: tight_blk1 = (m1, (d, u, Hm, Q, p, h, Lc, g))
                            if m2 < tight_blk2[0]: tight_blk2 = (m2, (d, u, Hm, Q, p, h, Lc, g))
            # (2) minimum cover
            INF = 10 ** 9
            fm = [INF] * (u + 1); fm[u] = 0
            for p in range(u - 1, -1, -1):
                hi = min(u, p + lmax[p] + 1 + Q)
                fm[p] = 1 + min(fm[p + 1:hi + 1])
            m = fm[0]
            G = (AL ** m - 1) / (AL - 1)
            ratio = psi[0] * G / (u * L2)
            if ratio < 1 - 1e-12: viol_cov += 1
            if ratio < tight_cov[0]: tight_cov = (ratio, (d, u, Hm, Q, m, x[0]))
print("positive cycles %d, (cycle, Hm, Q) tests %d, block checks (u <= %d) %d" % (ncyc, ntest, UB, nblk))
print("violations: block inequalities %d, cover inequality %d" % (viol_blk, viol_cov))
print("tightest (1a) psi_p - len log 2 = %.4g at (d,u,Hm,Q,p,h,L,g) = %s" % tight_blk1)
print("tightest (1b) alpha psi_p - psi_next = %.4g at %s" % tight_blk2)
print("tightest (2) psi_0 G(m_min) / (u log 2) = %.4f at (d,u,Hm,Q,m_min,x_min) = %s" % tight_cov)
