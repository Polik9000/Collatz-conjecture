#!/usr/bin/env python3
"""T0016: exact checks of the two combinatorial lemmas behind Corollary B (block-Christoffel words), NOTES.md 3.

C = cyclic lower Christoffel word over {a,b} with A letters a and B letters b (gcd(A,B) = 1, including
(A,B) = (1,0), (0,1)), phi(a) = X, phi(b) = Y nonempty binary words, w = phi(C), k = |w|, x = ones of w,
lam = max(|X|,|Y|), mu = min(|X|,|Y|) (over letters that occur).
 (K)  cyclic complexity: p_w(n) <= lam * (ceil((n-1)/mu) + 2) for all 1 <= n <= NMAX and n = k-1, k
      (and the Christoffel input p_C(n) <= n + 1, checked too);
 (H)  walk oscillation: H*(w) <= R+ + R- + |sigma_a - sigma_b| + |eps|, where S(t) = alpha*ones(w[:t]) - t,
      H* = max S - min S over 0 <= t <= k, sigma_c = S(phi(c)), R+/R- = max over letters of max/-min of S on
      prefixes of phi(c), eps = k - alpha*x;
 (BS) the Boehm-Sontacchi cycle: for primitive w with D = 2^k - 3^x != 0, w is the word of the positive cycle
      X_s = g(rot_s)/G of T_d, d = D/G, G = gcd(D, g(w)); the walk theorem (Q) of check16.py holds for it, and the
      exclusion condition of Corollary B FAILS for it (as it must: d is huge) - we print min log2|d|/k.
"""
import sys, math, random, time
from math import gcd
import mpmath
mpmath.mp.dps = 50
A_ = mpmath.log(3)/mpmath.log(2)

def christoffel(A, B):
    m = A + B
    return ['b' if ((j+1)*B)//m - (j*B)//m == 1 else 'a' for j in range(m)]

def cyc_complexity(s, n):
    k = len(s)
    if n >= k: return len({(s+s)[i:i+k] for i in range(k)})
    ss = s + s[:n]
    return len({ss[i:i+n] for i in range(k)})

def g(w):
    r, ones_after = 0, 0
    for i in range(len(w)-1, -1, -1):
        if w[i] == '1':
            r += 3**ones_after * 2**i; ones_after += 1
    return r

def walk(s):
    o, S = 0, [mpmath.mpf(0)]
    for i, c in enumerate(s):
        o += (c == '1'); S.append(A_*o - (i+1))
    return S

def is_primitive(s):
    return (s+s).find(s, 1) == len(s)

def main():
    N, NMAX, LMAX, MMAX, seed, KBS = (int(a) for a in sys.argv[1:7])
    rnd = random.Random(seed)
    t0 = time.time()
    stats = dict(inst=0, Kmax=0.0, Hmax=0.0, bs=0, minlogd=1e9, cond_fail=0, small=set(), maxk_bs=0)
    pairs = [(1, 0), (0, 1)] + [(A, B) for A in range(1, MMAX) for B in range(1, MMAX) if gcd(A, B) == 1]
    for it in range(N):
        A, B = pairs[it % len(pairs)] if it < len(pairs) else rnd.choice(pairs)
        C = christoffel(A, B)
        for n in range(1, len(C)+2):
            assert cyc_complexity(''.join(C), n) <= n + 1, ("Christoffel complexity", A, B, n)
        X = ''.join(rnd.choice('01') for _ in range(rnd.randint(1, LMAX)))
        Y = ''.join(rnd.choice('01') for _ in range(rnd.randint(1, LMAX)))
        phi = {'a': X, 'b': Y}
        used = sorted(set(C))
        w = ''.join(phi[c] for c in C)
        k = len(w); x = w.count('1')
        lam = max(len(phi[c]) for c in used); mu = min(len(phi[c]) for c in used)
        for n in list(range(1, min(NMAX, k)+1)) + [max(1, k-1), k]:
            p = cyc_complexity(w, n)
            bnd = lam*(-(-(n-1)//mu) + 2)
            assert p <= bnd, ("(K)", A, B, X, Y, n, p, bnd)
            stats['Kmax'] = max(stats['Kmax'], p/bnd)
        S = walk(w); Hs = max(S) - min(S)
        sig = {c: walk(phi[c])[-1] for c in 'ab'}
        Rp = max(max(walk(phi[c])) for c in used); Rm = max(-min(walk(phi[c])) for c in used)
        dsig = abs(sig['a'] - sig['b']) if len(used) == 2 else 0
        eps = abs(k - A_*x)
        Hb = Rp + Rm + dsig + eps
        assert Hs <= Hb + mpmath.mpf(10)**-30, ("(H)", A, B, X, Y, Hs, Hb)
        stats['Hmax'] = max(stats['Hmax'], float(Hs/Hb)) if Hb > 0 else stats['Hmax']
        stats['inst'] += 1
        # Boehm-Sontacchi cycle (only for moderate k: g of all rotations)
        if x >= 1 and k <= KBS and is_primitive(w):
            D = 2**k - 3**x; G = gcd(D, g(w)); d = D//G
            Xs = [g(w[s:]+w[:s])//G for s in range(k)]
            assert all(d*g(w[s:]+w[:s]) == Xs[s]*D for s in range(k))
            Xmin, Xmax = min(Xs), max(Xs)
            # longest repeated cyclic factor
            Lrep = 0
            for L in range(1, k):
                if cyc_complexity(w, L) < k: Lrep = L
                else: break
            Lam = abs(k*mpmath.log(2) - x*mpmath.log(3))
            Mb = abs(d)*x/(3*Lam) if d > 0 else abs(d)/mpmath.mpf(3) + x*abs(d)/(3*Lam)
            assert Xmin <= Mb
            Q = Hs + eps + mpmath.log(Mb, 2)
            assert Lrep < Q, ("(Q) BS", A, B, X, Y)
            nstar = int(mpmath.ceil(Hb + eps + mpmath.log(Mb, 2)))
            cond = lam*(-(-(nstar-1)//mu) + 2) < k
            assert not cond, ("Corollary B condition holds for an actual T_d cycle!", A, B, X, Y)
            stats['bs'] += 1
            stats['maxk_bs'] = max(stats['maxk_bs'], k)
            if abs(d) <= 101: stats['small'].add((d, min(w[s:]+w[:s] for s in range(k))))
            if k >= 30: stats['minlogd'] = min(stats['minlogd'], math.log2(abs(d))/k)
    print(f"{stats['inst']} block-Christoffel words phi(C), |X|,|Y| <= {LMAX}, Christoffel (A,B) with A,B < {MMAX} "
          f"(incl. (1,0),(0,1)), seed {seed}")
    print(f"  (K) p_w(n) <= lam(ceil((n-1)/mu)+2) for n <= {NMAX}, n = k-1, k: holds; largest p/bound = {stats['Kmax']:.3f}")
    print(f"  (H) H* <= R+ + R- + |sigma_a - sigma_b| + |eps|: holds; largest H*/bound = {stats['Hmax']:.3f}")
    print(f"  (BS) {stats['bs']} primitive phi(C) with k <= {KBS} as T_d cycles (d = D/gcd(D,g)): walk theorem holds, "
          f"Corollary B condition fails for every one; largest k = {stats['maxk_bs']}, min log2|d|/k over k >= 30: {stats['minlogd']:.3f}")
    print(f"       all instances with |d| <= 101 (d, word): {sorted(stats['small'], key=lambda t: (len(t[1]), t))}")
    print(f"time {time.time()-t0:.1f} s, Python {sys.version.split()[0]}")

if __name__ == "__main__":
    main()
