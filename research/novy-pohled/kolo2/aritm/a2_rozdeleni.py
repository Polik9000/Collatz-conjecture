"""Ukol (2): struktura S(w) mod |D| na obou stranach primky.

Pro kazde (k,u) s |D| <= MMAX spocitame PRESNE rozdeleni N_r = #{w : S(w) = r mod |D|}
(dynamicke programovani) a z nej:
  I      = velikost obrazu (pocet zbytku r, ktere nastanou),
  I_exp  = ocekavana velikost obrazu pro nahodne zbytky: |D| (1 - (1-1/|D|)^C),
  chi    = sum_r (N_r - C/|D|)^2 / (C/|D|) / (|D|-1)   (~1 pro nahodne)
  G      = |<2,3>| v (Z/|D|)^*  a index [ (Z/|D|)^* : G ]
  N0     = pocet slov se zbytkem 0 (= cykly).
Pak srovname strany D>0 a D<0 (prumery pomeru I/I_exp a chi).

Vystup: a2_vystup.txt
"""
import sys
import numpy as np
from math import comb, gcd
from sympy import totient, n_order
from spolecne import residue_distribution

MMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 3_000_000
KMAX = 40
out = open("a2_vystup.txt", "w")


def P(*a):
    print(*a)
    print(*a, file=out)
    out.flush()


def subgroup_23(m):
    """velikost podgrupy generovane 2 a 3 v (Z/m)^*"""
    if m == 1:
        return 1
    o2 = n_order(2, m)
    # prvky <2> jako mnozina, pak nasob 3 dokud nova
    H = set()
    x = 1
    for _ in range(o2):
        H.add(x)
        x = x * 2 % m
    size = len(H)
    # pocet ruznych cosetu 3^j <2>
    o3 = n_order(3, m)
    y = 1
    j = 0
    while True:
        y = y * 3 % m
        j += 1
        if y in H:
            break
    return size * j


rows = []
P("k u znam |D| C N0 I I_exp I/I_exp chi |G| index")
for k in range(2, KMAX + 1):
    for u in range(1, k + 1):
        D = 2 ** k - 3 ** u
        m = abs(D)
        if m <= 1 or m > MMAX:
            continue
        C = comb(k, u)
        dt = np.int32 if C < 2 ** 31 else np.int64
        N = residue_distribution(k, u, m, dtype=dt).astype(np.int64)
        assert N.sum() == C
        I = int((N > 0).sum())
        I_exp = m * (1 - (1 - 1 / m) ** C)
        lam = C / m
        chi = float(((N - lam) ** 2).sum() / lam / (m - 1))
        G = subgroup_23(m)
        idx = int(totient(m)) // G
        rows.append((k, u, D, C, int(N[0]), I, I_exp, chi, G, idx))
        P(f"{k:3d} {u:3d} {'+' if D > 0 else '-'} {m:9d} {C:10d} {int(N[0]):4d} {I:9d} "
          f"{I_exp:11.1f} {I / I_exp:7.4f} {chi:7.3f} {G:9d} {idx:5d}")

P("")
for s, name in ((1, "D>0"), (-1, "D<0")):
    R = [r for r in rows if (r[2] > 0) == (s > 0)]
    # jen pripady, kde C/|D| neni ani maly ani obrovsky
    Rm = [r for r in R if 0.2 <= r[3] / abs(r[2]) <= 20]
    if not R:
        continue
    P(f"{name}: pocet (k,u) = {len(R)}, z toho s 0.2 <= C/|D| <= 20: {len(Rm)}")
    if Rm:
        a = np.array([r[5] / r[6] for r in Rm])
        c = np.array([r[7] for r in Rm])
        P(f"   I/I_exp: prumer {a.mean():.4f}, min {a.min():.4f}, max {a.max():.4f}")
        P(f"   chi:     prumer {c.mean():.4f}, min {c.min():.4f}, max {c.max():.4f}")
    allc = np.array([r[7] for r in R])
    P(f"   chi (vsechny): prumer {allc.mean():.4f}, median {np.median(allc):.4f}")
    big = [r for r in R if r[3] / abs(r[2]) > 1]
    P(f"   (k,u) s C > |D| (ocekavame >1 slovo na zbytek): {[(r[0], r[1]) for r in big]}")
    P(f"     z toho nula zasazena (cyklus): {[(r[0], r[1]) for r in big if r[4] > 0]}")
    P(f"     u nich: vsechny nenulove zbytky zasazeny? "
      f"{[(r[0], r[1], r[5] >= abs(r[2]) - 1) for r in big]}")
