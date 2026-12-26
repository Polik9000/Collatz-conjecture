"""T0024 checks.
(1) Lemma D1 (all trajectories of the Syracuse map, d = 1): with y = log2(x + 1) and c(k) = number of runs of the letter 1
    starting at positions < k,  y_k <= alpha^{c(k)} y_0; per run: y_peak <= alpha*y_start - (alpha - 1).
    Checked exactly in integers: (x_peak + 1) = (3/2)^r (x_s + 1), 2^(r+1) | x_s + 1; we report the max of
    log2(y_k)/ (c(k) log2 alpha + log2 y_0) and the tightest single-run ratio.
(2) 5x+1 (Syracuse form x -> (5x+1)/2^a): orbit of 7 (believed divergent): density of ones, mean letter, c(k)/k.
Usage: python3 -I d24.py N K5"""
import sys, math
AL = math.log2(3)
N = int(sys.argv[1]); K5 = int(sys.argv[2])
worst = 0.0; worst_run = 0.0; wrec = None
for x0 in range(3, N, 2):
    x = x0; y0 = math.log2(x0 + 1); c = 0; prev = 2; k = 0
    while x != 1 and k < 10000:
        t = 3 * x + 1; a = (t & -t).bit_length() - 1
        if a == 1 and prev >= 2:              # a run starts at x
            c += 1; xs = x
        nx = t >> a
        if a >= 2 and prev == 1:              # a run just ended at x (the peak)
            rr = math.log2(x + 1) / (AL * math.log2(xs + 1) - (AL - 1))
            if rr > worst_run: worst_run = rr
        prev = a; x = nx; k += 1
        if c > 0:
            r = math.log2(math.log2(x + 1)) / (c * math.log2(AL) + math.log2(y0))
            if r > worst: worst = r; wrec = (x0, k, c)
print("(1) N = %d: max log2(y_k)/log2(alpha^c(k) y_0) = %.4f at %s (must be <= 1)" % (N, worst, wrec))
print("    tightest run: max y_peak/(alpha y_start - (alpha-1)) = %.4f (must be <= 1)" % worst_run)
# (2) 5x+1
x = 7; ones = 0; A = 0; c = 0; prev = 2
for k in range(1, K5 + 1):
    t = 5 * x + 1; a = (t & -t).bit_length() - 1
    if a == 1:
        ones += 1
        if prev >= 2: c += 1
    A += a; prev = a; x = t >> a
    if k in (100, 1000, K5):
        print("(2) 5x+1, x0 = 7, k = %6d: log2 x_k = %9.1f, density of ones = %.3f, mean letter = %.3f (log2 5 = %.3f), c(k)/k = %.3f"
              % (k, math.log2(x), ones / k, A / k, math.log2(5), c / k))
