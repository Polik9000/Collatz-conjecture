#!/usr/bin/env python3
"""T0015: exact check of the block theorem (NOTES.md, Theorem A) for cycles of U_d.

U_d(x) = (3x + d) / 2^{a(x)} on odd integers, a(x) = v2(3x + d), d odd, 3 does not divide d.
A cycle X_0 .. X_{u-1} has exponent word a_0 .. a_{u-1}, n = sum a_i, D = 2^n - 3^u, mu = 3^u / 2^n.

A block decomposition cuts the cyclic word into k blocks B_j = v_j^{e_j} w_j (e_j >= 0, |v_j| < u if e_j >= 1).
Checked exactly (Fractions, big integers) for every decomposition tested:
  (I1)  y_{j+1} = W_j(F_{v_j}^{e_j}(y_j))                      (block maps reproduce the cycle)
  (I2)  E_{j+1} = kappa_j + M_j E_j,  E_j = y_j - rho_j         (one-step identity)
  (I3)  E_i (1 - mu) = sum_r (prod_{t<r} M_{i-t}) kappa_{i-r}    (unrolled identity)
  (I4)  2^{P_j e_j} | D_{v_j} y_j - d c_{v_j}  and it is nonzero (2-adic stretch condition)
  (B1)  c_w / 2^s <= (3/2)^q - 1;  |rho_v| <= 2|d| 4.5^h;  |kappa_j| <= 5|d| (3/2)^q 4.5^h
  (B2)  |prod of consecutive M| <= max(1, mu) 2^{H_i}, H_i >= 0 (potential above the block-start minimum)
  (S)   per-stretch:  h_i e_i <= alpha h_i + R + H_i,  R = log2(1/|1-mu|) + log2(max(1,mu)) + log2(k kappa_max)
  (A)   Theorem A:    u <= (lam + q)(alpha^k - 1)/(alpha - 1),
        lam = alpha h + log2(1/|1-mu|) + log2 max(1,mu) + log2 k + log2|d| + 0.585 q + 2.17 h + 2.33
              + 1.71 log2 max(1, 1/mu)     (constants rounded up; exact values used: see LAM())
Nothing is filtered: every decomposition generated is checked, and failures raise.

Sources of cycles:
  (1) all cycles of U_d for odd d, 3 not dividing d, |d| <= DMAX, found from starts |y| <= YMAX (both signs of d);
  (2) every primitive exponent word (letters <= LMAX, length <= UMAX) as the positive integer cycle of U_d with
      d = D / gcd(D, c_w) (Boehm-Sontacchi; d < 0 when D < 0);
  (3) random words with one or two huge letters (the regime of T0012 K4), also as cycles of U_d.
Decompositions: for every shift h the mismatch blocks (k = d_u(h)), plus random block decompositions.
"""
import sys, random, math, time
from fractions import Fraction as Fr
from math import gcd

ALPHA = math.log2(3)
C_RHO = math.log2(4.5)          # 2.1699...
C_KAP = math.log2(5)            # 2.3219...

def cw(z):
    """c_z = sum_i 3^{|z|-1-i} 2^{S_i}, S_i = z_0 + ... + z_{i-1}."""
    c, S, L = 0, 0, len(z)
    for i, a in enumerate(z):
        c += 3**(L-1-i) * 2**S
        S += a
    return c

def affine(z, d):
    """F_z(x) = (3^{|z|} x + d c_z) / 2^{sum z}: returns (slope, const) as Fractions."""
    return Fr(3**len(z), 2**sum(z)), Fr(d*cw(z), 2**sum(z))

def v2(x):
    x = abs(x); t = 0
    while x % 2 == 0: x //= 2; t += 1
    return t

def word_of_cycle(cyc, d):
    w = []
    for i, x in enumerate(cyc):
        a = v2(3*x + d); w.append(a)
        assert (3*x + d) // 2**a == cyc[(i+1) % len(cyc)]
    return w

def log2abs(fr):
    fr = abs(Fr(fr))
    return math.log2(fr.numerator) - math.log2(fr.denominator)

