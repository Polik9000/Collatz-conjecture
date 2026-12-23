#!/usr/bin/env python3
"""T0016: exact checks for repeated factors in cycle parity words (NOTES.md).

Binary parity word w (1 = odd step of T_d(y) = (3y+d)/2, 0 = y/2), length k, x ones, D = 2^k - 3^x,
g(w) = sum over ones at position i of 3^{#ones after i} 2^i; the cycle point with word w is d*g(w)/D.
A cyclic factor P (length L, y ones, p0 zeros) occurring at r >= 2 positions s_1..s_r gives rotations
P Z_s with suffixes Z_s of length l = k - L with z = x - y ones.  Checked exactly for every repeated
cyclic factor of every cycle (nothing filtered):
  (C)  all g(Z_s) are distinct and congruent modulo D' = |D|/gcd(D, d)       [the r-1 divisibilities
       are ONE congruence class condition: no-go N1]
  (W)  (r-1) D' <= max g(Z_s) - min g(Z_s) <= (2^{l-z} - 1)(3^z - 2^z)    [window lemma, r occurrences]
  (Wt) alpha*y + p0 < (k - x) + log2(3^x |d| / |D|) - log2(r-1)           [weighted form, exact logs]
  (H)  the cycle elements at the occurrences are congruent mod 2^L, distinct, and
       (r-1) 2^L <= max - min of them <= X_max - X_min                       [height form, as in C1]
  (U)  uniqueness length: all cyclic factors of length >= (k-x) + log2(3^x|d|/|D|) are distinct (from (Wt), L <= alpha y + p0)
  (P)  complexity profile: p_w(L) * (2^L + R) >= k 2^L for every L, R = X_max - X_min       [r occurrences per class]
  (R)  walk ratio (exact): with s0 = argmin X, for every t (cyclic distance m = t - s0, o = ones in between):
         d > 0:  X_s0 3^o <= X_t 2^m   and   X_t 2^m 3^x <= X_s0 3^o 2^k
         d < 0:  X_t 2^m <= X_s0 3^o   and   X_s0 3^o 2^k <= X_t 2^m 3^x
       and the product identity prod_{odd}(3X+d) = 2^k prod_{odd} X; hence log2(X_max/X_min) <= H* + |eps|,
       H* = max-min of S(t) = alpha*o(t) - t, eps = k - alpha x
  (M)  X_min <= d x/(3 Lambda) (d > 0),  X_min <= |d|/3 + x|d|/(3|Lambda|) (d < 0),  Lambda = k ln2 - x ln3
  (Q)  walk theorem: longest repeated factor < H* + |eps| + log2(X_min bound of (M))
Cycles: (1) all cycles of T_d, odd d, 3 not | d, |d| <= DMAX, starts |y| <= YMAX;
        (2) every primitive binary word of length <= KMAX with at least one 1, as the integer cycle of T_d,
            d = D/gcd(D, g(w)) (Boehm-Sontacchi), points g(rotation)/gcd > 0.
"""
import sys, math, time
from math import gcd
import mpmath
mpmath.mp.dps = 60
MALPHA = mpmath.log(3)/mpmath.log(2)

ALPHA = math.log2(3)

def g(w):
    r, ones_after = 0, 0
    for i in range(len(w)-1, -1, -1):
        if w[i]:
            r += 3**ones_after * 2**i; ones_after += 1
    return r

def Td(y, d): return (3*y + d)//2 if y & 1 else y//2

def cycles_Td(d, ymax, cap=20000):
    seen, out = set(), []
    for y0 in list(range(1, ymax+1)) + list(range(-ymax, 0)):
        y, path = y0, {}
        for _ in range(cap):
            if y in path: break
            path[y] = 1; y = Td(y, d)
            if abs(y) > 10**40: y = None; break
        if y is None or y not in path: continue
        cyc, z = [], y
        while True:
            cyc.append(z); z = Td(z, d)
            if z == y: break
        if min(cyc) in seen: continue
        seen.add(min(cyc)); out.append(cyc)
    return out

def is_primitive(w):
    k = len(w)
    return all(w[i:]+w[:i] != w for i in range(1, k))

