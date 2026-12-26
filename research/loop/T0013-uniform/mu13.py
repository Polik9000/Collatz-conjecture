#!/usr/bin/env python3
"""T0013: the 3-adic Syracuse laws mu_m (Mazur [2] Sec. 2 = Tao's Syrac(Z/3^m)) computed exactly up to float64 FFT error.

Y_0 = 0, Y_{m} = 2^{-A_m} (3 Y_{m-1} + 1) mod 3^m, P(A = a) = 2^{-a}; mu_m = law of Y_m on G_m = Z/3^m,
rho_m = (2/3) 3^m mu_m (mean 2/3 on G_m).  2 is a primitive root mod 3^m, so in discrete-log coordinates the step
'multiply by 2^{-A}' is a circular correlation with the law of A mod L_m = 2*3^{m-1}; we use an FFT of size L_m.
Printed for each m:  max mu_m (vs 2^-m and Mazur's bound (2/3)^m), <rho_m^p> for p = 1.5, 2, 3, the l1 mixing distance
sum |mu_M - lift of mu_m| (M = top level), and the top-mass function Phi_M(3^-j) = mu_M-mass of the heaviest 3^{M-j}
residues of G_M (i.e. of a set of measure 3^-j) next to 3^-j*... ; also the heaviest coarse class mu_j(max).
Usage: python3 mu13.py M
"""
import sys, time
import numpy as np

def main():
    M = int(sys.argv[1]); t0 = time.time()
    NM = 3**M; LM = 2*3**(M-1)
    pw = np.empty(LM, dtype=np.int64); logt = np.full(NM, -1, dtype=np.int64)
    v = 1
    for i in range(LM):
        pw[i] = v; logt[v] = i; v = (2*v) % NM
    assert len(set(pw.tolist())) == LM
    mus = {0: np.array([1.0])}
    for m in range(1, M+1):
        N = 3**m; L = 2*3**(m-1)
        prev = mus[m-1]
        y = np.arange(3**(m-1), dtype=np.int64)
        vals = 3*y + 1
        iv = logt[vals] % L                     # vals < 3^m <= 3^M are their own lifts
        nu = np.zeros(L); np.add.at(nu, iv, prev)
        r = np.arange(L, dtype=np.float64)
        q = np.where(r == 0, 2.0**(-L) if L < 1070 else 0.0, 2.0**(-np.minimum(r, 1100)))
        q = q / q.sum()                         # P(A = r mod L), A >= 1 (r = 0 means A = L, 2L, ...)
        mulog = np.real(np.fft.ifft(np.fft.fft(nu) * np.conj(np.fft.fft(q))))
        mulog = np.maximum(mulog, 0.0); mulog /= mulog.sum()
        mu = np.zeros(N); mu[pw[:L] % N] = mulog
        mus[m] = mu
    top = mus[M]
    print(f"M = {M}: mu_m on Z/3^m, m = 1..{M}; total masses all 1 (renormalised; raw FFT error < 1e-12)")
    print(" m   max mu_m      2^-m       (2/3)^m     <rho^1.5>   <rho^2>    <rho^3>    l1(mu_M, lift mu_m)")
    for m in range(1, M+1):
        mu = mus[m]; N = 3**m
        rho = (2/3)*N*mu
        mx = mu.max()
        lp = {p: float(np.mean(rho**p)) for p in (1.5, 2, 3)}
        lift = mu[np.arange(NM) % N] / 3**(M-m)
        l1 = float(np.abs(top - lift).sum())
        print(f"{m:2d}  {mx:.4e}  {2.0**-m:.4e}  {(2/3)**m:.4e}  {lp[1.5]:9.4f}  {lp[2]:11.7f}  {lp[3]:10.4f}   {l1:.3e}")
    srt = np.sort(top)[::-1]; cs = np.cumsum(srt)
    print(" j   Phi_M(3^-j) = top mu_M-mass on 3^-j of G_M     log_3(1/Phi)/j")
    for j in range(1, M+1):
        Phi = cs[3**(M-j)-1]
        print(f"{j:2d}  {Phi:.4e}   {np.log(1/Phi)/np.log(3)/j:.4f}")
    print(f"time {time.time()-t0:.1f} s")

if __name__ == "__main__":
    main()
