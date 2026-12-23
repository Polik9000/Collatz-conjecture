#!/usr/bin/env python3
"""T0017 side check: minimum of the ternary density r_n(y) = 3^n P(Y_n = y mod 3^n) over units y (this is the rho_n of
round2-inputs/NORMALIZACE.md and KLADNOST.md (20); mean 3/2 on units), its minimiser, and whether the minimiser at level
n lifts the one at level n-1.  Also: the minimum over each class mod 3^j of the level-n density (how low the density
gets inside the best and worst cylinders).  Usage: python3 min17.py M"""
import sys
import numpy as np
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from mix17 import laws

def main():
    M = int(sys.argv[1]); L = laws(M)
    prev = None
    print(" n   min_units r_n      argmin y      y mod 3^(n-1) == prev argmin?   5 smallest values")
    for n in range(1, M+1):
        N = 3**n; r = N*L[n]
        u = np.array([y for y in range(N) if y % 3]) if n <= 8 else np.where(np.arange(N) % 3 != 0)[0]
        ru = r[u]; o = np.argsort(ru)[:5]
        y = int(u[o[0]])
        lift = (prev is not None) and (y % 3**(n-1) == prev)
        print(f"{n:2d}  {ru[o[0]]:.6f}   {y:12d}   {str(lift):5s}   " + " ".join(f"{x:.4f}" for x in ru[o]))
        prev = y
    # cylinder minima: for each class c mod 3^j (j = 4), min over lifts at level M
    j = 4; N = 3**M; r = N*L[M]
    cls = np.arange(N) % 3**j
    mins = {}
    for c in range(3**j):
        if c % 3 == 0: continue
        mins[c] = float(r[cls == c].min())
    best = max(mins, key=mins.get); worst = min(mins, key=mins.get)
    print(f"level {M}: over classes c mod 3^{j}: max_c min_lifts r = {mins[best]:.4f} (c = {best}); "
          f"min_c = {mins[worst]:.4f} (c = {worst})")
    # trace of the minimiser's 3-adic digits
    print("argmin at top level, base-3 digits (least significant first):",
          np.base_repr(int(np.argmin(np.where(np.arange(N) % 3 != 0, r, np.inf))), 3)[::-1])

if __name__ == "__main__":
    main()