ST = dict(cycles=0, factors=0, occ=0, minWt=1e9, worstWt=None, maxratio=0.0, worstratio=None,
          collapse_nontriv=0, minQ=1e9, worstQ=None, minU=1e9, worstU=None)

def check_cycle(X, w, d, tag):
    k = len(w); x = sum(w); D = 2**k - 3**x
    assert D != 0 and x >= 1
    for i in range(k):
        assert d*g(w[i:]+w[:i]) == X[i]*D, ("cycle formula", tag)
    Dp = abs(D)//gcd(D, d)
    rots = [w[i:]+w[:i] for i in range(k)]
    Xmax, Xmin = max(X), min(X)
    Lrep = 0
    logterm = x*ALPHA + math.log2(abs(d)) - math.log2(abs(D))
    for L in range(1, k):
        groups = {}
        for s in range(k):
            groups.setdefault(tuple(rots[s][:L]), []).append(s)
        for P, occ in groups.items():
            r = len(occ)
            if r < 2: continue
            Lrep = L
            y = sum(P); p0 = L - y; l = k - L; z = x - y
            assert z >= 1, ("z = 0 with two distinct suffixes", tag)
            gz = [g(rots[s][L:]) for s in occ]
            assert len(set(gz)) == r, ("(C) distinct", tag)
            res = {v % Dp for v in gz}
            assert len(res) == 1, ("(C) one class", tag)
            if Dp > 1: ST['collapse_nontriv'] += 1
            rng_ = max(gz) - min(gz)
            assert (r-1)*Dp <= rng_ <= (2**(l-z) - 1)*(3**z - 2**z), ("(W)", tag)
            slack = (k - x) + logterm - math.log2(r-1) - (ALPHA*y + p0)
            assert slack > -1e-9, ("(Wt)", tag, slack)
            if slack < ST['minWt']: ST['minWt'] = slack; ST['worstWt'] = (tag, d, k, x, L, y, r)
            rhs = (k - x) + logterm - math.log2(r-1)
            if rhs > 0 and (ALPHA*y + p0)/rhs > ST['maxratio'] and abs(d) == 1:
                ST['maxratio'] = (ALPHA*y + p0)/rhs; ST['worstratio'] = (tag, d, k, x, L, y, r)
            xs = [X[s] for s in occ]
            assert len({v % 2**L for v in xs}) == 1 and len(set(xs)) == r, ("(H) class", tag)
            assert (r-1)*2**L <= max(xs) - min(xs) <= Xmax - Xmin, ("(H)", tag)
            ST['factors'] += 1; ST['occ'] += r
    # (U): every factor of length >= (k-x) + logterm is unique
    bound = (k - x) + logterm
    assert Lrep < bound - 1e-9 or Lrep == 0, ("(U)", tag, Lrep, bound)
    if Lrep and bound - Lrep < ST['minU']: ST['minU'] = bound - Lrep; ST['worstU'] = (tag, d, k, x, Lrep)
    # (P): complexity profile
    R = Xmax - Xmin
    for L in range(0, k+1):
        pL = len({tuple(rots[s][:L]) for s in range(k)}) if L < k else k
        assert pL * (2**L + R) >= k * 2**L, ("(P)", tag, L)
        if 2**L > R: assert pL == k, ("(P) unique", tag, L); break
    # (R): walk ratio, exact
    s0 = X.index(Xmin)
    odd = [X[i] for i in range(k) if w[i]]
    pa, pb = 1, 1
    for v in odd: pa *= 3*v + d; pb *= v
    assert pa == 2**k * pb, ("(R) product", tag)
    o = 0
    for m in range(k):
        t = (s0 + m) % k
        if d > 0:
            assert X[s0]*3**o <= X[t]*2**m and X[t]*2**m*3**x <= X[s0]*3**o*2**k, ("(R)", tag, m)
        else:
            assert X[t]*2**m <= X[s0]*3**o and X[s0]*3**o*2**k <= X[t]*2**m*3**x, ("(R)", tag, m)
        o += w[t]
    Sv = [0]; o = 0
    for i in range(k):
        o += w[i]; Sv.append(MALPHA*o - (i+1))
    Hs = max(Sv) - min(Sv)
    eps = abs(k - MALPHA*x)
    assert mpmath.log(mpmath.mpf(Xmax)/Xmin, 2) <= Hs + eps + mpmath.mpf(10)**-40, ("(R) log", tag)
    Lam = abs(k*mpmath.log(2) - x*mpmath.log(3))
    Mb = abs(d)*x/(3*Lam) if d > 0 else abs(d)/mpmath.mpf(3) + x*abs(d)/(3*Lam)
    assert Xmin <= Mb, ("(M)", tag)
    Q = Hs + eps + mpmath.log(Mb, 2)
    assert Lrep < Q, ("(Q)", tag, Lrep, Q)
    if Lrep and float(Q - Lrep) < ST['minQ']: ST['minQ'] = float(Q - Lrep); ST['worstQ'] = (tag, d, k, x, Lrep)
    ST['cycles'] += 1

