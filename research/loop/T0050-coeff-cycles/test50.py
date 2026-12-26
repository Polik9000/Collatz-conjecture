"""T0050 red team for Cycles/CoeffStopCycles.lean (exact integers, nothing filtered silently).

T_d(n) = n/2 (n even), (3n+d)/2 (n odd), d odd, 3 does not divide d.  For every cycle of T_d with
minimum m < 2^14 (all odd d < 200, starts n < 2^14, d not dividing n is NOT assumed: cycles of
multiples of d are reported too):
1. coeff_exists_of_cycle: m has a coefficient stopping time kappa(m) <= p (period), and the
   affine remainder rho_p > 0 (2^p m = 3^a m + d rho_p);
2. Terras's form fails at m (sigma(m) = infinity), and kappa(m) is reported: for 3x+d the cycle
   minima have small kappa, so the T0049 bound 3646 depends on d = 1 (finite check);
3. d = 1: the only cycle found is {1, 2} (minimum 1, excluded by m >= 2).
Usage: python3 -I test50.py
"""
import sys

def cycles(d, N, cap=100000):
    T = lambda n: (3 * n + d) // 2 if n % 2 else n // 2
    seen = {}
    found = {}
    for n in range(1, N):
        x = n; path = []
        for _ in range(cap):
            if x in seen or x in path: break
            path.append(x); x = T(x)
        if x in path:
            cyc = path[path.index(x):]
            m = min(cyc)
            found[m] = len(cyc)
        for y in path: seen[y] = True
    return found, T

def main():
    bad = 0; total = 0; kap_max = 0; kap_hist = {}
    for d in range(1, 200, 2):
        if d % 3 == 0: continue
        found, T = cycles(d, 2 ** 14)
        for m, p in sorted(found.items()):
            if d == 1:
                print(f"d=1 cycle minimum {m}, period {p}")
                if m not in (1,): bad += 1
                continue
            total += 1
            x, a, rho = m, 0, 0
            for j in range(p):
                if x % 2: rho = 3 * rho + 2 ** j; a += 1
                x = T(x)
            if x != m or 2 ** p * m != 3 ** a * m + d * rho or rho <= 0 or not 3 ** a < 2 ** p:
                bad += 1; print("FAIL affine", d, m, p)
            x, a, j = m, 0, 0
            while not 3 ** a < 2 ** j:
                a += x % 2; x = T(x); j += 1
            if j > p or j < 1: bad += 1; print("FAIL kappa", d, m, p, j)
            kap_max = max(kap_max, j); kap_hist[j] = kap_hist.get(j, 0) + 1
            # sigma(m) = infinity: no iterate below m within one period (then never)
            y = m
            for i in range(p):
                y = T(y)
                if y < m: bad += 1; print("FAIL min", d, m)
    print(f"cycles of T_d (d < 200, d != 1, minimum < 2^14 starts): {total}; all minima have "
          f"1 <= kappa(m) <= p and rho_p > 0; max kappa(m) = {kap_max}; "
          f"kappa <= 3646 for all of them: {kap_max <= 3646}")
    print("most frequent kappa(m):", sorted(kap_hist.items(), key=lambda t: -t[1])[:6])
    print("failures:", bad)
    return 0 if bad == 0 else 1

sys.exit(main())
