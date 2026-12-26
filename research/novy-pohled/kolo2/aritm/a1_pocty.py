"""Ukol (1): presne pocty slov s |D| | S(w) na obou stranach primky
a srovnani s heuristikou.

Vystup: a1_vystup.txt (tabulka + souhrny po stranach).

Strany: D = 2^k - 3^u > 0  ... kladne cykly 3n+1 ("pod primkou", kontrakce)
        D < 0              ... kladne cykly 3n-1 ("nad primkou", expanze)

Heuristiky:
  H1 = C(k-1,u-1)/|D|      (slova zacinajici jednickou, jak v zadani)
  H2 = P(k,u)/|D|          (P = pocet primitivnich nahrdelniku = moznych cyklu)
  H3 = A(k,u)*P(k,u)/|D|   (A = podil "pripustnych" slov: vsechny prvky
                            racionalniho cyklu S_j/|D| >= 1; na strane D<0 je
                            A = 1 vzdy, na strane D>0 se odhaduje presne nebo
                            Monte Carlo)
"""
import sys
import time
from math import comb, log
import numpy as np
from spolecne import (count_divisible, primitive_necklaces, rotations_S,
                      random_words, all_words)

K = int(sys.argv[1]) if len(sys.argv) > 1 else 34
NMC = 6000
rng = np.random.default_rng(12345)
out = open("a1_vystup.txt", "w")


def P(*a):
    print(*a)
    print(*a, file=out)
    out.flush()


def predicted_N0(k, u, D):
    """Pocet slov s D | S podle znamych cyklu (d=+1 i d=-1 dohromady,
    strana je dana znamenkem D)."""
    if u == 0:
        return 1  # slovo 0^k, n = 0
    if D > 0:
        return 2 if (k == 2 * u) else 0
    tot = 0
    for (kc, uc) in [(1, 1), (3, 2), (11, 7)]:
        if k % kc == 0 and u * kc == k * uc:
            tot += kc
    return tot


def admissible_fraction(k, u, D):
    """Podil slov, jejichz racionalni cyklus ma vsechny prvky >= 1,
    tj. min_j S(rot_j w) >= |D|. Vraci (podil, 'presne'/'MC')."""
    if D < 0:
        return 1.0, "auto"  # S >= 3^u - 2^u >= |D| vzdy
    if D <= 3 ** u - 2 ** u:
        return 1.0, "auto"
    if 2 * u <= k:
        # dokazano: nutne u >= k/2; pri u = k/2 jen slovo (10)^(k/2),
        # ktere neni primitivni (pro k > 2), takze primitivnich 0
        return 0.0, "veta"
    if k > 38:
        return float("nan"), "-"
    n = comb(k, u)
    if n <= 120000:
        W = all_words(k, u)
        tag = "presne"
    else:
        W = random_words(k, u, NMC, rng)
        tag = "MC"
    R = rotations_S(k, u, W)
    ok = (R.min(axis=0) >= D)
    return float(ok.mean()), tag


P(f"# a1_pocty.py, K = {K}")
P("# k u  znam D  N0(presne)  N0(predpoved ze znamych cyklu)  H1  H2  A  H3")
t0 = time.time()
side_sums = {+1: [0.0, 0.0, 0.0], -1: [0.0, 0.0, 0.0]}
rows = []
mismatch = 0
for k in range(1, K + 1):
    for u in range(1, k + 1):
        D = 2 ** k - 3 ** u
        s = 1 if D > 0 else -1
        N0 = count_divisible(k, u, abs(D))
        pred = predicted_N0(k, u, D)
        if N0 != pred:
            mismatch += 1
        H1 = comb(k - 1, u - 1) / abs(D)
        Pn = primitive_necklaces(k, u)
        H2 = Pn / abs(D)
        A, tag = admissible_fraction(k, u, D)
        H3 = A * H2 if A == A else float("nan")
        forced = abs(D) == 1
        rows.append((k, u, D, N0, pred, H1, H2, A, tag, H3, forced))
        if not forced:
            side_sums[s][0] += H1
            side_sums[s][1] += H2
            if H3 == H3:
                side_sums[s][2] += H3
        if H2 > 1e-3 or N0 > 0:
            P(f"{k:3d} {u:3d} {'+' if s > 0 else '-'} {D:>22d} {N0:5d} {pred:5d} "
              f"{H1:10.4g} {H2:10.4g} {A:8.4g}({tag}) {H3:10.4g}"
              + ("  [|D|=1, vynuceno]" if forced else ""))
    if k % 4 == 0:
        print(f"  ... k={k} hotovo, {time.time()-t0:.0f}s", file=sys.stderr)

P("")
P(f"Nesouhlas presneho N0 s predpovedi ze znamych cyklu: {mismatch} (ocekavano 0)")
P("")
P("Souhrny (bez vynucenych |D|=1), k <= K:")
for s, name in [(+1, "D>0 (3n+1 kladne)"), (-1, "D<0 (3n-1 kladne)")]:
    a, b, c = side_sums[s]
    P(f"  {name}:  sum H1 = {a:.4f}   sum H2 = {b:.4f}   sum H3 = {c:.4f}")

# po k: prispevek H2 a H3 na kazde strane
P("")
P("Prispevky po k (bez vynucenych): k  H2(+)  H3(+)  H2(-)  H3(-)")
for k in range(1, K + 1):
    h2p = sum(r[6] for r in rows if r[0] == k and r[2] > 0 and not r[10])
    h3p = sum(r[9] for r in rows if r[0] == k and r[2] > 0 and not r[10] and r[9] == r[9])
    h2m = sum(r[6] for r in rows if r[0] == k and r[2] < 0 and not r[10])
    h3m = sum(r[9] for r in rows if r[0] == k and r[2] < 0 and not r[10])
    P(f"  {k:3d}  {h2p:9.4f}  {h3p:9.4f}  {h2m:9.4f}  {h3m:9.4f}")

P("")
P("Nejvetsi prispevky H3 (bez vynucenych):")
for s in (+1, -1):
    top = sorted([r for r in rows if (r[2] > 0) == (s > 0) and not r[10] and r[9] == r[9]],
                 key=lambda r: -r[9])[:12]
    P(f"  strana {'D>0' if s > 0 else 'D<0'}:")
    for r in top:
        P(f"    (k,u)=({r[0]},{r[1]})  |D|={abs(r[2])}  P={primitive_necklaces(r[0], r[1])}  "
          f"A={r[7]:.4g}  H3={r[9]:.4f}  cyklu skutecne={r[3] // r[0] if r[3] else 0}")
P(f"\ncas {time.time()-t0:.0f}s")
