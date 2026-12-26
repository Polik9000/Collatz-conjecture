#!/usr/bin/env python3
"""T0017: affine self-correlations E_n(lam, c) = 3^n P(Y_n = lam*Y'_n + c mod 3^n) of the Syracuse law mu_n (exact
law up to FFT rounding), for ALL affine maps (lam a unit, c arbitrary) at level n, via one FFT per lam.
Reports, for each 'closeness to the identity' k = min(v3(lam-1), v3(c)) (k = n only for the identity itself):
max E_n over maps with that k, compared with D_k = E_k(id); and E_n(phi_delta), phi_delta(y) = 2^delta y + (2^delta-1)/3,
the maps that feed the top-level energy G_{n+1} = 3 sum_{delta != 0 even} 2^{-|delta|}/3 * E_n(phi_delta).
Usage: python3 corr17.py n"""
import sys, time
import numpy as np
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from mix17 import laws

def v3(x, n):
    if x == 0: return n
    k = 0
    while x % 3 == 0: x //= 3; k += 1
    return k

def main():
    n = int(sys.argv[1]); t0 = time.time()
    mu = laws(n)[n]; N = 3**n
    F = np.fft.fft(mu)
    D = N*float(np.sum(mu**2))
    best = {}                       # k -> (E, lam, c)
    idx = np.arange(N)
    vc = np.array([v3(int(c), n) for c in range(N)])
    for lam in range(1, N):
        if lam % 3 == 0: continue
        nu = np.zeros(N); nu[(lam*idx) % N] = mu           # nu(z) = mu(lam^{-1} z): law of lam*Y'
        # corr(c) = sum_z nu(z) mu(z + c)
        corr = np.real(np.fft.ifft(np.conj(np.fft.fft(nu)) * F)) * N
        kl = v3(lam - 1, n)
        kk = np.minimum(vc, kl)
        for k in np.unique(kk):
            sel = np.where(kk == k)[0]
            if k == n: sel = sel[sel != 0] if lam == 1 else sel
            if len(sel) == 0: continue
            j = sel[np.argmax(corr[sel])]
            if k not in best or corr[j] > best[k][0]:
                best[k] = (float(corr[j]), lam, int(j))
    print(f"n = {n}: D_n = E_n(id) = {D:.6f};  time {time.time()-t0:.1f} s")
    Dk = {0: 1.0}
    L = laws(n)
    for k in range(1, n+1): Dk[k] = 3**k*float(np.sum(L[k]**2))
    print(" k   max E_n over maps with closeness k (excl. id)   at (lam, c)        D_k")
    for k in sorted(best):
        E, lam, c = best[k]
        print(f"{k:2d}   {E:10.5f}                                  ({lam}, {c})   {Dk[k]:.5f}")
    print(" delta   E_n(phi_delta)")
    G = 0.0
    for d in range(2, 2*N, 2):
        lam = pow(2, d, N); c = ((pow(2, d, 3*N) - 1)//3) % N
        nu = np.zeros(N); nu[(lam*idx) % N] = mu
        E = N*float(np.sum(nu*np.roll(mu, -c)))       # sum_z nu(z) mu(z + c)
        G += 2*2.0**(-d)*E                             # delta and -delta give the same value; 3 * P(delta) = 2^-|delta|
        if d <= 16: print(f"{d:5d}   {E:.6f}")
    print(f"G_(n+1) from the phi_delta (truncated at |delta| < 2*3^n): {G:.6f}")

if __name__ == "__main__":
    main()
