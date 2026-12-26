#!/usr/bin/env python3
"""
Base cases of the Applegate-Lagarias induction, transferred to d = -1 (3x-1).

(a) weak 3x-1 conjecture for n <= NMAX: every orbit of T(n) = n/2, (3n-1)/2 reaches one of
    the cycles {1}, {5,7,10}, {17,...}; since 1, 5, 17 are in S_{-1} (certificates in
    semigroup_certificates_results.txt), every such n is in S_{-1}
    (n in S whenever T(n) in S, and every element of a cycle through an element of S is in S).
(b) wild numbers for primes 13 <= q < 400 by the q-smooth method of AL Lemma 3.2, adapted:
    pick a in (0,9) with a*q = 1 (mod 9), r = (2aq+1)/3 (so r = 1 mod 6),
    find k in [0, 6q) with 6qk + r q-smooth.  Then with n = 9k + a and n*q = 3l+1:
    n*q = [(3l+1)/(2l+1)] * (2l+1),  2l+1 = 6qk + r,  (3l+1)/(2l+1) = T(2l+1)/(2l+1) in W_{-1},
    all prime factors of 2l+1 are primes 5 <= p < q (in W by induction), n in S by (a),
    hence q = (1/n) * (n q) in W_{-1}.  Start: certificates for 5, 7, 11.
The same is run for d = +1 (AL's own base case, a in (0,9) with a*q = -1 (mod 9)).
"""
from sympy import primerange, factorint

NMAX = 100000


def T(n, d):
    return n // 2 if n % 2 == 0 else (3 * n + d) // 2


def weak_check(d, NMAX):
    targets = {1, 5, 17} if d == -1 else {1}
    cyc_members = set()
    for c in targets:
        x = c
        while True:
            cyc_members.add(x)
            x = T(x, d)
            if x == c:
                break
    good = set(cyc_members)
    for n in range(1, NMAX + 1):
        path = []
        x = n
        while x not in good:
            path.append(x)
            x = T(x, d)
            if x > 10**15:
                raise RuntimeError(f"orbit of {n} too large")
        good.update(path)
    return True


def smooth(n, q):
    return all(p < q for p in factorint(n))


def wild_base(d, QMAX=400):
    res = []
    for q in primerange(13, QMAX):
        target = 1 if d == -1 else 8  # a*q = 1 (mod 9) for d=-1, = -1 (mod 9) for d=+1
        a = next(a for a in range(1, 9) if (a * q) % 9 == target)
        r = (2 * a * q + 1) // 3 if d == -1 else (2 * a * q - 1) // 3
        assert r % 6 == (1 if d == -1 else 5)
        found = None
        for k in range(0, 6 * q):
            m = 6 * q * k + r
            if smooth(m, q):
                found = (k, m)
                break
        assert found is not None, q
        k, m = found
        n = 9 * k + a
        assert n <= NMAX
        l = (n * q - 1) // 3 if d == -1 else (n * q - 2) // 3
        assert 2 * l + 1 == m
        res.append((q, a, r, k, n, m, factorint(m)))
    return res


if __name__ == "__main__":
    out = []
    for d in (-1, +1):
        weak_check(d, NMAX)
        out.append(f"=== d = {d:+d} ===")
        out.append(f"(a) every n <= {NMAX} reaches a known cycle -> n in S_d (given 1,5,17 in S_d for d=-1)")
        rows = wild_base(d)
        out.append(f"(b) all {len(rows)} primes 13 <= q < 400 certified wild by the q-smooth method")
        for q, a, r, k, n, m, f in rows[:8]:
            out.append(f"    q={q}: a={a}, r={r}, k={k}, n=9k+a={n}, 2l+1={m}={f}")
        out.append("    ...")
        out.append("")
    txt = "\n".join(out)
    print(txt)
    with open(__file__.replace(".py", "_results.txt"), "w") as fh:
        fh.write(txt + "\n")
