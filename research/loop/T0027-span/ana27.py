"""T0027: span of positive cycles of U_d with x_min > d.  For each cycle: c = cyclic runs of the letter 1, u, n,
Lambda, L = log2(x_min e^Lambda + d), span = log2(x_max / x_min), rho = log x_max / log x_min.
Prints per c: #cycles, max span/L, max rho, max span/sqrt(u), and the cycle attaining max span/L.
Input: span27 / cycles18 format 'd u n xmin a_0 .. a_{u-1}' (word from the least element).
Usage: python3 -I ana27.py FILE [FILE ...]"""
import sys, math
rows = []; seen = set(); skipped = 0
for fn in sys.argv[1:]:
    for line in open(fn):
        f = line.split(); d, u, n, x0 = map(int, f[:4]); w = list(map(int, f[4:]))
        if d <= 0 or x0 <= 0 or (d, x0) in seen: continue
        seen.add((d, x0))
        if not x0 > d: skipped += 1; continue
        x = [x0]
        for a in w[:-1]:
            t = 3 * x[-1] + d; assert t % (1 << a) == 0; x.append(t >> a)
        assert (3 * x[-1] + d) >> w[-1] == x0 and min(x) == x0
        c = sum(1 for i in range(u) if w[i] == 1 and w[i - 1] >= 2)
        Lam = n * math.log(2) - u * math.log(3); assert Lam > 0
        L = math.log2(x0 * math.exp(Lam) + d); span = math.log2(max(x) / x0)
        rows.append((c, u, d, x0, max(x), L, span, math.log(max(x)) / math.log(x0)))
print("cycles with x_min > d: %d (cycles with x_min <= d skipped: %d), max u = %d, max x_min = %d"
      % (len(rows), skipped, max(r[1] for r in rows), max(r[3] for r in rows)))
print("  c  #cyc  max span/L  max log xmax/log xmin  max span/sqrt(u)   argmax span/L: d, u, xmin")
for c in sorted(set(r[0] for r in rows)):
    sel = [r for r in rows if r[0] == c]
    b = max(sel, key=lambda r: r[6] / r[5])
    print("%3d %5d %10.3f %14.3f %18.3f        %d, %d, %d" % (c, len(sel), b[6] / b[5], max(r[7] for r in sel),
          max(r[6] / math.sqrt(r[1]) for r in sel), b[2], b[1], b[3]))
