# G4: geometrie cisel.
# (a) Mrizka urcena slovem:  Lambda_w = { x in Z^k : sum_j x_j c_j = 0 (mod D) },  c_j = 2^j * 3^{#jednicek w za pozici j},
#     D = 2^k - 3^u.  index [Z^k : Lambda_w] = |D|.  Cyklus T_{+-1} se slovem w  <=>  p_w (indikator jednicek) lezi v Lambda_w.
#     Presne: vzdy e_w = 2 p_w - 1 (vektor +-1) lezi v Lambda_w, protoze sum_j c_j (2[w_j=1]-1) = -D.
#     Pocitame V_w = vrcholy krychle {0,1}^k v Lambda_w (= celociselne periodicke drahy smiseneho systemu
#     x -> (q_j x + v_j)/2, q_j = 3 nebo 1 podle w, v_j in {0,1}) a porovnavame |V_w| s 2^k/|D| na obou stranach primky.
# (b) Mrizka urcena dvojici (k,u):  L_D = { (x,y) in Z^2 : 2^x = 3^y (mod |D|) },  obsahuje (k,u).
#     Je (k,u) nejkratsi nenulovy vektor?  Ma L_D jiny kratky vektor?  Porovnani stran primky.
import math
import numpy as np
from common import *

out = open("g4_results.txt", "w")
def pr(*a):
    print(*a); print(*a, file=out)

# ---------- (a) ----------
def weights(w):
    k = len(w); c = []
    for j in range(k):
        c.append(2 ** j * 3 ** sum(w[j + 1:]))
    return c

def cube_residues(c, D):
    r = np.zeros(1, dtype=np.int64)
    for cj in c:
        r = np.concatenate([r, (r + cj % D) % D])
    return r

pr("== (a) mrizka Lambda_w ==")
check_e = 0; check_cycle = 0; tot = 0
summary = {}
for k in range(2, 15):
    seen = set()
    for w in all_words(k):
        u = sum(w)
        if u == 0 or not is_primitive(w): continue
        cw = canonical(w)
        if cw in seen: continue
        seen.add(cw); w = list(cw)
        D = 2 ** k - 3 ** u; Dm = abs(D)
        c = weights(w)
        e = [2 * b - 1 for b in w]
        if sum(x * y for x, y in zip(c, e)) % Dm == 0: check_e += 1
        tot += 1
        S = sum(cj for cj, b in zip(c, w) if b)
        assert S == S_of(w)
        is_cyc = (S % Dm == 0)
        r = cube_residues(c, Dm)
        nV = int(np.count_nonzero(r == 0))
        side = 'pod' if D > 0 else 'nad'
        key = (k, side)
        s = summary.setdefault(key, [0, 0.0, 0.0, 0])
        s[0] += 1; s[1] += nV; s[2] += 2 ** k / Dm; s[3] += is_cyc
pr("vektor e_w = 2p_w - 1 lezi v Lambda_w u", check_e, "z", tot, "primitivnich slov")
pr("k | strana | slov | prumer |V_w| | prumer 2^k/|D| | slov s cyklem (p_w v Lambda_w)")
for key in sorted(summary):
    n, sv, se, sc = summary[key]
    pr(f"{key[0]:2d} | {key[1]} | {n:5d} | {sv/n:10.3f} | {se/n:10.3f} | {sc}")

# ---------- (b) ----------
pr("\n== (b) mrizka L_D = {(x,y): 2^x = 3^y mod |D|} pro (k,u) u primky ==")
def shorter_vectors(k, u):
    D = abs(2 ** k - 3 ** u)
    if D == 1: return None
    R2 = k * k + u * u; R = int(math.isqrt(R2)) + 1
    inv2 = pow(2, -1, D)
    p2 = {}
    v = 1
    for x in range(0, R + 1):
        p2.setdefault(v, []).append(x); v = v * 2 % D
    v = 1
    for x in range(1, R + 1):
        v = v * inv2 % D; p2.setdefault(v, []).append(-x)
    found = []
    t = 1
    for y in range(0, R + 1):
        for x in p2.get(t, []):
            if (x, y) != (0, 0) and x * x + y * y <= R2 and not (x * u == y * k and (x, y) == (k, u)):
                if (x, y) != (k, u):
                    found.append((x, y))
        t = t * 3 % D
    return found

stat = {'pod': [0, 0, 0], 'nad': [0, 0, 0]}
examples = []
L = math.log2(3)
for k in range(2, 161):
    for u in (math.floor(k / L), math.ceil(k / L)):
        if u <= 0 or abs(k - u * L) > 1: continue
        side = 'pod' if 2 ** k > 3 ** u else 'nad'
        f = shorter_vectors(k, u)
        if f is None: continue
        stat[side][0] += 1
        nonpar = [v for v in f if v[0] * u != v[1] * k]
        par = [v for v in f if v[0] * u == v[1] * k]
        if nonpar: stat[side][1] += 1; examples.append((k, u, side, nonpar[:3]))
        if any(abs(v[0]) < k for v in par): stat[side][2] += 1
pr("strana: [pocet dvojic (k,u), s jinym (nerovnobeznym) vektorem delky <= |(k,u)|, (k,u) neni primitivni v L_D]")
pr(stat)
pr("priklady (k, u, strana, kratsi nerovnobezne vektory):")
for ex in examples[:25]: pr("  ", ex)
pr("posledni k s nerovnobeznym kratkym vektorem:", max([e[0] for e in examples]) if examples else None)
