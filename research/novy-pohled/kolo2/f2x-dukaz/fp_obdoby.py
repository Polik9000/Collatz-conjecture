"""
Obdoby 3n+1 a 3n-1 nad F_p[x] pro p = 2, 3, 5 (presne, cela cisla mod p).

"2" -> x,  "sude" = x | f (f(0) = 0),  sudy krok f -> f/x.
Lichy krok (f(0) = r != 0) ma tvar  T(f) = ((x + c) f + a)/x  s  c r + a = 0.
V koeficientech:  T(f)_j = f_j + c f_{j+1}  (j < n),  T(f)_n = f_n.
Vedouci koeficient (obdoba znamenka) se lichym ani sudym krokem nemeni.

Rodina A_d (pridavna konstanta pevna, a = d = +1 nebo -1):  c = -d/r  (nasobitel zavisi na zbytku).
Rodina B_c (nasobitel pevny "x + c", c != 0):  a = -c r.  (B_1 je "trojka = x+1".)
Pro p = 2 je A_{+1} = A_{-1} = B_1 = zobrazeni z F2[x].

Cykly: stupen nikdy neroste a sudy krok ho snizi, takze kazdy cyklus stupne n >= 1
se sklada jen z lichych kroku a lezi v mnozine {deg = n, lc = l}. Hledame je uplne.
"""
import sys
from itertools import product
from collections import Counter

def inv(a, p):
    return pow(a, p - 2, p)

def odd_step(f, c, p):
    n = len(f) - 1
    return tuple((f[j] + c * f[j + 1]) % p for j in range(n)) + (f[n],)

def cycles_layer(p, n, l, cfun):
    """Vsechny cykly mezi polynomy stupne n, vedouci koef. l, s f(0) != 0.
    cfun(r) vrati c pro zbytek r. Vraci seznam cyklu (seznamy n-tic koeficientu)."""
    nodes = [tuple(t) + (l,) for t in product(range(p), repeat=n) if t[0] != 0] if n >= 1 else []
    nxt = {}
    for f in nodes:
        g = odd_step(f, cfun(f[0]), p)
        nxt[f] = g if g[0] != 0 else None
    state = {}
    cyc = []
    for f in nodes:
        if f in state:
            continue
        path = []
        pos = {}
        g = f
        while g is not None and g not in state:
            pos[g] = len(path)
            path.append(g)
            state[g] = 1          # rozpracovano
            g = nxt[g]
        if g is not None and state.get(g) == 1 and g in pos:
            cyc.append(path[pos[g]:])
        for h in path:
            state[h] = 2
    return cyc

def fmt(f):
    terms = []
    for i in range(len(f) - 1, -1, -1):
        a = f[i]
        if a == 0:
            continue
        mon = "" if i == 0 else ("x" if i == 1 else f"x^{i}")
        coef = str(a) if (a != 1 or i == 0) else ""
        terms.append(coef + mon)
    return " + ".join(terms) if terms else "0"

def summarize(cyc):
    lens = Counter(len(c) for c in cyc)
    return dict(sorted(lens.items()))

def main():
    maxdeg = {2: 16, 3: 9, 5: 6}
    for p in (2, 3, 5):
        N = maxdeg[p]
        print("=" * 78)
        print(f"p = {p},  stupne 1..{N}")
        # rodina A_d na monickych polynomech (l = 1), d = +1 a d = -1
        print(f" Rodina A_d (pridavna konstanta d, nasobitel x - d/f(0)), monicke polynomy:")
        print("  n | v2(n+1) >= v2(p-1)? | cykly A_+1 (delka:pocet) | cykly A_-1 (delka:pocet)")
        for n in range(1, N + 1):
            res = {}
            for d in (+1, -1):
                cyc = cycles_layer(p, n, 1, lambda r, d=d: (-d * inv(r, p)) % p)
                res[d] = cyc
            v2 = lambda m: (m & -m).bit_length() - 1
            flag = "-" if p == 2 else ("ANO" if v2(n + 1) >= v2(p - 1) else "ne")
            print(f"  {n:2d} | {flag:19s} | {str(summarize(res[1])):24s} | {summarize(res[-1])}")
            for d in (+1, -1):
                for c in res[d][:2]:
                    if len(c) <= 12:
                        print(f"       priklad A_{d:+d}: " + " -> ".join(fmt(f) for f in c))
        # rodina B_c (pevny nasobitel x + c), vsechny vedouci koeficienty
        print(f" Rodina B_c (nasobitel x + c pevny, pridavna konstanta -c f(0)):")
        for cc in range(1, p):
            line = []
            for n in range(1, N + 1):
                tot = Counter()
                for l in range(1, p):
                    cyc = cycles_layer(p, n, l, lambda r, cc=cc: cc)
                    tot.update(len(c) for c in cyc)
                line.append(f"n={n}:{dict(sorted(tot.items()))}")
            print(f"  c = {cc}: " + "; ".join(line))
            for n in range(1, min(N, 4) + 1):
                cyc = cycles_layer(p, n, 1, lambda r, cc=cc: cc)
                for c in cyc[:1]:
                    print(f"       priklad B_{cc}, n={n}: " + " -> ".join(fmt(f) for f in c))

if __name__ == "__main__":
    main()
