"""T0025: Theorem N (no-go for the method of Theorem L, every c >= 1).
Part 1 checks, at 50 digits (mpmath), every numerical inequality used in the paper proof (NOTES.md) for c >= c0.
Part 2 builds the construction exactly (integers) for c = 1..C and checks every property directly:
  2^n > 3^u; x_0 = S/(2^n - 3^u) is the minimum of the rational cycle; a_0 = 1, a_{u-1} >= 2;
  strong L2: 2^{r+1} <= x_s + 1 at every run start; L1: S <= 2c 2^n; and reports u/B.
For c >= c0 the descent is chosen by the landing procedure of the proof; for c < c0 by exhaustive search.
Usage: python3 -I t25.py C"""
import sys, math
from mpmath import mp, mpf, log, floor, ceil, power
mp.dps = 50
C = int(sys.argv[1])
al = log(3) / log(2); L2 = log(2)
eta5 = 8 - 5 * al; eta41 = 65 - 41 * al
ELL = 6; WLO = mpf(2) ** ELL; K = 10
DLO = mpf("0.02"); DHI = DLO + eta41
# zeta sequence (independent of c)
zeta = [None, mpf(ELL - 1)]; r = [None]
for j in range(1, 80):
    rj = int(floor(zeta[j])); r.append(rj); zeta.append(zeta[j] + rj * (al - 1) - (2 - al))
G = sum(power(2, -zeta[j] - (2 - al)) / 3 for j in range(2, 80)) * mpf("1.000001")  # tail is < 1e-100
def phi(w):  # lower bound: last K letters 2, ln(1 + 2/(3 w_{u-k})), w_{u-k} = 2 + (4/3)^k (w - 2)
    return sum(log(1 + mpf(2) / (3 * (2 + (mpf(4) / 3) ** k * (w - 2)))) for k in range(1, K + 1))
def psi(w):  # upper bound of delta ln 2 given w* = w (all letters >= 2)
    s2 = sum((mpf(2) / 3) / (2 + (mpf(4) / 3) ** k * (w - 2)) for k in range(1, 801))
    s2 += (mpf(2) / 3) / ((mpf(4) / 3) ** 800 * (w - 2)) * 4          # geometric tail
    Wt = 2 + (mpf(4) / 3) ** K * (w - 2)
    s3 = sum(mpf(2) / (mpf(6) / 5 + (mpf(8) / 3) ** i * (Wt - mpf(6) / 5)) for i in range(1, 400))
    s3 += mpf(2) / ((mpf(8) / 3) ** 399 * (Wt - mpf(6) / 5))
    return s2 + s3 + G
print("Part 1 (50 digits)")
print("  alpha = %s, eta5 = %s, eta41 = %s" % (mp.nstr(al, 12), mp.nstr(eta5, 8), mp.nstr(eta41, 8)))
print("  zeta_1..6 =", [mp.nstr(zeta[j], 6) for j in range(1, 7)], " r_1..6 =", r[1:7])
print("  G_max = %s" % mp.nstr(G, 8))
p = phi(WLO); print("  (P3) phi(w_lo = %d) = %s >= delta_hi ln2 = %s : %s" % (WLO, mp.nstr(p, 10), mp.nstr(DHI * L2, 10), p >= DHI * L2))
lo, hi = WLO, mpf(10000)
for _ in range(200):
    mid = (lo + hi) / 2
    if psi(mid) < DLO * L2: hi = mid
    else: lo = mid
WHI = int(ceil(hi)) + 1
q = psi(mpf(WHI)); print("  (P4) w_hi = %d: psi(w_hi) = %s < delta_lo ln2 = %s : %s" % (WHI, mp.nstr(q, 10), mp.nstr(DLO * L2, 10), q < DLO * L2))
m2 = power(2, zeta[2] + 1); print("  (P5) 2^(zeta_2+1) = %s >= w_hi : %s" % (mp.nstr(m2, 8), m2 >= WHI))
def Hf(c): return (al - 1) * sum(r[1:c + 1]) - (2 - al) * (c - 1)
c0 = 1
while not ((Hf(c0) / (2 - al) - 276) * (3 - al) - Hf(c0) - DHI >= K and floor(Hf(c0) / (2 - al)) - 275 >= 1): c0 += 1
print("  (P1') window condition (D_max - 275)(3-alpha) - H_f - delta_hi >= K holds from c0 = %d (H_f(c0) = %s)" % (c0, mp.nstr(Hf(c0), 8)))
# kappa(c) lower bound for c >= c0 (NOTES P7)
Lhi = log(WHI * mp.e ** (DHI * L2)) / L2
z1 = zeta[1] - 1 / (al - 1)
def kap(c):
    A = al ** c - 1
    num = A * z1 / ((al - 1) * (2 - al)) - 276      # drops the positive term c(1/(alpha-1) - 1)/(2 - alpha)
    den = Lhi * A / ((al - 1) * (2 - al)) + DHI / (2 - al)
    return num / den
