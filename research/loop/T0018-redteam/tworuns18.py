#!/usr/bin/env python3
"""T0018: independent brute force for T0015 K5 (no positive 3x+1 cycle with U-exponent word a^p b^q, a != b).
Independent of table15.py: c_w by Horner along the word (c <- 3c + 2^{prefix sum}), x = c_w / D must be a positive odd
integer, and the candidate is then verified (or refuted) by actually iterating U_1 from x.  Positive cycles need
D = 2^n - 3^u > 0.  Mode 'narrow': n <= alpha*u + (1 + ln u)/(3 ln 2) (necessary for positive cycles, since
Lambda <= sum 1/(3X_i) <= (1 + ln u)/3); mode 'wide': n <= 2u (the range of table15.py; contains the narrow one).
Usage: python3 tworuns18.py UMAX [narrow|wide]"""
import sys, math, time
AL = math.log2(3)
def main():
    UM = int(sys.argv[1]); mode = sys.argv[2] if len(sys.argv) > 2 else 'narrow'
    t0 = time.time(); words = 0; hits = []
    for u in range(2, UM+1):
        nmax = math.floor(AL*u + (1 + math.log(u))/(3*math.log(2))) if mode == 'narrow' else 2*u
        nmin = math.floor(AL*u) + 1
        p3 = 3**u
        for p in range(1, u):
            q = u - p
            for a in range(1, nmax + 1):
                if a*p + q > nmax: break
                for b in range(1, nmax + 1):
                    n = a*p + b*q
                    if n > nmax: break
                    if a == b or n < nmin: continue
                    D = (1 << n) - p3
                    if D <= 0: continue
                    words += 1
                    # Horner: c_w = sum_i 3^{u-1-i} 2^{a_0+...+a_{i-1}}, letters a (p times) then b (q times)
                    c = 0; s = 0
                    for i in range(u):
                        c = 3*c + (1 << s); s += a if i < p else b
                    # c computed as sum 3^{u-1-i} 2^{s_i}: Horner from i = 0 multiplies earlier terms by 3 each step
                    if c % D == 0:
                        x = c // D; y = x; ok = True
                        for i in range(u):
                            t = 3*y + 1; e = (t & -t).bit_length() - 1
                            if e != (a if i < p else b): ok = False; break
                            y = t >> e
                        hits.append((u, a, p, b, q, x, ok and y == x))
    print(f"u <= {UM}, mode {mode}: {words} two-run words a^p b^q (a != b) with 0 < D;"
          f" integer solutions: {hits}; time {time.time()-t0:.0f} s")
if __name__ == "__main__":
    main()
