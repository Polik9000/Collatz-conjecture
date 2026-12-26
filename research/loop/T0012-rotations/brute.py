#!/usr/bin/env python3
"""T0012 step 4: rational cycles of the odd map U(x) = (3x+1)/2^{a} for every primitive
exponent word a_0..a_{u-1} (one word per necklace), u <= U, sum n with 3^u < 2^n <= 4^u.

For every word (exact integers, nothing filtered):
  D = 2^n - 3^u,  X_0 = sum_k 3^{u-1-k} 2^{A_k} / D  (A_k = a_0+...+a_{k-1}),
  q = reduced odd denominator (the word is an integer cycle of 3x+q: test 3x+d),
  m = min numerator over the cycle (the minimum of that integer 3x+q cycle).
Checks: every rotation gives a cycle point of the same denominator; the minimum bound
(3m+q)^u >= 2^n m^u (product formula); d(h) = #{i : a_i != a_{i+h}} >= 2 for 0<h<u
(primitive); d(h) = d(u-h); d(h1+h2) <= d(h1)+d(h2); q = 1 only for the word (2).
Table: per u and per mu = min_h d(h), the number of words and the smallest
"height" log2(q) + log2(m+1)  (the quantity B of R2 without the shift).
R2 with d tracked predicts: small mu forces height comparable to u (here only a
finite-range illustration, not evidence for an asymptotic claim)."""
import sys, math
from math import gcd

def compositions(n, u):
    if u == 1:
        yield (n,); return
    for first in range(1, n - u + 2):
        for rest in compositions(n - first, u - 1):
            yield (first,) + rest

def is_canonical_primitive(w):
    u = len(w)
    for s in range(1, u):
        r = w[s:] + w[:s]
        if r < w or r == w:        # smaller rotation, or a period s < u (not primitive)
            return False
    return True

def numer(w):
    A, N, u = 0, 0, len(w)
    for k in range(u):
        N += 3**(u-1-k) * 2**A
        A += w[k]
    return N

def mism(w, h):
    u = len(w)
    return sum(1 for i in range(u) if w[i] != w[(i+h) % u])

def main():
    U = int(sys.argv[1]) if len(sys.argv) > 1 else 10
    print("u  n-range  words  q=1  | mu: count, min height (bits), at word")
    for u in range(1, U+1):
        nmin = math.floor(u*math.log2(3)) + 1
        best, nwords, nq1 = {}, 0, 0
        for n in range(nmin, 2*u + 1):
            D = 2**n - 3**u
            assert D > 0
            for w in compositions(n, u):
                if not is_canonical_primitive(w): continue
                nwords += 1
                N0 = numer(w)
                g = gcd(N0, D); q = D // g
                ps = []
                for s in range(u):
                    r = w[s:] + w[:s]
                    Ns = numer(r)
                    assert (Ns * q) % D == 0, "rotation has another denominator"
                    ps.append(Ns * q // D)
                # consecutive cycle points: U(p_s/q) = p_{s+1}/q, i.e. 2^{a_s} p_{s+1} = 3 p_s + q
                for s in range(u):
                    assert 2**w[s] * ps[(s+1) % u] == 3*ps[s] + q
                m = min(ps)
                assert m > 0 and (3*m + q)**u >= 2**n * m**u, "minimum bound"
                if q == 1: nq1 += 1; assert w == (2,), w
                ds = [None] + [mism(w, h) for h in range(1, u)]
                for h in range(1, u):
                    assert ds[h] >= 2 and ds[h] == ds[u-h]
                    for h2 in range(1, u):
                        h3 = (h + h2) % u
                        if h3: assert ds[h3] <= ds[h] + ds[h2]
                mu = min(ds[1:]) if u > 1 else 0
                H = math.log2(q) + math.log2(m + 1)
                if mu not in best or H < best[mu][1]:
                    best[mu] = [best.get(mu, [0])[0], H, w]
                best[mu][0] += 1
        row = "; ".join(f"mu={k}: {v[0]}, {v[1]:.1f}, {''.join(map(str, v[2])) if max(v[2]) < 10 else v[2]}"
                        for k, v in sorted(best.items()))
        print(f"{u:2d} {nmin}-{2*u} {nwords:7d} {nq1:3d} | {row}")
        sys.stdout.flush()

if __name__ == "__main__":
    main()