def LAM(h, q, k, d, mu):
    one_minus = abs(1 - mu)
    return (ALPHA*h + (-log2abs(one_minus)) + max(0.0, log2abs(mu)) + math.log2(k) + math.log2(abs(d))
            + (ALPHA-1)*q + C_RHO*h + C_KAP + max(0.0, -log2abs(mu))/(ALPHA-1))

STATS = dict(decomp=0, blocks=0, stretches=0, minslackS=1e9, minslackA=1e9, worstA=None, worstS=None)

def check_decomp(X, w, d, blocks, tag):
    """blocks: list of (start, length, hv) cyclic; hv = 0 means e = 0 (no stretch)."""
    u = len(w); n = sum(w); D = 2**n - 3**u; mu = Fr(3**u, 2**n)
    assert D != 0
    k = len(blocks)
    assert sum(L for _, L, _ in blocks) == u
    data = []
    for (s0, L, hv) in blocks:
        B = [w[(s0+t) % u] for t in range(L)]
        if hv > 0:
            v = B[:hv]; e = 0
            while (e+1)*hv <= L and B[e*hv:(e+1)*hv] == v: e += 1
            assert e >= 1 and hv < u
            z = B[e*hv:]
            P = sum(v); Dv = 2**P - 3**hv; c = cw(v)
            rho = Fr(d*c, Dv)
        else:
            v, e, z, P, Dv, c, rho = [], 0, B, 0, None, None, Fr(0)
        data.append(dict(s0=s0, L=L, v=v, e=e, z=z, P=P, Dv=Dv, c=c, rho=rho, h=len(v), q=len(z),
                         y=X[s0], a=L, b=sum(B)))
    # (I1), (I4), quantities
    for j, B in enumerate(data):
        nxt = data[(j+1) % k]
        y = Fr(B['y'])
        if B['e'] >= 1:
            sl, co = affine(B['v']*B['e'], d)
            y = sl*y + co
            r = B['Dv']*B['y'] - d*B['c']
            assert r != 0, ("stretch starts at fixed point", tag)
            assert r % 2**(B['P']*B['e']) == 0, ("(I4)", tag)
            STATS['stretches'] += 1
        slw, cow = affine(B['z'], d)
        y = slw*y + cow
        assert y == nxt['y'], ("(I1)", tag)
        # (B1) for the window part
        q = B['q']
        assert Fr(cw(B['z']), 2**sum(B['z'])) <= Fr(3**q, 2**q) - 1, ("(B1) c_w", tag)
        B['W'] = (slw, cow)
        B['M'] = Fr(3**B['a'], 2**B['b'])
        B['E'] = Fr(B['y']) - B['rho']
        if B['e'] >= 1:
            assert abs(B['rho']) <= 2*abs(d)*Fr(9, 2)**B['h'], ("(B1) rho", tag)
    for j, B in enumerate(data):
        nxt = data[(j+1) % k]
        slw, cow = B['W']
        if B['e'] >= 1:
            sl, co = affine(B['v']*B['e'], d)
            Fv = sl*B['rho'] + co
            assert Fv == B['rho']
        kap = slw*B['rho'] + cow - nxt['rho']
        B['kap'] = kap
        assert nxt['E'] == kap + B['M']*B['E'], ("(I2)", tag)
        assert abs(kap) <= 5*abs(d)*Fr(3, 2)**B['q']*Fr(9, 2)**max(B['h'], nxt['h']), ("(B1) kappa", tag)
    # potentials: Psi_j = prod_{t<j} M_t (original indexing), H_j = log2(Psi_j / min Psi)
    Psi = [Fr(1)]
    for j in range(k-1): Psi.append(Psi[-1]*data[j]['M'])
    Pmin = min(Psi)
    kapmax = max(abs(B['kap']) for B in data)
    for i in range(k):
        # (I3) and (B2)
        tot, prod = Fr(0), Fr(1)
        for r in range(1, k+1):
            tot += prod*data[(i-r) % k]['kap']
            if r < k:
                assert prod <= max(1, mu)*Psi[i]/Pmin, ("(B2)", tag)
                prod *= data[(i-r) % k]['M']
        assert data[i]['E']*(1-mu) == tot, ("(I3)", tag)
        B = data[i]
        if B['e'] >= 1:
            # exact chain: 2^{Pe}/|Dv| <= |E_i| <= sum|kappa| prod / |1-mu| <= k kapmax max(1,mu) 2^{H_i} / |1-mu|
            lhs = Fr(2**(B['P']*B['e']), abs(B['Dv']))
            assert lhs <= abs(B['E'])
            ub = k*kapmax*max(1, mu)*Psi[i]/Pmin/abs(1-mu)
            assert abs(B['E']) <= ub, ("(S) upper", tag)
            Hi = log2abs(Psi[i]/Pmin)
            R = -log2abs(abs(1-mu)) + max(0.0, log2abs(mu)) + math.log2(k) + log2abs(kapmax)
            slack = ALPHA*B['h'] + R + Hi - B['h']*B['e']
            assert slack >= -1e-9, ("(S)", tag, slack)
            if slack < STATS['minslackS']: STATS['minslackS'] = slack; STATS['worstS'] = (tag, d, u, k, B['h'], B['e'])
    h = max([B['h'] for B in data] + [0]); q = max(B['q'] for B in data)
    lam = LAM(h, q, k, d, mu)
    rhs = (lam + q)*(ALPHA**k - 1)/(ALPHA - 1)
    slackA = math.log2(rhs) - math.log2(u)
    assert rhs >= u - 1e-9, ("(A)", tag, u, rhs)
    if slackA < STATS['minslackA']:
        STATS['minslackA'] = slackA; STATS['worstA'] = (tag, d, u, k, h, q, round(rhs, 2))
    STATS['decomp'] += 1; STATS['blocks'] += k

