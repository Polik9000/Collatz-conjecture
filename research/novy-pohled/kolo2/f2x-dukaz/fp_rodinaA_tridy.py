"""
Rodina A_d nad F_p[x] (pridavna konstanta d, nasobitel x - d/f(0)), vsechny vedouci koeficienty l.
Podle konjugaci (viz README) zavisi cykly ve stupni n jen na tride  l/d  v grupe
F_p^* / (F_p^*)^(n+1).  Proto staci d = 1 a l probiha F_p^*.
Vypis: pro kazdy stupen n a kazde l pocet cyklu podle delky; trida l v F_p^*/(F_p^*)^(n+1).
Presna aritmetika (numpy int64, vse mod p).
Pouziti: python3 fp_rodinaA_tridy.py p maxdeg
"""
import sys
import numpy as np
from collections import Counter

def layer_cycles(p, n, l, d=1):
    N = p ** n
    codes = np.arange(N, dtype=np.int64)
    D = np.zeros((N, n), dtype=np.int64)
    t = codes.copy()
    for j in range(n):
        D[:, j] = t % p
        t //= p
    f0 = D[:, 0]
    odd = f0 != 0
    inv = np.zeros(p, dtype=np.int64)
    for a in range(1, p):
        inv[a] = pow(a, p - 2, p)
    c = (-d * inv[f0]) % p
    E = np.zeros_like(D)
    for j in range(n - 1):
        E[:, j] = (D[:, j] + c * D[:, j + 1]) % p
    E[:, n - 1] = (D[:, n - 1] + c * l) % p
    pw = p ** np.arange(n, dtype=np.int64)
    nxt = (E * pw).sum(axis=1)
    nxt = np.where(odd & (E[:, 0] != 0), nxt, -1)
    nxt[~odd] = -1
    alive = odd.copy()
    while True:
        tgt = nxt[alive]
        ok = tgt >= 0
        indeg = np.bincount(tgt[ok], minlength=N)
        kill = alive & ((nxt < 0) | (indeg == 0))
        kill[alive] |= ~alive[np.maximum(nxt[alive], 0)] & (nxt[alive] >= 0)
        if not kill.any():
            break
        alive &= ~kill
    lens = Counter()
    seen = np.zeros(N, dtype=bool)
    examples = []
    for s in np.nonzero(alive)[0]:
        if seen[s]:
            continue
        L = 0
        g = s
        while not seen[g]:
            seen[g] = True
            g = nxt[g]
            L += 1
        lens[L] += 1
        if len(examples) < 1:
            examples.append(int(s))
    return dict(sorted(lens.items())), examples

def powers_class(p, n):
    """rozklad F_p^* na tridy modulo (n+1)-nich mocnin; vrati slovnik l -> reprezentant"""
    H = sorted({pow(a, n + 1, p) for a in range(1, p)})
    rep = {}
    for l in range(1, p):
        coset = sorted({(l * h) % p for h in H})
        rep[l] = coset[0]
    return rep, H

if __name__ == "__main__":
    p = int(sys.argv[1]); maxdeg = int(sys.argv[2])
    print(f"p = {p}; rodina A_1; radek = stupen n; pro kazde l: cykly (delka:pocet)")
    for n in range(1, maxdeg + 1):
        rep, H = powers_class(p, n)
        out = []
        for l in range(1, p):
            lens, ex = layer_cycles(p, n, l)
            out.append(f"l={l}[tr.{rep[l]}]:{lens}")
        print(f"n={n:2d} (mocniny^(n+1)={H}): " + "  ".join(out), flush=True)
