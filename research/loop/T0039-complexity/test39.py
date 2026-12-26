"""T0039 red team (exact integers; floats only for log2 of the d-form threshold).

Every positive cycle of T_d (d > 0) from T0020-luca/cyc5001.txt (format: d u n x0 letters...).
For the cyclic parity word w (length k, x ones), p(L) = number of distinct cyclic factors of
length L read at the k positions (the Lean `cplx`).
  (A) d-form of `cplx_eq_of_long`: p(L) = k for L_d = floor(k - x + log2(d x / (3 Lambda))) + 1.
  (B) 3x+d test: count cycles whose word is balanced/Sturmian-like, p(L) <= L + 1 for all L <= k,
      and cycles with p(L) <= 2L + 1; for d = 1 the Lean theorems exclude all such words.
Nothing is filtered silently: lines with d <= 0 or x0 <= 0 are counted as skipped.
"""
import sys, math

def cplx(w, L):
    k = len(w); ww = w * (L // k + 2)
    return len({ww[p:p + L] for p in range(k)})

def main(path):
    n = skip = viol = 0; worst = 10 ** 9; sturm = lin2 = 0; ex = []
    for line in open(path):
        f = line.split(); d, u, nn, x0 = map(int, f[:4]); a = list(map(int, f[4:]))
        if d <= 0 or x0 <= 0:
            skip += 1; continue
        w = []; y = x0
        for ai in a:
            assert y % 2 == 1; w.append('1'); y = (3 * y + d) // 2
            for _ in range(ai - 1):
                assert y % 2 == 0; w.append('0'); y //= 2
        assert y == x0
        w = ''.join(w); k, x = nn, u; n += 1
        Lam = k * math.log(2) - x * math.log(3); assert Lam > 0
        Ld = math.floor(k - x + math.log2(d * x / (3 * Lam))) + 1
        Ld = max(Ld, 1)
        if cplx(w, Ld) != k:
            viol += 1
        # smallest L with p(L) = k, margin to L_d
        lo = 1
        while cplx(w, lo) < k: lo += 1
        worst = min(worst, Ld - lo)
        ps = [cplx(w, L) for L in range(1, k + 1)]
        if all(ps[L - 1] <= L + 1 for L in range(1, k + 1)):
            sturm += 1
            if len(ex) < 3 and k >= 5: ex.append((d, x0, w))
        if all(ps[L - 1] <= 2 * L + 1 for L in range(1, k + 1)):
            lin2 += 1
    print(f"{n} positive cycles checked, {skip} lines skipped (d <= 0 or x0 <= 0)")
    print(f"(A) violations of p(L_d) = k: {viol}; smallest margin L_d - min{{L: p(L)=k}} = {worst}")
    print(f"(B) cycles of 3x+d with p(L) <= L+1 for all L: {sturm}; with p(L) <= 2L+1: {lin2}")
    for d, x0, w in ex:
        print(f"    e.g. d = {d}, x0 = {x0}, parity word {w}")

if __name__ == "__main__":
    main(sys.argv[1])
