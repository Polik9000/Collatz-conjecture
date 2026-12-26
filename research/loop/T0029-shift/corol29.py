"""T0029: check of the counting step behind Corollary P (paper):
a cyclic word w_1^{e_1} ... w_r^{e_r} (e_i >= 1, |w_i| <= H) has, for the shift function
hs = |w_i| on the i-th block, at most sum |w_i| breaks
    (break at k: a_k != a_{k + hs(k)} or hs(k+1) != hs(k), indices cyclic).
Proof idea: inside the first e_i - 1 copies a_k = a_{k+|w_i|}; only the last copy of w_i can break,
and the shift change happens at its last position.  This script counts breaks exactly for random
words (no filtering) and reports the maximum of breaks - sum|w_i| (must be <= 0).
Usage: python3 -I corol29.py [TRIALS] [SEED]"""
import sys, random
trials = int(sys.argv[1]) if len(sys.argv) > 1 else 200000
rng = random.Random(int(sys.argv[2]) if len(sys.argv) > 2 else 29)
worst = -10**9; nviol = 0; tight = 0
for t in range(trials):
    r = rng.randint(1, 4); H = rng.choice((1, 2, 3, 5, 10))
    ws = [[rng.choice((1, 1, 2, 3, 4)) for _ in range(rng.randint(1, H))] for _ in range(r)]
    es = [rng.randint(1, 6) for _ in range(r)]
    a = []; hs = []
    for w, e in zip(ws, es):
        a += w * e; hs += [len(w)] * (len(w) * e)
    u = len(a)
    b = sum(1 for k in range(u) if a[k] != a[(k + hs[k]) % u] or hs[(k + 1) % u] != hs[k])
    bound = sum(len(w) for w in ws)
    worst = max(worst, b - bound); tight += (b == bound)
    if b > bound: nviol += 1
print("trials %d, violations of breaks <= sum|w_i|: %d, max(breaks - sum|w_i|) = %d, cases with equality: %d"
      % (trials, nviol, worst, tight))
