#!/usr/bin/env python3
"""T0020: numerical red team of Theorem L (effective Luca) on positive cycles of U_d (d > 0, x_min > d).
Theorem L (d-version): c = number of maximal runs of the letter 1 (cyclically), c >= 1,
   u <= log2(d + 2 c d e^{2 Lambda} / Lambda) * (alpha^c - 1)/((alpha - 1)(2 - alpha)) + Lambda/((2 - alpha) ln 2),
   and x_min <= 2 c d e^Lambda / Lambda.
Also checks the intermediate claims: r_j <= v_j^+ + L (heights from the minimum), x_min bound.
Input: lines 'd u n xmin a_0 .. a_{u-1}' (cycles18.c format).  Usage: python3 -I thmL20.py FILE"""
import sys, math
import mpmath as mp
mp.mp.dps = 50
AL = math.log2(3)
def runs_of_one(w):
    u = len(w)
    if all(a == 1 for a in w): return None
    # rotate so that w starts right after a letter != 1
    k = next(i for i in range(u) if w[i] != 1)
    w2 = w[k+1:] + w[:k+1]
    c = 0; i = 0
    while i < u:
        if w2[i] == 1:
            c += 1
            while i < u and w2[i] == 1: i += 1
        else: i += 1
    return c
def main():
    worst = (1e9, None); worstx = (1e9, None); worstr = (1e9, None); n_t = 0; maxc = 0; maxu = 0
    for line in open(sys.argv[1]):
        f = list(map(int, line.split())); d, u, n, x0 = f[:4]; w = f[4:]
        if d <= 0 or x0 <= 0: continue
        # the true minimum of the orbit (bs files give the start, not the minimum); exact integers
        y = x0; orb = []
        for _ in range(u):
            orb.append(y); t = 3*y + d; e = (t & -t).bit_length() - 1; y = t >> e
        assert y == x0, "not a cycle"
        xmin = min(orb)
        if not xmin > d: continue
        c = runs_of_one(w)
        if not c: continue
        Lam = float(mp.mpf(n)*mp.log(2) - mp.mpf(u)*mp.log(3)); LamM = mp.mpf(n)*mp.log(2) - mp.mpf(u)*mp.log(3)
        assert Lam > 0
        L = float(mp.log(d + 2*c*d*mp.exp(2*LamM)/(mp.exp(LamM) - 1), 2))
        bound = L*(AL**c - 1)/((AL - 1)*(2 - AL)) + Lam/((2 - AL)*math.log(2))
        n_t += 1; maxc = max(maxc, c); maxu = max(maxu, u)
        r = math.log2(bound/u)
        if r < worst[0]: worst = (r, (d, u, n, xmin, c, Lam, round(bound, 2)))
        assert bound >= u, (d, u, n, xmin, c)
        xb = 2*c*d*mp.exp(LamM)/(mp.exp(LamM) - 1)
        assert xmin <= xb, (d, u, xmin, xb)
        if float(mp.log(xb/xmin, 2)) < worstx[0]: worstx = (float(mp.log(xb/xmin, 2)), (d, u, xmin, c))
        # orbit, heights, runs
        xs = [xmin]  # rotate the word to start at the minimum
        # find rotation: iterate from xmin
        y = xmin; ws = []
        for _ in range(u):
            t = 3*y + d; e = (t & -t).bit_length() - 1; ws.append(e); y = t >> e; xs.append(y)
        assert y == xmin and sorted(ws) == sorted(w)
        assert ws[0] == 1, "minimum not at an ascent start"
        H = 0.0; i = 0; Lx = float(mp.log(xmin*mp.exp(LamM) + d, 2))
        while i < u:
            if ws[i] == 1:
                r0 = i; v = H
                while i < u and ws[i] == 1: H += AL - 1; i += 1
                rlen = i - r0
                assert rlen <= max(v, 0) + Lx + 1e-9, (d, u, rlen, v, Lx)
                worstr = min(worstr, (max(v, 0) + Lx - rlen, (d, u, xmin, rlen)))
            else:
                H += AL - ws[i]; i += 1
    print(f"{sys.argv[1]}: {n_t} positive cycles with x_min > d, c >= 1; max c = {maxc}, max u = {maxu}")
    print(f"  Theorem L: least log2(bound/u) = {worst[0]:.4f} at (d, u, n, xmin, c, Lambda, bound) = {worst[1]}")
    print(f"  x_min bound: least log2(bound/x_min) = {worstx[0]:.4f} at {worstx[1]}")
    print(f"  run bound r_j <= v_j^+ + L: least slack {worstr[0]:.4f} at {worstr[1]}")
main()
