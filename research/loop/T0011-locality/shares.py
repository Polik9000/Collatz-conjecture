#!/usr/bin/env python3
"""T0011: wave shares of the quasi-orbit at the horizons N_s = end of the odd
part of run s (run s occupies k_s + 1 consecutive times, k_s odd steps).
Compares max share and the sum of squared shares with the Phase 5.21 limits
rho/(1+rho) = log(3/2)/log 3 and rho/(2+rho) = log(3/2)/log 6, rho = log2(3/2).
Shares here are k_j / N_s (each run's odd portion over all times); the good-origin
selection of 5.21 removes only O(h log N) = o(N) times on this sequence, so the
limits are the same (argument in results/T0011.md).  Exact integers for k_s."""
import math
k, ks = 4, []
while k < 200000:
    ks.append(k)
    k = ((3**k + 1)//2).bit_length() - 1
rho = math.log2(1.5)
print("limits:", rho/(1+rho), rho/(2+rho))
t = 0
for s, k in enumerate(ks):
    t += k + 1                         # times 0..N_s-1 cover runs 0..s
    N = t
    shares = [kj / N for kj in ks[:s+1]]
    if s % 3 == 0 or s == len(ks) - 1:
        print(f"s={s:2d} k_s={k:7d} N={N:8d} max share={max(shares):.6f} "
              f"sum sq={sum(x*x for x in shares):.6f} ratio k_s/k_(s-1)="
              f"{(k/ks[s-1] if s else float('nan')):.5f}")
