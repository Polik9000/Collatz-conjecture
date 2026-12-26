"""T0023: how do u, max height and run lengths grow with c (number of runs of 1) on positive cycles of
U_d(x) = (3x+d)/2^a with x_min > d?  Input: cycles18 format 'd u n x0 a_0..a_{u-1}'.
Output per c: number of cycles, max u/L, max Hmax/L, max r/L, where L = log2(x_min e^Lambda + d) and
heights H are measured from the minimum (H_j = j log2 3 - A_j)."""
import sys, math
AL = math.log2(3)
def analyse(d, w, x0):
    u = len(w); y = x0; orb = []
    for _ in range(u):
        orb.append(y); t = 3*y + d; e = (t & -t).bit_length() - 1; y = t >> e
    assert y == x0
    i0 = min(range(u), key=lambda i: orb[i]); xmin = orb[i0]
    if not xmin > d: return None
    w = w[i0:] + w[:i0]
    assert w[0] == 1 and w[-1] >= 2  # L0
    n = sum(w); Lam = n*math.log(2) - u*math.log(3)
    L = math.log2(xmin*math.exp(Lam) + d)
    H = 0.0; Hmax = 0.0; runs = []; i = 0; heights = []
    # runs (word starts at the minimum, which starts a run of 1s)
    j = 0
    while j < u:
        if w[j] == 1:
            s = j; v = H
            while j < u and w[j] == 1: H += AL - 1; j += 1
            runs.append((v, j - s))
        else:
            H += AL - w[j]; j += 1
        Hmax = max(Hmax, H)
    return xmin, u, len(runs), L, Hmax, max(r for _, r in runs), runs
best = {}
rows = []
for line in open(sys.argv[1]):
    f = list(map(int, line.split())); d, u, n, x0 = f[:4]; w = f[4:]
    if d <= 0 or x0 <= 0: continue
    res = analyse(d, w, x0)
    if res is None: continue
    xmin, u, c, L, Hmax, rmax, runs = res
    rows.append((c, u, L, Hmax, rmax, d, xmin))
    b = best.setdefault(c, [0, 0, 0, 0, None])
    b[0] += 1
    if u / L > b[1]: b[1] = u / L; b[4] = (d, u, xmin)
    b[2] = max(b[2], Hmax / L); b[3] = max(b[3], rmax / L)
print("c  #cycles  max u/L   max Hmax/L  max rmax/L   alpha^c/((a-1)(2-a))   witness(d,u,xmin) for max u/L")
for c in sorted(best):
    b = best[c]
    print("%3d %6d %9.2f %10.2f %10.2f %14.1f   %s" % (c, b[0], b[1], b[2], b[3], AL**c/((AL-1)*(2-AL)), b[4]))
# second table: by length u (does the height relative to L grow with u?)
print()
print("u-range     #cycles  max Hmax/L  mean Hmax/L  max Hmax/sqrt(u)")
bins = [(1, 10), (10, 30), (30, 60), (60, 120), (120, 250), (250, 10**9)]
for lo, hi in bins:
    sel = [r for r in rows if lo <= r[1] < hi]
    if not sel: continue
    print("[%4d,%4d) %6d %10.2f %11.2f %12.2f" % (lo, min(hi, 9999), len(sel), max(r[3] / r[2] for r in sel),
          sum(r[3] / r[2] for r in sel) / len(sel), max(r[3] / math.sqrt(r[1]) for r in sel)))
