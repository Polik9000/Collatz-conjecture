#!/usr/bin/env python3
"""
b_kalibrace.py  --  "Pythagorejske intervaly" a heuristika poctu cyklu pro 3n+d.

Co dela (presna celociselna aritmetika, numpy int64 jen tam, kde to staci):
  1. Pro kazde d (liche, nedelitelne 3, |d| <= DMAX) najde VSECHNY kladne cykly
     T_d(n) = n/2 (sude), (3n+d)/2 (liche) s delkou k <= K, hrubou silou pres
     liche n <= B(d,K), kde B je dokazana horni mez pro nejmensi clen cyklu
     (odvozeni v README, oddil 5).
  2. Spocita "nahodny model": pro (k,u) s g = gcd(|D|,|d|), M = |D|/g,
     D = 2^k - 3^u se stejnym znamenkem jako d:
       - M = 1: kazdy primitivni nahrdelnik je cyklem ("vynuceny" cyklus, presne),
       - M > 1: ocekavany pocet = (pocet primitivnich nahrdelniku, jejichz vsechny
         rotace maji S >= M) / M.
     Pro k <= KE se nahrdelniky vycisli presne, pro KE < k <= K jen pas u primky,
     kde plati 3^u - 2^u >= M (tam je podminka S >= M splnena pro vsechna slova);
     zbytek se hlasi jako horni odhad.
  3. Porovna ocekavane a skutecne pocty "nahodnych" cyklu (M > 1).

Konvence slova: pismeno j = parita T^j(n); S(w) = sum_i 3^(u-1-i) 2^(a_i),
a_i = pozice jednicek.  Plati T^k(n) = (3^u n + d S(w)) / 2^k.
"""
import math, sys
from math import gcd, comb
import numpy as np

DMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 97
K = int(sys.argv[2]) if len(sys.argv) > 2 else 40
KE = int(sys.argv[3]) if len(sys.argv) > 3 else 20

LN2, LN3 = math.log(2), math.log(3)

def mobius(n):
    r, p = 1, 2
    while p * p <= n:
        if n % p == 0:
            n //= p
            if n % p == 0:
                return 0
            r = -r
        p += 1
    return -r if n > 1 else r

