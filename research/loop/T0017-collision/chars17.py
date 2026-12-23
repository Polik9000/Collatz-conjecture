#!/usr/bin/env python3
"""T0017: checks of the character formula S_k = (3/2) sum_{chi primitive mod 3^k} |E chi(Y_k)|^2 (2 is a primitive root,
chi_j(2^b) = e(j b / L_k), primitive iff 3 does not divide j), of the bound D_k <= (5/3)^k, of min rho_k over units
(a positivity check of the cylinder bound rho_k >= alpha used in KLADNOST.md), and of E_n(phi_delta) for
delta = 2*3^v next to D_(v+1) (phi_delta = id mod 3^(v+1) exactly when 3^v | delta/2... see NOTES).
Usage: python3 chars17.py M"""
import sys
import numpy as np
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from mix17 import laws

def main():
    M = int(sys.argv[1]); L = laws(M)
    print(" k   S_k = D_k - D_(k-1)    (3/2) sum_prim |E chi|^2    D_k        (5/3)^k     min rho_k on units")
    Dp = 1.0
    for k in range(1, M+1):
        N = 3**k; Lk = 2*3**(k-1)
        pw = np.empty(Lk, dtype=np.int64); v = 1
        for b in range(Lk): pw[b] = v; v = (2*v) % N
        f = L[k][pw]                                  # mu_k(2^b), b mod L_k
        F = np.fft.fft(f)                             # sum_b mu(2^b) e(-j b/L)
        j = np.arange(Lk)
        Sc = 1.5*float(np.sum(np.abs(F[j % 3 != 0])**2))
        D = N*float(np.sum(L[k]**2))
        rmin = (2/3)*N*float(f.min())
        print(f"{k:2d}   {D-Dp:.9f}          {Sc:.9f}           {D:9.5f}  {(5/3)**k:10.3f}   {rmin:.5f}")
        Dp = D
    print(" E_n(phi_delta), delta = 2*3^v, n = M, against D_(v+1):")
    N = 3**M; idx = np.arange(N)
    for v in range(0, 4):
        d = 2*3**v; lam = pow(2, d, N); c = ((pow(2, d, 3*N) - 1)//3) % N
        E = N*float(np.sum(L[M]*L[M][(lam*idx + c) % N]))
        Dv = 3**(v+1)*float(np.sum(L[v+1]**2))
        print(f"  v = {v}: delta = {d:3d}: E = {E:.5f}   D_(v+1) = {Dv:.5f}")

if __name__ == "__main__":
    main()
