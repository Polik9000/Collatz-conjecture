"""T0024 second script (exact integer arithmetic everywhere except printed logs).
(A) Lemma D2 sanity on real orbits: for odd x0 in [3, N) and every k with x_k >= x0 (values distinct before 1):
      R_k >= (2 - alpha) k - (1 + ln k)/(3 ln 2)            (density of ones from growth)
      c(k) alpha^{c(k)} z0 >= R_k,  z0 = log2((x0 + 1)/2)  (runs <= z, z <= alpha^c z0)
(B) Real model ("virtual divergent orbit"): x_j = N_j / 2^{A_j} exactly, word with geometric runs
      r = floor(z_s) - margin (so 2^{r+1} <= x_s + 1 holds exactly), then letters 2 until z <= z_s + delta*(z_peak - z_s).
      Reports c(k) against log_alpha k: c(k) = O(log k) while x_k -> infinity.
(C) Every finite prefix of the model word is the prefix of a real integer orbit: smallest odd x0 with
      3^k x0 + S_k = 2^{A_k} (mod 2^{A_k + 1}), then the Syracuse orbit of x0 is run and compared letter by letter.
(D) 5x+1, x0 = 7: runs of letter 1 obey 2^{r+1} | 3x_s + 1 (checked); mixed runs of up-letters {1,2} vs log2(3x_s+1).
Usage: python3 -I d24b.py N K_model K5"""
import sys, math
AL = math.log2(3); LA = math.log(AL)
N = int(sys.argv[1]); KM = int(sys.argv[2]); K5 = int(sys.argv[3])
def v2(t): return (t & -t).bit_length() - 1
def lg2(m):  # log2 of a positive big integer
    b = m.bit_length()
    return b - 60 + math.log2(m >> (b - 60)) if b > 60 else math.log2(m)
# (A)
viol = 0; minslackR = 1e9; minslackC = 1e9; npref = 0
for x0 in range(3, N, 2):
    z0 = math.log2((x0 + 1) / 2); x = x0; R = 0; c = 0; prev = 2; k = 0
    while x != 1:
        t = 3 * x + 1; a = v2(t)
        if a == 1:
            R += 1
            if prev >= 2: c += 1
        prev = a; x = t >> a; k += 1
        if x >= x0:
            npref += 1
            bR = (2 - AL) * k - (1 + math.log(k)) / (3 * math.log(2))
            minslackR = min(minslackR, R - bR)
            minslackC = min(minslackC, c * AL ** c * z0 - R)
            if R < bR or c * AL ** c * z0 < R: viol += 1
print("(A) x0 < %d: %d prefixes with x_k >= x0, violations %d, min(R - bound) = %.3f, min(c a^c z0 - R) = %.3f"
      % (N, npref, viol, minslackR, minslackC))
# (B)
def model(K, margin, delta):
    w = []; Nn = 1 << 40; A = 0      # x_0 = 2^40 + ... : start real x_0 = N/2^A with N = 2^40 + 1? use odd-free real value
    Nn = (1 << 40) - 1                 # x_0 = 2^40 - 1
    chk = []; c = 0; j = 0
    def z(Nn, A): return lg2(Nn + (1 << A)) - A - 1
    while j < K:
        zs = z(Nn, A); r = max(1, int(math.floor(zs)) - margin)
        assert (1 << (r + 1 + A)) <= Nn + (1 << A), "L2 size bound"
        c += 1
        for _ in range(r):
            Nn = 3 * Nn + (1 << A); A += 1; w.append(1); j += 1
        zp = z(Nn, A); target = zs + delta * (zp - zs)
        while True:
            Nn = 3 * Nn + (1 << A); A += 2; w.append(2); j += 1
            if z(Nn, A) <= target: break
        chk.append((j, c, z(Nn, A)))
    return w, chk
print("(B) model word, x0 = 2^40 - 1 (z0 = 39):")
print("    margin delta        k      c(k)  log_alpha k   z_k     D2 lower bound for c(k)")
models = {}
for margin, delta in [(0, 0.9), (0, 0.5), (2, 0.9)]:
    w, chk = model(KM, margin, delta); models[(margin, delta)] = w
    for (j, c, zz) in chk:
        if j >= KM or (j > 100 and int(math.log10(j)) != int(math.log10(max(1, prevj)))):
            # D2 bound: smallest c with c alpha^c z0 >= (2 - alpha) j - (1 + ln j)/(3 ln 2)
            need = (2 - AL) * j - (1 + math.log(j)) / (3 * math.log(2)); cb = 0
            while cb * AL ** cb * 39 < need: cb += 1
            print("    %4d %5.2f %10d %8d %10.2f %10.1f %8d" % (margin, delta, j, c, math.log(j) / LA, zz, cb))
        prevj = j
# (C)
print("(C) integer orbits realizing prefixes of the (0, 0.9) model word:")
w = models[(0, 0.9)]
for k in [50, 200, 1000, 3000]:
    pre = w[:k]; A = 0; S = 0
    for a in pre: S = 3 * S + (1 << A); A += a
    M = 1 << (A + 1)
    x0 = ((1 << A) - S) * pow(3 ** k, -1, M) % M
    x = x0; ok = x0 % 2 == 1
    for a in pre:
        t = 3 * x + 1; b = v2(t)
        if b != a: ok = False; break
        x = t >> b
    print("    k = %5d: A_k = %6d, x0 has %6d bits, Syracuse orbit of x0 starts with the prefix: %s" % (k, A, x0.bit_length(), ok))
# (D)
x = 7; prev = 9; c1 = 0; cu = 0; worst1 = 0.0; worstu = 0.0; run1 = 0; runu = 0; s1 = None; su = None; bad = 0
for k in range(K5):
    t = 5 * x + 1; a = v2(t)
    if a == 1:
        if prev != 1: c1 += 1; s1 = x; run1 = 0
        run1 += 1
        if (3 * s1 + 1) % (1 << (run1 + 1)) != 0: bad += 1
        worst1 = max(worst1, (run1 + 1) / math.log2(3 * s1 + 1))
    if a <= 2:
        if prev > 2: cu += 1; su = x; runu = 0
        runu += a
        worstu = max(worstu, (runu + 1) / math.log2(3 * su + 1))
    prev = a; x = t >> a
print("(D) 5x+1, x0 = 7, %d steps: log2 x = %.0f; runs of 1: c = %d (c/k = %.3f), 2^(r+1) | 3x_s+1 failures %d, max (r+1)/log2(3x_s+1) = %.3f;"
      % (K5, lg2(x), c1, c1 / K5, bad, worst1))
print("    up-runs (letters 1,2): c' = %d (c'/k = %.3f), max (sum+1)/log2(3x_s+1) = %.3f" % (cu, cu / K5, worstu))
