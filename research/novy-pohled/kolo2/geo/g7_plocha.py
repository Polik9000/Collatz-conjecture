# G7: mrizkova cesta, Younguv diagram a S(w) jako VAZENA PLOCHA.
# Slovo w <-> cesta z (0,0) do (k-u, u): nula = krok vpravo, jednicka = krok nahoru.  lambda_y = pocet nul pred y-tou jednickou.
# Presne (dukaz v README):  S(w) = (3^u - 2^u) + sum_{bunky (z,y) diagramu, z < lambda_y} 2^{z+y} 3^{u-1-y}.
# Vahy jsou konstantni podel primek rovnobeznych s "kritickou" primkou  y/(z+y) = log_3 2.
# Druhy tvar (partiční funkce): pro kazdy cyklus/virtualni cyklus plati presne
#     n_0 = d * Z(w) / (3 (e^{delta_s} - 1)),   Z(w) = sum_{kroky nahoru} e^{-h},  h = y ln3 - (z+y) ln2,  delta_s = k ln2 - u ln3.
# Podminka cyklu: vazena plocha = 2^u - 3^u (mod |D|) -- stejna pro d = +1 i d = -1.
import math
from common import *

out = open("g7_results.txt", "w")
def pr(*a):
    print(*a); print(*a, file=out)

bad = 0; tot = 0; bad2 = 0
for k in range(1, 17):
    for w in all_words(k):
        u = sum(w)
        lam = []; z = 0
        for b in w:
            if b: lam.append(z)
            else: z += 1
        area = sum(2 ** (zz + y) * 3 ** (u - 1 - y) for y in range(u) for zz in range(lam[y]))
        if S_of(w) != 3 ** u - 2 ** u + area: bad += 1
        tot += 1
        if u and 2 ** k != 3 ** u and k <= 14:
            Z = sum(math.exp(-(y * LN3 - (lam[y] + y) * LN2)) for y in range(u))
            ds = k * LN2 - u * LN3
            n0 = S_of(w) / (2 ** k - 3 ** u)
            if abs(n0 - Z / (3 * (math.exp(ds) - 1))) > 1e-9 * max(1, abs(n0)): bad2 += 1
pr(f"vzorec S = (3^u-2^u) + vazena plocha: overeno pro {tot} slov (k<=16), chyb: {bad}")
pr(f"vzorec n_0 = Z/(3(e^delta_s - 1)): chyb (k<=14): {bad2}")

# linearizace: pro minimalni rotaci virtualniho cyklu u primky  n_min*3*delta ~ u - (plocha mezi cestou a kritickou primkou)
pr("\nlinearizace u minimalni rotace (slova u primky, k<=16): n_min * 3(e^delta-1) = Z = u - sum h + sum h^2/2 - ...")
pr("k u strana | slov | prumer Z/u | prumer (sum h)/u | max |Z - (u - sum h)|/u")
L = math.log2(3)
for k in range(5, 17):
    for u in (math.floor(k / L), math.ceil(k / L)):
        if abs(k - u * L) > 1 or u <= 0: continue
        D = 2 ** k - 3 ** u; d = 1 if D > 0 else -1
        seen = set(); rows = []
        for w in all_words(k):
            if sum(w) != u or not is_primitive(w): continue
            c = canonical(w)
            if c in seen: continue
            seen.add(c)
            # minimalni rotace = rotace s nejmensim S (n = d S / D)
            rots = [list(c[j:] + c[:j]) for j in range(k)]
            wm = min(rots, key=lambda r: S_of(r))
            hs = []; z = 0; y = 0
            for b in wm:
                if b: hs.append(y * LN3 - (z + y) * LN2); y += 1
                else: z += 1
            Z = sum(math.exp(-h) for h in hs)
            rows.append((Z / u, sum(hs) / u, abs(Z - (u - sum(hs))) / u))
        if rows:
            pr(f"{k:2d} {u:2d} {'pod' if D>0 else 'nad'} | {len(rows):4d} | {sum(r[0] for r in rows)/len(rows):.4f} | "
               f"{sum(r[1] for r in rows)/len(rows):.4f} | {max(r[2] for r in rows):.4f}")
