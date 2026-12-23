#!/usr/bin/env python3
"""T0017: E_n(phi_delta) = 3^n P(Y_n = phi_delta(Y'_n) mod 3^n), phi_delta(y) = 2^delta y + (2^delta - 1)/3, for even
delta = 2..DMAX and n = 1..M; their level increments C_n(delta) = E_n - E_{n-1} (E_0 = 1); the check
S_{n+1} = sum_{delta != 0 even} 2^{-|delta|} E_n(phi_delta) against S_{n+1} = D_{n+1} - D_n; and the dilation
correlations E_n(2^j y) >= 2^{-|j|} D_{n-1} (why a bound uniform over all affine maps cannot exist).
Usage: python3 e17.py M DMAX"""
import sys, time
import numpy as np
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from mix17 import laws

def E(mu, n, lam, c):
    N = 3**n; idx = np.arange(N)
    return N*float(np.sum(mu * mu[(lam*idx + c) % N]))

def main():
    M, DMAX = int(sys.argv[1]), int(sys.argv[2]); t0 = time.time()
    L = laws(M)
    D = {n: 3**n*float(np.sum(L[n]**2)) for n in range(M+1)}
    tab = {}
    for n in range(1, M+1):
        N = 3**n
        for d in range(2, max(DMAX, 2*N) + 1 if n <= 6 else DMAX + 1, 2):
            lam = pow(2, d, N); c = ((pow(2, d, 3*N) - 1)//3) % N
            tab[(n, d)] = E(L[n], n, lam, c)
    print(f"M = {M}, DMAX = {DMAX}")
    print(" n   S_(n+1) = D_(n+1)-D_n   sum_delta 2^-|delta| E_n(phi_delta) (delta <= DMAX; tail <= 2^-DMAX D_n)")
    for n in range(1, M):
        s = sum(2*2.0**(-d)*tab[(n, d)] for d in range(2, DMAX+1, 2))
        print(f"{n:2d}   {D[n+1]-D[n]:.9f}           {s:.9f}")
    ds = [d for d in range(2, min(DMAX, 30)+1, 2)]
    print(" E_n(phi_delta):  rows n, columns delta = " + " ".join(map(str, ds)))
    for n in range(1, M+1):
        print(f"{n:2d} " + " ".join(f"{tab[(n, d)]:.4f}" for d in ds))
    print(" C_n(delta) = E_n - E_(n-1) for delta = 2, 4, 6, 8, 12, 18 (E_0 = 1)")
    for n in range(1, M+1):
        row = [tab[(n, d)] - (tab[(n-1, d)] if n > 1 else 1.0) for d in (2, 4, 6, 8, 12, 18)]
        print(f"{n:2d} " + " ".join(f"{x:+.6f}" for x in row))
    print(" weighted increment Off_(n+1) = sum_delta 2^-|delta| C_n(delta) = S_(n+1) - S_n")
    for n in range(2, M):
        print(f"{n:2d}  {(D[n+1]-D[n]) - (D[n]-D[n-1]):+.3e}")
    print(" dilations: E_n(2^j y) vs 2^-|j| D_(n-1)")
    for n in (8, 12, M):
        print(f" n = {n}: " + "  ".join(f"j={j}: {E(L[n], n, pow(2, j, 3**n), 0):.4f} >= {2.0**-j*D[n-1]:.4f}" for j in (1, 2, 3)))
    print(f"time {time.time()-t0:.1f} s")

if __name__ == "__main__":
    main()
