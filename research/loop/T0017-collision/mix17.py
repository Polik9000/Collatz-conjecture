#!/usr/bin/env python3
"""T0017: l1 mixing table d(q, m) = || mu_q - lift(mu_m) ||_1 for 1 <= m < q <= M (same exact laws as T0013 mu13.py),
the collision energies D_m = 3^m P(Y_m = Y'_m) = (9/4)<rho_m^2>, and the top-level energies S_m = D_m - D_{m-1}.
Usage: python3 mix17.py M"""
import sys, time
import numpy as np

def laws(M):
    NM = 3**M; LM = 2*3**(M-1)
    pw = np.empty(LM, dtype=np.int64); logt = np.full(NM, -1, dtype=np.int64)
    v = 1
    for i in range(LM):
        pw[i] = v; logt[v] = i; v = (2*v) % NM
    mus = {0: np.array([1.0])}
    for m in range(1, M+1):
        N = 3**m; L = 2*3**(m-1)
        prev = mus[m-1]
        y = np.arange(3**(m-1), dtype=np.int64)
        iv = logt[3*y + 1] % L
        nu = np.zeros(L); np.add.at(nu, iv, prev)
        r = np.arange(L, dtype=np.float64)
        q = np.where(r == 0, 2.0**(-L) if L < 1070 else 0.0, 2.0**(-np.minimum(r, 1100)))
        q = q / q.sum()
        mulog = np.real(np.fft.ifft(np.fft.fft(nu) * np.conj(np.fft.fft(q))))
        mulog = np.maximum(mulog, 0.0); mulog /= mulog.sum()
        mu = np.zeros(N); mu[pw[:L] % N] = mulog
        mus[m] = mu
    return mus

def main():
    M = int(sys.argv[1]); t0 = time.time()
    mus = laws(M)
    print(f"M = {M}")
    print(" m   D_m = 3^m sum mu_m^2     S_m = D_m - D_{m-1}")
    Dp = 1.0
    for m in range(1, M+1):
        D = 3**m*float(np.sum(mus[m]**2))
        print(f"{m:2d}  {D:.9f}   {D-Dp:.9f}"); Dp = D
    print(" d(q,m) = ||mu_q - lift mu_m||_1 ; rows m, columns q = m+1..M")
    for m in range(1, M):
        row = []
        for q in range(m+1, M+1):
            Nq, Nm = 3**q, 3**m
            lift = mus[m][np.arange(Nq) % Nm] / 3**(q-m)
            row.append(float(np.abs(mus[q] - lift).sum()))
        print(f"{m:2d} " + " ".join(f"{x:.4f}" for x in row))
    print(f"time {time.time()-t0:.1f} s")

if __name__ == "__main__":
    main()
