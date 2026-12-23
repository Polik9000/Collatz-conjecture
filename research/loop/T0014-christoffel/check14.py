#!/usr/bin/env python3
"""T0014: exact checks for Knight's theorem (no integer high cycle) and for the
window lemma that generalises it.

Notation: binary parity word w (1 = odd step of T(x) = (3x+1)/2 or x/2), length k,
x ones, D = 2^k - 3^x;  g(w) = sum_i 2^{d_i} 3^{x-1-i} over the 1-positions d_0<...<d_{x-1}.
For T_d(y) = (3y+d)/2 (y odd), y/2 (y even), the cycle point with word w is d*g(w)/D.

Window lemma.  If P Z1 and P Z2 are rotations of w (common prefix P, |Z1| = |Z2| = l),
then g(P Z1) - g(P Z2) = 2^{k-l} (g(Z1) - g(Z2)), so an integer T_d cycle with word w
needs D | d*(g(Z1) - g(Z2)).  Knight (2023/2026) is l = 2, Z1 = 01, Z2 = 10 (difference 1).

Checks (exact integers, nothing filtered):
 1. Knight, all coprime (k, x) with 3^x < 2^k, k <= K1: upper Christoffel word = 1u0,
    0u1 is a rotation, 3 g(1u0) - g(0u1) + D = 2^{k-1}; only (2,1) gives an integer.
 2. the window identity on random P, Z1, Z2;
 3. every T_d cycle with odd d (3 not dividing d), |d| <= DMAX, found from all starts
    1 <= y <= YMAX (d = -1 is 3x-1 = negative 3x+1): for EVERY pair of distinct rotations
    with their longest common prefix, D | d*delta holds;
 4. block-Christoffel words phi(C), C Christoffel over {a,b}, phi(a)=X, phi(b)=Y random:
    the pair (P X Y, P Y X) is a pair of rotations, delta = g(XY)-g(YX), and D does not
    divide delta (so phi(C) is not an integer 3x+1 cycle), up to k ~ 4000.
"""
import sys, random
from math import gcd

def g(w):
    r, ones_after = 0, 0
    for i in range(len(w)-1, -1, -1):
        if w[i]:
            r += 3**ones_after * 2**i; ones_after += 1
    return r

def rotations(w):
    return [w[i:]+w[:i] for i in range(len(w))]

def is_rotation(a, b):
    sa = ''.join(map(str, a)); sb = ''.join(map(str, b))
    return len(sa) == len(sb) and sa in sb + sb

