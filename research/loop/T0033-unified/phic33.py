#!/usr/bin/env python3
"""T0033: block-Christoffel words phi(C) contain a factor of length >= k - 2*lambda at two positions.

C = T0028's mechanical word c_j = floor((j+1+r)A/m) - floor((j+r)A/m), 0 <= A <= m, gcd(A, m) = 1
(primitive), m >= 3. Claim R: there are i != j (mod m) with C[i..i+m-3] = C[j..j+m-3] (cyclic), namely
the two positions whose residues rho_i = (i+r)A mod m and rho_j satisfy rho_j = rho_i + 1 with
rho_i = m - 1 - (m-1)A mod m (both "bad" offsets are m-2 and m-1).
Then phi(C) (blocks X for letter 1, Y for letter 0) has the parity factor phi(F) at two different
positions, |phi(F)| >= k - 2 max(|X|, |Y|).

Part 1 checks claim R exhaustively for m <= M (all A coprime to m, all r) and that the explicit pair
works; part 2 checks the phi(C) consequence on random blocks; part 3 tabulates the bound
lambda < (x - eps - log2(x/3) - 10.093 - 13.3 log2 k) / 2 that T0016 K1/K4 give (paper).
Nothing is filtered.
"""
import sys
import math
import random
from math import gcd

FAIL = 0


def check(c, msg):
    global FAIL
    if not c:
        FAIL += 1
        print("FAIL:", msg)
    return c


def cl(A, m, r, j):
    return ((j + 1 + r) * A) // m - ((j + r) * A) // m


M = int(sys.argv[1]) if len(sys.argv) > 1 else 60
print(f"== Part 1: repeated factor of length m-2 in primitive mechanical words, m <= {M}")
cnt = 0
for m in range(3, M + 1):
    for A in range(1, m):
        if gcd(A, m) != 1:
            continue
        for r in range(m):
            C = [cl(A, m, r, j) for j in range(m)]
            fac = {}
            for i in range(m):
                fac.setdefault(tuple(C[(i + t) % m] for t in range(m - 2)), []).append(i)
            check(len(fac) == m - 1, f"m={m} A={A} r={r}: {len(fac)} factors of length m-2")
            # explicit pair: residues rho_i = (i + r) A mod m
            Ainv = pow(A, -1, m)
            rho = (m - 1 - (m - 1) * A) % m
            i = (rho * Ainv - r) % m
            j = ((rho + 1) * Ainv - r) % m
            Fi = [C[(i + t) % m] for t in range(m - 2)]
            Fj = [C[(j + t) % m] for t in range(m - 2)]
            check(i != j and Fi == Fj, f"m={m} A={A} r={r}: explicit pair i={i} j={j}")
            cnt += 1
print(f"mechanical words checked: {cnt}")

print("== Part 2: phi(C) has the parity factor phi(F) twice, |phi(F)| >= k - 2 lambda")
random.seed(33)
cnt2 = 0
for trial in range(20000):
    m = random.randint(3, 40)
    A = random.randint(1, m - 1)
    if gcd(A, m) != 1:
        continue
    r = random.randrange(m)
    lx, ly = random.randint(1, 12), random.randint(1, 12)
    X = [random.randint(0, 1) for _ in range(lx)]
    Y = [random.randint(0, 1) for _ in range(ly)]
    C = [cl(A, m, r, j) for j in range(m)]
    starts, w = [], []
    for c in C:
        starts.append(len(w))
        w += X if c == 1 else Y
    k = len(w)
    Ainv = pow(A, -1, m)
    rho = (m - 1 - (m - 1) * A) % m
    i = (rho * Ainv - r) % m
    j = ((rho + 1) * Ainv - r) % m
    Lf = sum(lx if C[(i + t) % m] == 1 else ly for t in range(m - 2))
    Pi, Pj = starts[i], starts[j]
    ok = all(w[(Pi + t) % k] == w[(Pj + t) % k] for t in range(Lf))
    check(ok and Pi != Pj and Lf >= k - 2 * max(lx, ly), f"trial {trial}")
    cnt2 += 1
print(f"phi(C) words checked: {cnt2}")

print("== Part 3 (paper bound, T0016 K1/K4 + this repeat): lambda_max(k)")
al = math.log2(3)
for kmin, src in [(301994, "own bound (Knight / T0016)"), (217932343851, "Barina + Hercher (external)")]:
    # x ~ k/alpha (odd steps), eps = k - alpha x in (0, 1); worst case over k >= kmin is at kmin
    x = kmin / al
    bound = (x - 1 - math.log2(x / 3) - 10.093 - 13.3 * math.log2(kmin)) / 2
    print(f"k >= {kmin} ({src}): phi(C) with max(|X|,|Y|) <= {math.floor(bound)} is excluded "
          f"(= {bound / kmin:.4f} k)")
print(f"FAILURES: {FAIL}")
sys.exit(1 if FAIL else 0)