def shift_blocks(w, h):
    u = len(w)
    M = [i for i in range(u) if w[i] != w[(i+h) % u]]
    assert len(M) >= 2 or len(M) == 0
    out = []
    for t in range(len(M)):
        a = M[t]; b = M[(t+1) % len(M)]
        L = (b - a) % u or u
        start = (a+1) % u
        B = [w[(start+r) % u] for r in range(L)]
        if L >= h:
            v = B[:h]
            # the block lies in an h-periodic stretch: B = v^e v'
            assert all(B[r] == v[r % h] for r in range(L)), "shift block not periodic"
            out.append((start, L, h))
        else:
            out.append((start, L, 0))
    return out, len(M)

def random_blocks(w, rng):
    u = len(w)
    k = rng.randint(1, min(u, 6))
    cuts = sorted(rng.sample(range(u), k))
    out = []
    for t in range(k):
        a = cuts[t]; b = cuts[(t+1) % k]
        L = (b - a) % u or u
        if rng.random() < 0.15:
            out.append((a, L, 0)); continue
        hmax = L if L < u else u - 1
        if hmax < 1: out.append((a, L, 0)); continue
        out.append((a, L, rng.randint(1, hmax)))
    return out

def all_checks(X, w, d, tag, rng, nrand):
    u = len(w)
    for h in range(1, u):
        bl, s = shift_blocks(w, h)
        if s == 0: raise AssertionError("primitive word has a shift without mismatch")
        check_decomp(X, w, d, bl, f"{tag}/shift{h}")
    for _ in range(nrand):
        check_decomp(X, w, d, random_blocks(w, rng), f"{tag}/rand")

def Td(y, d): return (3*y + d)//2 if y & 1 else y//2

def cycles_Td(d, ymax, cap=20000):
    seen, out = set(), []
    for y0 in list(range(1, ymax+1)) + list(range(-ymax, 0)):
        y, path = y0, {}
        for step in range(cap):
            if y in path: break
            path[y] = step; y = Td(y, d)
            if abs(y) > 10**40: y = None; break
        if y is None or y not in path: continue
        cyc, z = [], y
        while True:
            cyc.append(z); z = Td(z, d)
            if z == y: break
        odd = [x for x in cyc if x & 1]
        key = (d, min(cyc))
        if key in seen or not odd: continue
        seen.add(key); out.append(odd)
    return out

