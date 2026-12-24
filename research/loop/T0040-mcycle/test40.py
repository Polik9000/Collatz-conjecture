"""T0040 red team for the bridge `runsOfOne a u <= numLocalMin y p` (exact integers).

Every positive cycle of T_d (d > 0) from T0020-luca/cyc5001.txt (format: d u n x0 letters...).
numLocalMin: positions i < p (p = n) with T^i odd and T^{i+p-1} even (Marshall's definition).
runsOfOne: k < u with a_k = 1 and a_{k-1} >= 2 (cyclic), a = Syracuse exponent word.
Also checks the number of local minima equals #{k : a_{k-1} >= 2} and that circuits (k odd steps
then l even steps, one local minimum) occur for d > 1, so `steiner` must use d = 1.
Nothing is filtered silently: lines with d <= 0 or x0 <= 0 are counted as skipped.
"""
import sys

def main(path):
    n = skip = viol = eqfail = circuits = 0; ex = None; mins = {}
    for line in open(path):
        f = line.split(); d, u, nn, x0 = map(int, f[:4]); a = list(map(int, f[4:]))
        if d <= 0 or x0 <= 0:
            skip += 1; continue
        X = []; y = x0
        for ai in a:
            assert y % 2 == 1; X.append(y); y = (3 * y + d) // 2
            for _ in range(ai - 1):
                assert y % 2 == 0; X.append(y); y //= 2
        assert y == x0 and len(X) == nn
        p = nn; n += 1
        nlm = sum(1 for i in range(p) if X[i] % 2 == 1 and X[(i + p - 1) % p] % 2 == 0)
        runs = sum(1 for k in range(u) if a[k] == 1 and a[(k - 1) % u] >= 2)
        big = sum(1 for k in range(u) if a[(k - 1) % u] >= 2)
        if runs > nlm: viol += 1
        if big != nlm: eqfail += 1
        if nlm == 1:
            circuits += 1
            if d > 1 and (ex is None or (d, x0) < ex[:2]): ex = (d, x0, a)
        mins[nlm] = mins.get(nlm, 0) + 1
    print(f"{n} positive cycles checked, {skip} lines skipped (d <= 0 or x0 <= 0)")
    print(f"violations of runsOfOne <= numLocalMin: {viol}; numLocalMin != #(a_(k-1) >= 2): {eqfail}")
    print(f"cycles with exactly one local minimum (circuits, incl. the trivial d = 1 cycle): {circuits}; smallest with d > 1: d = {ex[0]}, x0 = {ex[1]}, word {ex[2]}")
    print("distribution of numLocalMin (first values):", sorted(mins.items())[:12])

if __name__ == "__main__":
    main(sys.argv[1])
