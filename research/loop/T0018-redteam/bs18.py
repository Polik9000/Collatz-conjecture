#!/usr/bin/env python3
"""T0018: Theorem A on Boehm-Sontacchi cycles with giant letters (the regime 'letters up to 10u').  Random primitive
words of length u in [3, 14]: background letters in {1, 2, 3} plus 1-2 letters drawn from [u, 10u]; d = D/gcd(D, c_w)
(sign of D kept), x = c_w/gcd: then w is the exponent word of the cycle of U_d through x (verified by iteration).
Writes them in the cycles18 format, so redA18.py can test every decomposition.  Usage: python3 bs18.py N SEED > file"""
import sys, random, math
def main():
    N, seed = int(sys.argv[1]), int(sys.argv[2]); rng = random.Random(seed); out = 0
    while out < N:
        u = rng.randint(3, 14)
        w = [rng.choice((1, 2, 3)) for _ in range(u)]
        for _ in range(rng.randint(1, 2)): w[rng.randrange(u)] = rng.randint(u, 10*u)
        if any(w == w[i:] + w[:i] for i in range(1, u)): continue          # primitive only
        n = sum(w); D = 2**n - 3**u
        c = 0; s = 0
        for i in range(u): c = 3*c + 2**s; s += w[i]
        g = math.gcd(D, c); d = D//g; x = c//g
        if d % 3 == 0: continue
        y = x
        for i in range(u):                                                  # verify the cycle of U_d
            t = 3*y + d; e = (t & -t).bit_length() - 1
            assert e == w[i]; y = t >> e
        assert y == x
        print(d, u, n, x, *w); out += 1
if __name__ == "__main__":
    main()