def upper_christoffel(k, x):
    pos = {(i*k)//x for i in range(x)}
    return tuple(1 if j in pos else 0 for j in range(k))

def check1(K1):
    n = 0
    for k in range(2, K1+1):
        for x in range(1, k):
            if gcd(k, x) != 1 or 3**x >= 2**k: continue
            v = upper_christoffel(k, x)
            assert v[0] == 1 and v[-1] == 0, (k, x)
            u = v[1:-1]
            vr = (0,) + u + (1,)
            assert vr == tuple(reversed(v)), ("0u1 is the reverse (Berstel et al.)", k, x)
            assert is_rotation(vr, v), ("0u1 not a rotation", k, x)
            D = 2**k - 3**x
            assert 3*g(v) - g(vr) + D == 2**(k-1)
            integer = all(g(r) % D == 0 for r in [v])
            assert integer == ((k, x) == (2, 1)), (k, x)
            n += 1
    print(f"check1 (Knight): {n} coprime (k,x), k <= {K1}: identity holds, integer only for (2,1)")

def check2(trials, rng):
    for _ in range(trials):
        l = rng.randint(1, 30); p = rng.randint(0, 60)
        P = tuple(rng.randint(0, 1) for _ in range(p))
        Z1 = tuple(rng.randint(0, 1) for _ in range(l))
        Z2 = list(Z1); rng.shuffle(Z2); Z2 = tuple(Z2)       # same number of ones
        assert g(P+Z1) - g(P+Z2) == 2**p * (g(Z1) - g(Z2))
    print(f"check2: window identity on {trials} random (P, Z1, Z2)")

def T(y, d): return (3*y+d)//2 if y & 1 else y//2

def cycles_Td(d, ymax, cap=10000):
    seen_cycles, out = set(), []
    for y0 in range(1, ymax+1):
        y, path = y0, {}
        for step in range(cap):
            if y in path: break
            path[y] = step
            y = T(y, d)
            if abs(y) > 10**30: y = None; break
        if y is None or y not in path: continue
        cyc, z = [], y
        while True:
            cyc.append(z); z = T(z, d)
            if z == y: break
        key = min(cyc)
        if key in seen_cycles: continue
        seen_cycles.add(key)
        m = min(cyc); i = cyc.index(m); cyc = cyc[i:]+cyc[:i]
        out.append(cyc)
    return out

def check3(dmax, ymax):
    ncyc = npairs = 0; tight = []
    for d in range(-dmax, dmax+1):
        if d % 2 == 0 or d % 3 == 0: continue
        for cyc in cycles_Td(d, ymax):
            w = tuple(c & 1 for c in cyc); k, x = len(w), sum(w)
            D = 2**k - 3**x
            assert D != 0
            assert all(d*g(r) == c*D for r, c in zip(rotations(w), cyc)), "cycle formula"
            rs = rotations(w)
            for i in range(k):
                for j in range(i+1, k):
                    a, b = rs[i], rs[j]
                    if a == b: continue      # only for non-primitive words (then also check)
                    L = 0
                    while L < k and a[L] == b[L]: L += 1
                    Z1, Z2 = a[L:], b[L:]
                    delta = g(Z1) - g(Z2)
                    assert (d*delta) % D == 0, (d, cyc, i, j)
                    npairs += 1
            ncyc += 1
            if abs(D) > abs(d): tight.append((d, cyc[0], k, x, D))
    print(f"check3: {ncyc} cycles of T_d, |d| <= {dmax}, starts <= {ymax}; {npairs} rotation pairs, "
          f"D | d*delta for all")
    print("   cycles with |D| > |d| (the window lemma is nontrivial there): total", len(tight))
    print("   d = +-1 among them (start, k, x, D):", [t for t in tight if abs(t[0]) == 1])
    print("   first 8 others:", [t for t in tight if abs(t[0]) != 1][:8])

def christoffel_ab(n, m):
    # lower Christoffel word over {a=0,b=1} with n letters, m b's (gcd(n,m)=1): a u b
    return tuple(((i+1)*m)//n - (i*m)//n for i in range(n))

def check4(rng, cases, kmax):
    done = 0; worst = None
    while done < cases:
        n = rng.randint(3, 40); m = rng.randint(1, n-1)
        if gcd(n, m) != 1: continue
        C = christoffel_ab(n, m)
        assert C[0] == 0 and C[-1] == 1
        X = tuple(rng.randint(0, 1) for _ in range(rng.randint(1, 60)))
        Y = tuple(rng.randint(0, 1) for _ in range(rng.randint(1, 60)))
        if X + Y == Y + X: continue
        w = tuple(b for c in C for b in (Y if c else X))
        k, x = len(w), sum(w)
        if k > kmax or 3**x >= 2**k: continue
        sw = ''.join(map(str, w))
        if (sw + sw).find(sw, 1) < k: continue        # phi(C) not primitive: skipped (rare)
        P = tuple(b for c in C[1:-1] for b in (Y if c else X))
        assert is_rotation(P + X + Y, w) and is_rotation(P + Y + X, w), "Pirillo pair"
        D = 2**k - 3**x
        delta = g(X+Y) - g(Y+X)
        assert delta != 0
        assert delta % D != 0, ("block-Christoffel word passes!", X, Y, C)
        assert g(w) % D != 0
        ratio = abs(delta) / D
        if worst is None or ratio > worst[0]: worst = (ratio, k, x, len(X)+len(Y))
        done += 1
    print(f"check4: {cases} primitive block-Christoffel words (k <= {kmax}): Pirillo pair is a rotation pair, "
          f"D does not divide delta; largest |delta|/D = {worst[0]:.3g} at k={worst[1]}, x={worst[2]}, |XY|={worst[3]}")

def main():
    K1 = int(sys.argv[1]) if len(sys.argv) > 1 else 400
    rng = random.Random(20261223)
    check1(K1)
    check2(20000, rng)
    check3(int(sys.argv[2]) if len(sys.argv) > 2 else 101, int(sys.argv[3]) if len(sys.argv) > 3 else 20000)
    check4(rng, int(sys.argv[4]) if len(sys.argv) > 4 else 3000, 4000)

if __name__ == "__main__":
    main()