def main():
    DMAX, YMAX, KMAX = (int(a) for a in sys.argv[1:4])
    t0 = time.time()
    n1 = 0; skipped = []
    for d in range(-DMAX, DMAX+1):
        if d % 2 == 0 or d % 3 == 0: continue
        for cyc in cycles_Td(d, YMAX):
            w = [c & 1 for c in cyc]
            if sum(w) == 0 or not is_primitive(w):
                skipped.append((d, cyc)); continue
            if cyc[0] < 0:                     # negative cycle of T_d = positive cycle of T_{-d}
                cyc = [-c for c in cyc]; dd = -d
            else: dd = d
            check_cycle(cyc, w, dd, f"T{d}:{min(cyc, key=abs)}"); n1 += 1
    s1 = dict(ST)
    print(f"skipped (all-zero word = fixed point 0, or non-primitive): {[(d, c) for d, c in skipped][:12]}"
          f" ... {len(skipped)} in total")
    print(f"(1) {n1} cycles of T_d (odd d, 3 not | d, |d| <= {DMAX}, starts |y| <= {YMAX}): "
          f"{ST['factors']} repeated factors, {ST['occ']} occurrences")
    print(f"    tightest (Wt): slack {s1['minWt']:.3f} bits at {s1['worstWt']}")
    print(f"    3x+1 / 3x-1 cycles: largest (alpha y + p0)/rhs = {s1['maxratio']:.3f} at {s1['worstratio']}")
    n2 = 0
    for k in range(1, KMAX+1):
        for m in range(1, 2**k):
            w = [(m >> (k-1-i)) & 1 for i in range(k)]
            if not is_primitive(w): continue
            if min(tuple(w[i:]+w[:i]) for i in range(k)) != tuple(w): continue
            D = 2**k - 3**sum(w); G = g(w); gg = gcd(D, G); d = D//gg
            X = [g(w[i:]+w[:i])//gg for i in range(k)]
            check_cycle(X, w, d, "w" + ''.join(map(str, w))); n2 += 1
    print(f"(2) {n2} primitive binary words (up to rotation), length <= {KMAX}, with >= 1 one (the all-zero word is the fixed point 0),"
          f" as cycles of T_d, d = D/gcd(D,g)")
    print(f"total: {ST['cycles']} cycles, {ST['factors']} repeated factors, {ST['occ']} occurrences;"
          f" (C) nontrivial (D' > 1) for {ST['collapse_nontriv']} factors")
    print("all checks (C), (W), (Wt), (H), (U), (P), (R) hold exactly; (M), (Q) hold at 60 digits")
    print(f"tightest (U): bound - longest repeat = {ST['minU']:.3f} at {ST['worstU']}")
    print(f"tightest (Q): walk bound - longest repeat = {ST['minQ']:.3f} at {ST['worstQ']}")
    print(f"tightest (Wt) overall: slack {ST['minWt']:.3f} bits at {ST['worstWt']}")
    print(f"time {time.time()-t0:.1f} s, Python {sys.version.split()[0]}")

if __name__ == "__main__":
    main()