def is_primitive(w):
    u = len(w)
    return all(tuple(w[i:]+w[:i]) != tuple(w) for i in range(1, u))

def canon(w):
    u = len(w); return min(tuple(w[i:]+w[:i]) for i in range(u))

def word_cycle(w):
    """Boehm-Sontacchi: positive integer cycle of U_d, d = D/gcd(D, c_w)."""
    u = len(w); n = sum(w); D = 2**n - 3**u
    g = gcd(D, cw(w)); d = D//g
    X = [cw(w[i:]+w[:i])//g for i in range(u)]
    assert all(cw(w[i:]+w[:i]) % g == 0 for i in range(u))
    assert word_of_cycle(X, d) == list(w)
    return X, d

def main():
    DMAX, YMAX, UMAX, LMAX, NRAND, NBIG = (int(a) for a in sys.argv[1:7])
    rng = random.Random(15)
    t0 = time.time()
    # (1) cycles of T_d
    ncyc = 0; maxu = 0
    for d in range(-DMAX, DMAX+1):
        if d % 2 == 0 or d % 3 == 0: continue
        for odd in cycles_Td(d, YMAX):
            w = word_of_cycle(odd, d)
            if not is_primitive(w): continue
            all_checks(odd, w, d, f"T{d}:{min(odd)}", rng, NRAND)
            ncyc += 1; maxu = max(maxu, len(w))
    print(f"(1) {ncyc} cycles of U_d, odd d, 3 not | d, |d| <= {DMAX}, starts |y| <= {YMAX}; max u = {maxu}")
    print("    decompositions so far:", STATS['decomp'], " blocks:", STATS['blocks'], " stretches:", STATS['stretches'])
    s1 = dict(STATS)
    # (2) all primitive words
    nw = 0
    def gen(prefix, u):
        if len(prefix) == u:
            yield list(prefix); return
        for a in range(1, LMAX+1):
            prefix.append(a); yield from gen(prefix, u); prefix.pop()
    for u in range(1, UMAX+1):
        for w in gen([], u):
            if not is_primitive(w) or tuple(w) != canon(w): continue
            X, d = word_cycle(w)
            all_checks(X, w, d, f"w{''.join(map(str, w))}", rng, 2)
            nw += 1
    print(f"(2) {nw} primitive words (up to rotation), letters <= {LMAX}, length <= {UMAX}, as cycles of U_d")
    # (3) huge letters
    nb = 0
    for _ in range(NBIG):
        u = rng.randint(2, 40)
        base = [rng.choice([1, 1, 1, 2, 2, 3]) for _ in range(u)]
        if rng.random() < 0.5:   # periodic background with mismatches
            hh = rng.randint(1, max(1, u//4)); per = base[:hh]
            base = [per[i % hh] for i in range(u)]
            for _ in range(rng.randint(1, 3)): base[rng.randrange(u)] = rng.randint(1, 3)
        for _ in range(rng.randint(1, 2)):
            base[rng.randrange(u)] = rng.randint(u, 4*u)      # letter of size Theta(u)
        if not is_primitive(base): continue
        X, d = word_cycle(base)
        all_checks(X, base, d, f"big{u}", rng, 3)
        nb += 1
    print(f"(3) {nb} random words with 1-2 letters of size u..4u (periodic background, few mismatches)")
    print("total decompositions:", STATS['decomp'], " blocks:", STATS['blocks'], " stretches:", STATS['stretches'])
    print("all identities (I1)-(I4), bounds (B1)-(B2), per-stretch (S) and Theorem A (A) hold exactly/as stated")
    print(f"tightest (S) over (1): slack {s1['minslackS']:.3f} bits at {s1['worstS']}")
    print(f"tightest (A) over (1): log2(rhs/u) = {s1['minslackA']:.3f} at {s1['worstA']}")
    print(f"tightest (S) overall: {STATS['minslackS']:.3f} bits at {STATS['worstS']}")
    print(f"tightest (A) overall: {STATS['minslackA']:.3f} at {STATS['worstA']}")
    print(f"time {time.time()-t0:.1f} s, Python {sys.version.split()[0]}")

if __name__ == "__main__":
    main()
