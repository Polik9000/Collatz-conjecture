"""T0036 red team (exact integers; floats only for the final log margins).

Part 1, every positive cycle of T_d(y) = y/2 (y even), (3y+d)/2 (y odd), d > 0, from
T0020-luca/cyc5001.txt (format: d u n x0 letters...). For each cycle with parity word w
(length k = n, x = u ones) and values X_0..X_{k-1}:
  (a) Terras: the longest factor L* occurring at two distinct cyclic positions has
      2^{L*} <= max |X_p - X_q| over such pairs <= Xmax - Xmin;
  (b) walk: Xmax * 2^x <= Xmin * 2^k;
  (c) Lemma M (d form): 3 Xmin Lambda <= d x, Lambda = k ln 2 - x ln 3 > 0;
  (d) the combination used in thm_long: L* + x - k <= log2 Xmin <= log2(d x / (3 Lambda)).
Nothing is filtered silently: cycles with d <= 0 or x0 <= 0 are counted as skipped.

Part 2, phi(C): every rotated mechanical word C (cl_j = floor((j+1+r)A/m) - floor((j+r)A/m)),
3 <= m <= M2, 0 <= A <= m, 0 <= r < m, and random X, Y (lengths 1..LMAX): the cyclic word
phi(C) of length k has a factor of length >= k - 2*lambda at two distinct positions mod k.
"""
import sys, math, random

def rep_len(w):
    """Longest L <= len(w) such that two distinct cyclic positions carry the same factor."""
    k = len(w); ww = w + w + w
    def ok(L):
        seen = set()
        for p in range(k):
            f = ww[p:p + L]
            if f in seen:
                return True
            seen.add(f)
        return False
    lo, hi = 0, k
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if ok(mid): lo = mid
        else: hi = mid - 1
    return lo

def part1(path):
    nchk = nskip = 0
    worst = {"a": 1e9, "b": 1e9, "c": 1e9, "d": 1e9}
    viol = {"a": 0, "b": 0, "c": 0, "d": 0}
    for line in open(path):
        f = line.split(); d, u, n, x0 = map(int, f[:4]); a = list(map(int, f[4:]))
        if d <= 0 or x0 <= 0:
            nskip += 1; continue
        assert len(a) == u and sum(a) == n
        X = []; y = x0; w = []
        for ai in a:
            assert y % 2 == 1
            X.append(y); w.append('1'); y = (3 * y + d) // 2
            for _ in range(ai - 1):
                assert y % 2 == 0
                X.append(y); w.append('0'); y //= 2
        assert y == x0, "not a cycle"
        k, x = n, u
        assert len(set(X)) == k, "values not distinct"
        w = ''.join(w)
        Ls = rep_len(w)
        Xmin, Xmax = min(X), max(X)
        nchk += 1
        # (a)
        ma = (Xmax - Xmin).bit_length() - 1 - Ls if Xmax > Xmin else 1e9   # floor(log2 R) - L*
        if Ls > 0 and 2 ** Ls > Xmax - Xmin: viol["a"] += 1
        worst["a"] = min(worst["a"], math.log2(Xmax - Xmin) - Ls if Xmax > Xmin else 1e9)
        # (b)
        if Xmax * 2 ** x > Xmin * 2 ** k: viol["b"] += 1
        worst["b"] = min(worst["b"], math.log2(Xmin) + k - math.log2(Xmax) - x)
        # (c)
        Lam = k * math.log(2) - x * math.log(3)
        assert Lam > 0
        mc = math.log2(d * x) - math.log2(3 * Xmin * Lam)
        if mc < 0: viol["c"] += 1
        worst["c"] = min(worst["c"], mc)
        # (d)
        md = math.log2(d * x / (3 * Lam)) - (Ls + x - k)
        if md < 0: viol["d"] += 1
        worst["d"] = min(worst["d"], md)
    print(f"part 1: {nchk} positive cycles checked, {nskip} lines skipped (d <= 0 or x0 <= 0)")
    for key in "abcd":
        print(f"  ({key}) violations {viol[key]}, smallest margin {worst[key]:.4f} bits")

def mech(A, m, r):
    return [((j + 1 + r) * A) // m - ((j + r) * A) // m for j in range(m)]

def part2(M2, LMAX, trials, seed):
    rnd = random.Random(seed)
    ncase = viol = 0; worst = 10 ** 9
    for m in range(3, M2 + 1):
        for A in range(0, m + 1):
            for r in range(m):
                C = mech(A, m, r)
                for _ in range(trials):
                    lx, ly = rnd.randint(1, LMAX), rnd.randint(1, LMAX)
                    X = ''.join(rnd.choice('01') for _ in range(lx))
                    Y = ''.join(rnd.choice('01') for _ in range(ly))
                    w = ''.join(X if c == 1 else Y for c in C)
                    k = len(w); lam = max(lx, ly)
                    Ls = rep_len(w)
                    ncase += 1
                    if Ls < k - 2 * lam: viol += 1
                    worst = min(worst, Ls - (k - 2 * lam))
    print(f"part 2: {ncase} words phi(C) (m <= {M2}, |X|,|Y| <= {LMAX}, seed {seed}): "
          f"violations {viol}, smallest L* - (k - 2 lambda) = {worst}")

if __name__ == "__main__":
    part1(sys.argv[1])
    part2(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]))