def lyndon_count(k, u):
    """pocet primitivnich nahrdelniku delky k s u jednickami"""
    g = gcd(k, u)
    s = 0
    for j in range(1, g + 1):
        if g % j == 0:
            s += mobius(j) * comb(k // j, u // j)
    assert s % k == 0
    return s // k

# ---------- presna tabulka pro k <= KE ----------
def exact_tables(k):
    """vrati dict u -> serazene pole minS pres rotace, pro primitivni slova s u jednickami"""
    W = np.arange(1 << k, dtype=np.int64)
    S = np.zeros_like(W)
    for j in range(k):
        bit = (W >> j) & 1
        S = np.where(bit == 1, 3 * S + (1 << j), S)
    U = np.zeros_like(W)
    for j in range(k):
        U += (W >> j) & 1
    mask = (1 << k) - 1
    def rot(x):
        return ((x >> 1) | ((x & 1) << (k - 1))) & mask
    minS = S.copy()
    period = np.zeros_like(W)
    R = W.copy()
    for j in range(1, k + 1):
        R = rot(R)
        minS = np.minimum(minS, S[R])
        newp = (R == W) & (period == 0)
        period[newp] = j
    prim = period == k
    out = {}
    for u in range(1, k + 1):
        sel = prim & (U == u)
        out[u] = np.sort(minS[sel])
    return out

EXACT = {k: exact_tables(k) for k in range(1, KE + 1)}

def model(d):
    """vrati (vynucene[(k,u,pocet)], E_nahodne, E_zbytek_horni, prispevky[(E,k,u)])"""
    forced, E, Erest, contrib = [], 0.0, 0.0, []
    for k in range(1, K + 1):
        for u in range(1, k + 1):
            D = (1 << k) - 3 ** u
            if D == 0 or (D > 0) != (d > 0):
                continue
            g = gcd(abs(D), abs(d))
            M = abs(D) // g
            if M == 1:
                forced.append((k, u, lyndon_count(k, u)))
                continue
            if k <= KE:
                arr = EXACT[k][u]
                cnt = len(arr) - np.searchsorted(arr, M, side='left')
                e = cnt / (k * M)
                E += e
                contrib.append((e, k, u))
            else:
                Smin = 3 ** u - 2 ** u
                Smax = 2 ** (k - u) * (3 ** u - 2 ** u)
                if Smin >= M:
                    e = lyndon_count(k, u) / M
                    E += e
                    contrib.append((e, k, u))
                elif Smax >= M:
                    Erest += lyndon_count(k, u) / M
    contrib.sort(reverse=True)
    return forced, E, Erest, contrib

def bound_B(d):
    B = 1
    for k in range(1, K + 1):
        for u in range(1, k + 1):
            lam = k * LN2 - u * LN3
            if d > 0 and lam > 0:
                B = max(B, u * d / (3 * lam))
            if d < 0 and lam < 0:
                B = max(B, abs(d) * (u + abs(lam)) / (3 * abs(lam)))
    return int(B) + 2

def find_cycles(d):
    """vsechny kladne cykly T_d s delkou <= K; vraci list (min, k, u)"""
    B = bound_B(d)
    n0 = np.arange(1, B + 1, 2, dtype=np.int64)
    x = n0.copy()
    alive = np.ones_like(n0, dtype=bool)
    ucnt = np.zeros_like(n0)
    found = []
    lim = np.int64(4 * 10 ** 18)
    for step in range(1, K + 1):
        odd = (x & 1) == 1
        ucnt += odd
        x = np.where(odd, (3 * x + d) // 2, x // 2)
        if np.any(x[alive] > lim // 4):
            raise OverflowError
        ret = alive & (x == n0)
        for i in np.nonzero(ret)[0]:
            found.append((int(n0[i]), step, int(ucnt[i])))
        alive &= (x > n0)
    return found, B

def main():
    ds = [d for s in (1, -1) for d in range(1, DMAX + 1, 2) if d % 3 != 0 for d in [s * d]]
    print(f"# K = {K} (max delka cyklu), KE = {KE} (presny vycet slov do teto delky)")
    print("#   d |  B(d,K) | vynucene: pocet (modelem) / nalezeno | nahodne: E (k<=K) | zbytek <= | nalezeno | nejvetsi prispevek E (k,u)")
    totE = totObs = totRest = 0.0
    rows = []
    for d in ds:
        forced, E, Erest, contrib = model(d)
        cyc, B = find_cycles(d)
        fset = {(k, u) for (k, u, c) in forced}
        nforced_model = sum(c for (k, u, c) in forced)
        nforced_obs = sum(1 for (m, k, u) in cyc if (k, u) in fset)
        nrand_obs = sum(1 for (m, k, u) in cyc if (k, u) not in fset)
        totE += E; totObs += nrand_obs; totRest += Erest
        top = contrib[0] if contrib else (0, 0, 0)
        rows.append((d, B, nforced_model, nforced_obs, E, Erest, nrand_obs, top, cyc, forced))
        print(f"{d:5d} | {B:7d} | {nforced_model:4d} / {nforced_obs:4d} | {E:8.4f} | {Erest:8.4f} | {nrand_obs:4d} | "
              f"{top[0]:.3f} ({top[1]},{top[2]})")
    print()
    print(f"# SOUCET pres vsechna d: E_nahodne = {totE:.3f}, nalezeno nahodnych = {int(totObs)}, zbytek <= {totRest:.3f}")
    # chi^2-like: pocty s E>0
    print()
    for d in (1, -1, 5, -5, 13):
        for r in rows:
            if r[0] == d:
                dd, B, nfm, nfo, E, Erest, nro, top, cyc, forced = r
                print(f"## d = {d}: cykly (min, k, u): {sorted(cyc)}")
                print(f"   vynucene body (k,u,pocet nahrdelniku): {forced}")
                fm, Em, Erm, contrib = model(d)
                print("   10 nejvetsich prispevku k E (E, k, u, D):")
                for e, k, u in contrib[:10]:
                    print(f"      {e:.4f}  ({k},{u})  D = {2**k - 3**u}")
    # --- agregace jen pres prvocisla |d| >= 5, bez preskalovanych cyklu T_{+1}, T_{-1} ---
    def isprime(m):
        return m > 1 and all(m % q for q in range(2, int(m ** 0.5) + 1))
    base = {r[0]: r for r in rows}
    print()
    print("# Agregace pres prvocisla p = |d| >= 5 (odecteny preskalovane cykly d = +-1 a jejich model):")
    for sgn in (1, -1):
        sE = sR = sO = 0.0
        cnt = 0
        for r in rows:
            d = r[0]
            if d * sgn > 0 and abs(d) >= 5 and isprime(abs(d)):
                b = base[sgn]
                sE += r[4] - b[4]
                sR += r[5] - b[5]
                sO += r[6] - b[6]
                cnt += 1
        print(f"   znamenko {sgn:+d}: {cnt} hodnot d, E_prim = {sE:.2f} (+ zbytek <= {sR:.2f}), nalezeno primitivnich nahodnych = {int(sO)}")
    return rows

if __name__ == "__main__":
    main()
