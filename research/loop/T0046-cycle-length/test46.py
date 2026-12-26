"""T0046 red team for Cycles/CycleLength.lean (exact integers).

Every positive cycle of T_d (d > 0) from T0020-luca/cyc5001.txt (format: d u n x0 letters...):
* the T_d-length p equals the letter sum of the Syracuse word (P y u = p);
* 3^u < 2^p (the product identity; holds for every d > 0);
* the cycle contains exactly u distinct odd numbers when u is the minimal Syracuse period;
* the bounds 301994 <= p and 190537 <= #odd FAIL for these cycles (as they must: the d = 1 input
  is hX33 via frame33), and we report the largest p seen.
Also: 2^301993 < 3^190537 < 2^301994 (the convergent 301994/190537 of log2 3).
Nothing is filtered silently.  Usage: python3 -I test46.py ../T0020-luca/cyc5001.txt
"""
import sys

def main(path):
    n = skip = bad = 0; maxp = 0
    for line in open(path):
        f = line.split(); d, u, nn, x0 = map(int, f[:4]); a = list(map(int, f[4:]))
        if d <= 0 or x0 <= 0:
            skip += 1; continue
        X = []; y = x0
        for ai in a:
            X.append(y); y = (3 * y + d) // 2
            for _ in range(ai - 1):
                X.append(y); y //= 2
        p = len(X); n += 1
        odd = {v for v in X if v % 2 == 1}
        if not (p == sum(a) == nn and 3 ** u < 2 ** p and len(odd) == u and y == x0):
            bad += 1; print("FAIL", d, x0)
        maxp = max(maxp, p)
    print(f"cycles: {n}, skipped (d<=0 or x0<=0): {skip}, failures: {bad}, max length p: {maxp}")
    ok = 2 ** 301993 < 3 ** 190537 < 2 ** 301994
    print("2^301993 < 3^190537 < 2^301994:", ok)
    return 0 if bad == 0 and ok else 1

sys.exit(main(sys.argv[1]))
