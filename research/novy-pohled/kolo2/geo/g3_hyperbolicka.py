# G3: hyperbolicka rovina. Slovo w (delka k, u jednicek) = afinni zobrazeni A_w(x) = (3^u x + d S(w))/2^k,
# tj. izometrie horni poloroviny H^2:  z -> lambda z + c,  lambda = 3^u/2^k, c = d S/2^k.
# Bod z_w = A_w(i) = c + i*lambda. Pevny bod na hranici: x*_w = c/(1-lambda) = d S/(2^k - 3^u).
# Cyklus T_d  <=>  x*_w je kladne cele cislo.  Delka posunuti (translation length) = |k ln2 - u ln3|.
# Zrcadleni z -> -conj(z) prevadi d na -d (S zavisi jen na slovu).  Merime:
#  (a) rozdeleni zlomkove casti x*_w pro kladne pevne body (d=+1: slova pod primkou, d=-1: nad primkou),
#  (b) "skoro-cykly": pocet slov s ||x*_w|| <= R/|D| (R=1,2) proti ocekavani,
#  (c) obrazek: vejir primek y = A_w(x) a diagonala, k = 11.
import math
from common import *
import numpy as np
from scipy import stats
import matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt

out = open("g3_results.txt", "w")
def pr(*a):
    print(*a); print(*a, file=out)

_cache = {}
def S_all(k):
    if k in _cache: return _cache[k]
    W = np.arange(1 << k, dtype=object)
    res = []
    for m in range(1 << k):
        w = [(m >> j) & 1 for j in range(k)]
        res.append((sum(w), S_of(w)))
    _cache[k] = res
    return res

for NEAR in (False, True):
  pr("\n=== " + ("jen slova u primky (|k - u log2 3| < 1) s x* >= 1" if NEAR else "vsechna slova s kladnym pevnym bodem") + " ===")
  pr("k | strana | pocet slov | KS vzdalenost frac(x*) od rovnomerneho | cyklu (S = 0 mod D) | skoro-cykly r<=2: pozorovano / ocekavano")
  agg = {1: [], -1: []}
  for k in range(6, 19):
      data = S_all(k)
      for d in (1, -1):
          fr = []; ncyc = 0; near = 0; expnear = 0.0; nw = 0
          for u, S in data:
              D = 2 ** k - 3 ** u
              if u == 0 or (D > 0) != (d > 0): continue   # kladny pevny bod jen na "sve" strane
              if NEAR and abs(k - u * math.log2(3)) > 1: continue   # jen dve hodnoty u nejblize primce
              if NEAR and S < abs(D): continue                      # jen pevne body x* >= 1
              Dm = abs(D); r = S % Dm
              nw += 1
              fr.append(r / Dm)
              if r == 0: ncyc += 1
              rr = min(r, Dm - r)
              if 0 < rr <= 2: near += 1
              expnear += min(4, Dm - 1) / Dm
          ks = stats.kstest(fr, 'uniform').statistic if fr else float('nan')
          agg[d] += fr
          pr(f"{k:2d} | {'pod (3n+1)' if d>0 else 'nad (3n-1)'} | {nw:6d} | KS={ks:.4f} | {ncyc:3d} | {near:4d} / {expnear:7.1f}")
  pr("souhrnne KS (k=6..18): d=+1:", round(stats.kstest(agg[1], 'uniform').statistic, 4),
     " d=-1:", round(stats.kstest(agg[-1], 'uniform').statistic, 4),
     " dvouvyberovy KS +1 vs -1: p =", stats.ks_2samp(agg[1], agg[-1]).pvalue)
  
# (c) obrazek: vejir primek pro k = 11
fig, axs = plt.subplots(1, 2, figsize=(10, 4.3))
k = 11
for ax, d, u, xmax in ((axs[0], 1, 6, 18), (axs[1], -1, 7, 250)):
    for m in range(1 << k):
        w = [(m >> j) & 1 for j in range(k)]
        if sum(w) != u: continue
        S = S_of(w); lam = 3 ** u / 2 ** k; c = d * S / 2 ** k
        D = 2 ** k - 3 ** u; xstar = d * S / D
        integer = abs(xstar - round(xstar)) < 1e-9
        xs = np.array([0, xmax])
        ax.plot(xs, lam * xs + c, color='#d62828' if integer else '#bbbbbb', lw=1.4 if integer else 0.35, zorder=3 if integer else 1)
        ax.plot(xstar, xstar, 'o' if integer else '.', ms=5 if integer else 2, color='#d62828' if integer else '#1d3557', zorder=4)
    ax.plot([0, xmax], [0, xmax], 'k-', lw=0.8)
    ax.set_xlim(0, xmax); ax.set_ylim(0, xmax * 1.1)
    ax.set_title(f"d={d:+d}, k=11, u={u} ({'pod' if d>0 else 'nad'} primkou): primky y=A_w(x)\n"
                 f"tecky = pruseciky s diagonalou x*=dS/D, cervene = cele cislo", fontsize=8)
    ax.set_xlabel('x'); ax.set_ylabel('A_w(x)')
plt.tight_layout(); plt.savefig("G3_vejir.png", dpi=130)
pr("obrazek G3_vejir.png ulozen")