ks = [kap(c) for c in range(c0, 150)]
print("  (P7) L <= %s; kappa(c) lower bound: c0 -> %s, c = 20 -> %s, limit -> %s; increasing on [c0, 150): %s"
      % (mp.nstr(Lhi, 8), mp.nstr(ks[0], 6), mp.nstr(kap(20), 6), mp.nstr(z1 / Lhi, 6), all(ks[i] < ks[i + 1] for i in range(len(ks) - 1))))
# Part 2: exact construction
def lg(m):
    b = m.bit_length()
    return b - 60 + math.log2(m >> (b - 60)) if b > 60 else math.log2(m)
def check(word, c):
    u = len(word); n = sum(word); Dn = (1 << n) - 3 ** u
    if Dn <= 0: return None
    S = 0; A = 0
    for a in word: S = 3 * S + (1 << A); A += a
    Nn = S; j = 0; ok = True; prev = 2
    for a in word:
        if Nn < S: return None                      # minimality
        if a == 1 and prev >= 2:                    # run start: strong L2
            rr = 0; jj = j
            while jj < u and word[jj] == 1: rr += 1; jj += 1
            if (1 << (rr + 1)) * Dn > Nn + Dn: return None
        t = 3 * Nn + Dn; assert t % (1 << a) == 0 and (t >> a) % 2 == 1
        Nn = t >> a; prev = a; j += 1
    assert Nn == S and word[0] == 1 and word[-1] >= 2
    L1 = S <= 2 * c * (1 << n)
    Lam = n * math.log(2) - u * math.log(3)
    x0 = 2 ** (lg(S) - lg(Dn))
    L = math.log2(x0 * math.exp(Lam) + 1)
    B = L * (float(al) ** c - 1) / ((float(al) - 1) * (2 - float(al))) + Lam / ((2 - float(al)) * math.log(2))
    return dict(u=u, n=n, x0=x0, Lam=Lam, delta=Lam / math.log(2), L=L, ratio=u / B, L1=L1,
                wok=(WLO * Dn <= S + Dn) and (S + Dn <= WHI * Dn))
print("Part 2 (exact)")
print("   c  mode       u        x0       delta      L     u/B   L1  w in [w_lo,w_hi]")
for c in range(1, C + 1):
    front = []
    for j in range(1, c + 1):
        front += [1] * r[j]
        if j < c: front.append(2)
    uf = len(front); nf = sum(front)
    if c >= c0:
        H = uf * al - nf; Dmax = int(floor(H / (2 - al))); D = Dmax - 275
        dl = lambda D: (D * (2 - al) - H) % 1
        m5 = 0
        while not ((dl(D) - (DLO - eta5)) % 1 < eta5): D += 5; m5 += 1
        m41 = 0
        while not (DLO <= dl(D) < DHI): D += 41; m41 += 1
        assert m5 <= 14 and m41 <= 5 and D <= Dmax
        t = int(H - D * (2 - al) + dl(D) + mpf("0.5")); assert abs(H - D * (2 - al) + dl(D) - t) < mpf(10) ** -30
        assert 0 <= t and D - t >= K
        res = check(front + [3] * t + [2] * (D - t), c); mode = "proof"
        assert res is not None and DLO <= res["delta"] < DHI and res["wok"]
    else:
        best = None
        for r1 in range(r[1], 0, -1):                # c = 1 needs a shorter first run (exhaustive, all checked exactly)
          fr = [1] * r1 + front[r[1]:]; uf = len(fr); nf = sum(fr); H = uf * al - nf
          for D in range(1, int(floor(H / (2 - al))) + 3):
            for t in range(0, D + 1):
                if not (0 < (nf + 2 * D + t) - (uf + D) * al < 1): continue
                res = check(fr + [3] * t + [2] * (D - t), c)
                if res and (best is None or res["ratio"] > best["ratio"]): best = res; best["r1"] = r1
          if best: break
        res = best; mode = "search"
    if res is None: print("  %2d  %s  none" % (c, mode)); continue
    print("  %2d  %-6s %8d %9.1f %10.6f %6.2f %7.3f  %s  %s" % (c, mode, res["u"], res["x0"], res["delta"], res["L"], res["ratio"], res["L1"], res["wok"]))
    sys.stdout.flush()
