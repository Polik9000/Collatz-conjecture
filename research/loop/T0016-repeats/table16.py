#!/usr/bin/env python3
"""T0016: explicit consequences for positive 3x+1 cycles (NOTES.md, Corollaries A and B).

Every positive 3x+1 cycle with k steps (T(y) = (3y+1)/2 or y/2), x odd steps, minimum >= M0 satisfies
  alpha x < k <= (alpha + tau) x,  tau = 1/(3 M0 ln 2)          (T0015: n/u - alpha <= 1/(3 M0 ln 2)),
  1/Lambda <= 1092.3 k^13.3  (Rhin via Lagarias 2006, Lemma 2.2(1)),   eps = k - alpha x <= tau x,
and k >= KMIN:  own   M0 = 2^34 (minbound.c, T0015)       -> x >= 190537, k >= 301994;
                ext.  M0 = 2^71 (Barina), x > 1.375e11 (Hercher, Cor. 29) -> k >= floor(alpha*137500000001) + 1.
(A) uniqueness length n0(k) = ceil((k - x) + log2 1092.3 + 13.3 log2 k), worst x = k/(alpha + tau):
    a word with cyclic complexity p(n) <= c n + C is excluded when c n0 + C < k.
(B) block-Christoffel words phi(C), lam = max(|X|,|Y|), mu = min, walk bound H <= 2 alpha lam + eps (crude):
    n* = ceil(H + eps + log2(x/3) + log2 1092.3 + 13.3 log2 k);  excluded when lam(ceil((n*-1)/mu) + 2) < k.
    We give the largest lam for (i) all |X|,|Y| <= lam (worst mu = 1) and (ii) |X| = |Y| = lam.
Proof of 'for all k >= KMIN': the smooth upper bound U(k) (ceil(z) <= z + 1) satisfies U(KMIN) < KMIN and
U'(k) = (lam/mu)(14.3/(k ln 2) + 2 tau/alpha) < 1 at KMIN, and U' is decreasing, so k - U(k) > 0 for all k >= KMIN.
(The exact ceil version is also evaluated on a geometric grid KMIN..10^40 as a sanity check.)
"""
import math
ALPHA = math.log2(3)
LC = math.log2(1092.3)

def grid(kmin):
    k = kmin
    while k < 1e40:
        yield int(k); k *= 1.37
    yield int(1e40)

def n0(k, tau):
    x = k/(ALPHA + tau)
    return math.ceil((k - x) + LC + 13.3*math.log2(k))

def nstar(k, tau, lam):
    x = k/ALPHA                      # x < k/alpha; the bound is increasing in x
    eps = tau*x
    return math.ceil(2*ALPHA*lam + 2*eps + math.log2(x/3) + LC + 13.3*math.log2(k))

def smooth(k, tau, lam, mu):
    # upper bound for lam(ceil((n*-1)/mu) + 2), using ceil(z) <= z + 1 twice; its k-derivative is
    # (lam/mu)(14.3/(k ln 2) + 2 tau/alpha), decreasing in k
    ns = 2*ALPHA*lam + 2*tau*k/ALPHA + math.log2(k/(3*ALPHA)) + LC + 13.3*math.log2(k) + 1
    return lam*((ns - 1)/mu + 3)

def okB(kmin, tau, lam, mu):
    for k in grid(kmin):
        if not lam*(-(-(nstar(k, tau, lam)-1)//mu) + 2) < k: return False
    return smooth(kmin, tau, lam, mu) < kmin and 1 - (lam/mu)*(14.3/(kmin*math.log(2)) + 2*tau/ALPHA) > 0

def largest(pred, hi):
    lo = 0
    while lo < hi:
        mid = (lo + hi + 1)//2
        if pred(mid): lo = mid
        else: hi = mid - 1
    return lo

def main():
    for name, xmin, M0 in (("own: min >= 2^34, x >= 190537", 190537, 2**34),
                           ("external: min >= 2^71, x > 1.375e11", 137500000001, 2**71)):
        tau = 1/(3*M0*math.log(2))
        kmin = math.floor(ALPHA*xmin) + 1
        print(f"{name}: k >= {kmin}")
        print(f"  (A) n0(kmin) = {n0(kmin, tau)} = {n0(kmin, tau)/kmin:.4f} k   (limit 1 - 1/alpha = {1-1/ALPHA:.4f})")
        for c in (1, 2, 2.5, 2.7):
            # smooth bound n0 <= (k - k/(alpha+tau)) + LC + 13.3 log2 k + 1; k - c*n0s(k) has derivative
            # 1 - c(1 - 1/(alpha+tau)) - 13.3c/(k ln 2) > 0 (checked), so its minimum over k >= kmin is at kmin
            n0s = lambda k: (k - k/(ALPHA + tau)) + LC + 13.3*math.log2(k) + 1
            assert 1 - c*(1 - 1/(ALPHA + tau)) - 13.3*c/(kmin*math.log(2)) > 0
            C = math.ceil(kmin - c*n0s(kmin)) - 1          # largest integer C with c n0 + C < k
            assert all(c*n0(k, tau) + C < k for k in grid(kmin))
            print(f"      p(n) <= {c} n + C excluded for all C <= {C}")
        l1 = largest(lambda l: okB(kmin, tau, l, 1), 10**7)
        l2 = largest(lambda l: okB(kmin, tau, l, l), 10**12)
        print(f"  (B) every phi(C) with 1 <= |X|,|Y| <= {l1} excluded;  every phi(C) with |X| = |Y| <= {l2} excluded")
        print(f"      (at kmin: n* = {nstar(kmin, tau, l1)} for lam = {l1}; n* = {nstar(kmin, tau, l2)} for lam = {l2})")

if __name__ == "__main__":
    main()
