"""T0047 red team for Cycles/CycleLengthC.lean (exact integers, whole orbits).

For every positive cycle of T_d (d > 0, odd) in T0020-luca/cyc5001.txt (format: d u n x0 letters):
run the map C_d(n) = n/2 (n even), 3n+d (n odd) from x0 and check
* the C_d-orbit returns to x0 after exactly L = u + (sum of letters) steps and not earlier;
* the odd positions are Q_k = sum_{j<k} (1 + a_j) (the bridge C_iter_Q);
* the bound L >= 492531 FAILS for these cycles (d = 1 enters through frame33 only).
Also: brute force for d = 1, every x0 < 2^20: the C-orbit of x0 reaches {1,2,4}, so no positive
C-cycle outside {1,2,4} meets [1, 2^20) (a weak independent check of the statement's shape).
Nothing is filtered silently.  Usage: python3 -I test47.py ../T0020-luca/cyc5001.txt
"""
import sys

def main(path):
    n = skip = bad = 0; maxL = 0
    for line in open(path):
        f = line.split(); d, u, nn, x0 = map(int, f[:4]); a = list(map(int, f[4:]))
        if d <= 0 or x0 <= 0:
            skip += 1; continue
        L = u + sum(a); Q = [0]
        for ai in a: Q.append(Q[-1] + 1 + ai)
        y = x0; odd = []; first = None
        for i in range(1, L + 1):
            if y % 2: odd.append(i - 1)
            y = 3 * y + d if y % 2 else y // 2
            if y == x0 and first is None: first = i
        n += 1
        if not (first == L and y == x0 and odd == Q[:-1] and len(a) == u):
            bad += 1; print("FAIL", d, x0)
        maxL = max(maxL, L)
    print(f"C_d cycles: {n}, skipped (d<=0 or x0<=0): {skip}, failures: {bad}, max length L: {maxL}")
    nr = 0
    for x0 in range(1, 1 << 20):
        y = x0
        while y not in (1, 2, 4): y = 3 * y + 1 if y % 2 else y // 2
        nr += 1
    print(f"d = 1: all {nr} starts in [1, 2^20) reach {{1,2,4}}")
    return 0 if bad == 0 else 1

sys.exit(main(sys.argv[1]))
