# G5: invariantni mira cyklu, teziste a "dvoje paprsky" (delay graf).
# Body (n_j, n_{j+1}) cyklu lezi na dvou paprscich z bodu P_d = (-d/2, -d/4): y = x/2 (sude n) a y = (3x+d)/2 (liche n).
# Pro kazdou funkci F plati sum_j F(n_{j+1}) = sum_j F(n_j) (mira cyklu je T-invariantni). Speciality:
#   F = x      :  sum_E n - sum_O n = u d                       (teziste sudych proti lichym)
#   F = x^2    :  3 sum_E n^2 - 5 sum_O n^2 = 6 d sum_O n + u d^2
#   F = ln x   :  prod_O (1 + d/(3n)) = 2^k / 3^u              (fakt 5: strana primky)
#   F = ln(x+d):  prod_E (1 + d/(n+d)) = 2^k / 3^u              (dualni: posun x -> x+d presune d do sudeho kroku)
# Overujeme PRESNE (Fraction) pro celociselne cykly 3x+d (|d|<=299) i pro racionalni virtualni cykly (slova do delky 14).
# Virtualni cykly ukazuji "slepotu": vsechny tyto rovnosti i nerovnosti z G1, G2 plati i pro ne.
from fractions import Fraction as Fr
import math
from common import *

out = open("g5_results.txt", "w")
def pr(*a):
    print(*a); print(*a, file=out)

def check(pts, d):
    k = len(pts)
    E = [x for x in pts if x.numerator % 2 == 0]; O = [x for x in pts if x.numerator % 2 == 1]
    u = len(O)
    ok1 = sum(E) - sum(O) == u * d
    ok2 = 3 * sum(x * x for x in E) - 5 * sum(x * x for x in O) == 6 * d * sum(O) + u * d * d
    p1 = Fr(1);  p2 = Fr(1)
    for x in O: p1 *= (1 + Fr(d) / (3 * x))
    ok3 = p1 == Fr(2 ** k, 3 ** u)
    if -d in pts:
        ok4 = None          # clen -d: posunuta souradnice m = n + d je 0, dualni identita neni definovana
    else:
        for x in E: p2 *= (1 + Fr(d) / (x + d))
        ok4 = p2 == Fr(2 ** k, 3 ** u)
    return ok1, ok2, ok3, ok4

def g2_checks(pts, d):
    """meze z G2 pro racionalni body (theta = log2 m)"""
    k = len(pts)
    idx = [j for j in range(k) if pts[j].numerator % 2]
    ms = [float(pts[j]) for j in idx]; u = len(ms)
    if u < 2: return True
    d2 = abs(k - u * math.log2(3))
    th = [math.log2(m) for m in ms]
    E = [((th[j] - th[0] - j * k / u + 0.5) % 1) - 0.5 for j in range(u)]
    return max(abs(e) for e in E) <= d2 + 1e-9

# celociselne cykly
res = [0, 0, 0, 0]; n = 0; undefined = [0]
for d in [x for x in range(-299, 300) if x % 2 and x % 3]:
    for cyc in find_cycles(d, 3000):
        if sum(word_of(cyc)) == 0: continue
        r = check([Fr(x) for x in cyc], d); n += 1
        for i in range(4): res[i] += (r[i] is True)
        if r[3] is None: undefined[0] += 1
pr("celociselne cykly 3x+d, |d|<=299:", n, "; plati (F=x, F=x^2, F=ln x, F=ln(x+d)):", res,
   "; cyklu obsahujicich -d (dualni identita nedefinovana):", undefined[0])

# virtualni cykly
res = [0, 0, 0, 0]; n = 0; g2ok = 0; vund = [0]
for k in range(1, 15):
    seen = set()
    for w in all_words(k):
        u = sum(w)
        if u == 0 or not is_primitive(w): continue
        c = canonical(w)
        if c in seen: continue
        seen.add(c)
        D = 2 ** k - 3 ** u; d = 1 if D > 0 else -1
        pts = virtual_cycle(list(c), d)
        r = check(pts, d); n += 1
        for i in range(4): res[i] += (r[i] is True)
        if r[3] is None: vund[0] += 1
        g2ok += g2_checks(pts, d)
pr("racionalni virtualni cykly (kladne, d = znamenko 2^k-3^u), slova do delky 14:", n,
   "; plati:", res, "(nedefinovano:", vund[0], ") ; mez z G2 plati u", g2ok)

# 'triangulace': kolik dvojic (k,u) u primky ma D | S pro nejake slovo (cyklus), pro d = +1, -1, +5
pr("\nTriangulace: dvojice (k,u), k<=24, pro ktere existuje kladny celociselny cyklus T_d se slovem delky k (vcetne opakovani):")
L = math.log2(3)
for d in (1, -1, 5, -5):
    hits = []
    for k in range(1, 25):
        for u in range(1, k + 1):
            D = 2 ** k - 3 ** u
            if (D > 0) != (d > 0): continue
            g = abs(D) // math.gcd(abs(D), abs(d))   # podminka: g | S
            if g == 1:
                hits.append((k, u, 'kazde slovo')); continue
            # DP pres zbytky S mod g:  S = sum 3^{u-1-i} 2^{a_i} ; Hornerovo schema po pozicich
            if g > 3_000_000: continue
            import numpy as np
            # stav: (pocet jednicek) -> mnozina zbytku
            cur = {0: np.zeros(g, dtype=bool)}; cur[0][0] = True
            for a in range(k):
                nxt = {}
                for o, arr in cur.items():
                    nxt.setdefault(o, np.zeros(g, dtype=bool)); nxt[o] |= arr          # nula na pozici a
                    if o < u:
                        idxs = np.nonzero(arr)[0]
                        tgt = (idxs * 3 + pow(2, a, g)) % g                              # S <- 3S + 2^a
                        nxt.setdefault(o + 1, np.zeros(g, dtype=bool)); nxt[o + 1][tgt] = True
                cur = {o: arr for o, arr in nxt.items() if u - o <= k - a - 1 or o == u}
            if u in cur and cur[u][0]: hits.append((k, u, ''))
    pr(f"  d={d:+d}:", [(h[0], h[1]) for h in hits])
