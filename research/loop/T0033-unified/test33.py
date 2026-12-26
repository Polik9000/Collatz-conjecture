"""T0033 red team of Theorem U (height-controlled shifts, descent-free gaps) on positive cycles of U_d (d > 0).

Setting: cycle rotated to its minimum x_0, exponent word a_0..a_{u-1} (u-periodic), heights
h_k = k log 3 - A_k log 2 for k <= 2u, Lambda = A_u log 2 - u log 3 > 0, E = e^Lambda.

(S) generalized segment lemma, for cycles with u <= UB: for every p < u, shift 1 <= s < u and the
    maximal agreement length L (a_{p+j} = a_{p+s+j}, j < L), with S = a_p + .. + a_{p+L-1}:
      exact:  2^S divides x_{p+s} - x_p, x_{p+s} != x_p, 2^S < max(x_p, x_{p+s});
      float:  S log 2 < log(x_0 E^2) + max(0, h_{p+s} - h_p) + h_p.
(U) for (D, Q) in a grid and cycles with u <= UB: block = stretch [p, p+L) agreeing with some shift s,
    1 <= s < u, with h_{p+s} - h_p <= D, then one arbitrary letter (the break), then a gap with at most Q
    letters equal to 1 (any number of letters >= 2). Checks
      per block (every p, L = Lmax_D(p), every admissible gap end p'):  (L+1+Q) log 2 < psi_p and
        psi_{p'} <= alpha psi_p, psi_p = log(2 x_0 E^2) + D + Q log 2 + h_p;
      minimum cover (dynamic programming, m blocks):  #ones log 2 <= psi_0 G(m) and
        u <= (#ones + Lambda/log 2)/(2 - alpha), and sum_t (L_t + 1 + Q) log 2 <= psi_0 G(m) on that cover.
Usage: python3 -I test33.py FILE [UB]"""
import sys, math

AL = math.log2(3); L2 = math.log(2); L3 = math.log(3)
UB = int(sys.argv[2]) if len(sys.argv) > 2 else 150
GRID_D = (0, 1, 3, 10, 30); GRID_Q = (0, 1, 3, 10)
ncyc = npair = nblk = ncov = 0
vS = vB = vC = 0
tS = (1e18, None); tB1 = (1e18, None); tB2 = (1e18, None); tC = (1e18, None); tU = (1e18, None)
for line in open(sys.argv[1]):
    f = line.split(); d, u, n, x0 = map(int, f[:4]); w = list(map(int, f[4:]))
    if d <= 0 or x0 <= 0 or u < 2 or u > UB: continue
    x = [x0]
    for a in w[:-1]: x.append((3 * x[-1] + d) >> a)
    assert all((3 * x[k] + d) == (x[(k + 1) % u] << w[k]) for k in range(u)) and len(set(x)) == u
    r = min(range(u), key=lambda t: x[t]); x = x[r:] + x[:r]; w = w[r:] + w[:r]
    ncyc += 1
    lam = n * L2 - u * L3; assert lam > 0
    ww = w * 3
    A = [0]
    for a in ww[:2 * u + 1]: A.append(A[-1] + a)
    hg = [k * L3 - A[k] * L2 for k in range(2 * u + 1)]
    base = math.log(x[0]) + 2 * lam
    # maximal agreement lengths run[s][p]
    run = {}
    for s in range(1, u):
        rl = [0] * (2 * u + 1); cur = 0
        for j in range(2 * u - 1, -1, -1):
            cur = cur + 1 if ww[j] == ww[j + s] else 0
            rl[j] = min(cur, u)
        run[s] = rl
    # (S)
    for p in range(u):
        for s in range(1, u):
            L = run[s][p]; S = A[p + L] - A[p]
            xp, xq = x[p], x[(p + s) % u]
            npair += 1
            ok = xp != xq and (xq - xp) % (1 << S) == 0 and (1 << S) < max(xp, xq)
            mg = base + max(0.0, hg[p + s] - hg[p]) + hg[p] - S * L2
            if not ok or mg <= 1e-9: vS += 1
            if mg < tS[0]: tS = (mg, (d, u, p, s, L, S))
    ones = [1 if a == 1 else 0 for a in ww]
    co = [0]
    for o in ones[:2 * u + 1]: co.append(co[-1] + o)
    nones = co[u]
    for Dk in GRID_D:
        D = Dk * L2
        lmax = [max([run[s][p] for s in range(1, u) if hg[p + s] - hg[p] <= D + 1e-12] + [0]) for p in range(u)]
        for Q in GRID_Q:
            psi = [math.log(2) + base + D + Q * L2 + hg[k] for k in range(u + 1)]
            reach = []
            for p in range(u):
                L = min(lmax[p], u - p - 1)
                ends = [q for q in range(p + 1, u + 1) if q <= p + L + 1 or co[q] - co[p + L + 1] <= Q]
                reach.append(ends)
                for q in ends:
                    Lq = min(L, q - p - 1)
                    nblk += 1
                    m1 = psi[p] - (Lq + 1 + Q) * L2
                    m2 = AL * psi[p] - psi[q]
                    if m1 <= 1e-9 or m2 < -1e-9: vB += 1
                    if m1 < tB1[0]: tB1 = (m1, (d, u, Dk, Q, p, Lq, q))
                    if m2 < tB2[0]: tB2 = (m2, (d, u, Dk, Q, p, Lq, q))
            INF = 10 ** 9
            fm = [INF] * (u + 1); fm[u] = 0; nxt = [None] * (u + 1)
            for p in range(u - 1, -1, -1):
                for q in reach[p]:
                    if 1 + fm[q] < fm[p]: fm[p] = 1 + fm[q]; nxt[p] = q
            m = fm[0]
            G = (AL ** m - 1) / (AL - 1)
            # the cover found: sum of (L_t + 1 + Q)
            p = 0; tot = 0
            while p < u:
                q = nxt[p]; tot += min(lmax[p], q - p - 1) + 1 + Q; p = q
            ncov += 1
            c1 = psi[0] * G - nones * L2
            c2 = psi[0] * G - tot * L2
            c3 = (nones + lam / L2) / (2 - AL) - u
            if c1 < -1e-9 or c2 < -1e-9 or c3 < -1e-9: vC += 1
            ratio = psi[0] * G / (tot * L2)
            if ratio < tC[0]: tC = (ratio, (d, u, Dk, Q, m, x[0]))
            if c3 < tU[0]: tU = (c3, (d, u, nones))
print("positive cycles (u <= %d): %d" % (UB, ncyc))
print("(S) pairs %d, violations %d; tightest float margin %.4g at (d,u,p,s,L,S) = %s" % (npair, vS, tS[0], tS[1]))
print("(U) block checks %d, violations %d" % (nblk, vB))
print("    tightest psi_p - (L+1+Q) log 2 = %.4g at (d,u,D/log2,Q,p,L,end) = %s" % tB1)
print("    tightest alpha psi_p - psi_end = %.4g at %s" % tB2)
print("    covers %d, violations %d; tightest psi_0 G(m)/(sum (L_t+1+Q) log 2) = %.4f at (d,u,D,Q,m,x0) = %s" % (ncov, vC, tC[0], tC[1]))
print("    tightest (ones + Lambda/log 2)/(2 - alpha) - u = %.4g at (d,u,ones) = %s" % tU)
