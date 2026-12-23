#!/usr/bin/env python3
"""T0018 red team, independent of T0015/check15.py and T0016/check16.py (written from the theorem statements only).

Theorem A (T0015): for every cycle of U_d (any sign of d and of the elements) and every block decomposition
B_1..B_k, B_j = v_j^{e_j} w_j (|v_j| < u when e_j >= 1):
    u <= (lam + q) (alpha^k - 1)/(alpha - 1),
    lam = alpha h + log2(4.5) h + (alpha-1) q + log2(1/|1-mu|) + log2 max(1,mu) + log2 k + log2|d| + log2 5
          + log2 max(1, 1/mu)/(alpha-1)
(exact constants, i.e. slightly STRONGER than the rounded statement).  We test: (i) the shift decompositions of A1 for
every h and every rotation; (ii) greedy decompositions 'longest periodic run of period h, then a window of length q'
for all h, q; (iii) random decompositions.  Reported: the least log2(RHS/u) over everything (must be > 0).

Theorem H (T0016), positive cycles of T_d with d > 0 (T-parity word: letter a -> 1 0^{a-1}): every cyclic factor of
length >= Q = H* + eps + log2(d x/(3 Lambda)) is unique.  Reported: least Q - (longest repeated factor length).
Usage: python3 redA18.py CYCLEFILE [NRAND]"""
import sys, math, random
import mpmath as mp
mp.mp.dps = 60
AL = math.log2(3)

_cache = {}
def lam_rhs(u, n, d, blocks):
    """blocks: list of (h_j, e_j, q_j) with h_j = |v_j| (ignored if e_j = 0), q_j = |w_j|."""
    k = len(blocks)
    if (u, n) not in _cache:
        _cache.clear()
        _cache[(u, n)] = float(-mp.log(abs(1 - mp.mpf(3)**u/mp.mpf(2)**n), 2))
    hs = [b[0] for b in blocks if b[1] >= 1]
    h = max(hs) if hs else 0
    q = max(b[2] for b in blocks)
    lmu = u*AL - n                                      # log2 mu
    lam = (AL*h + math.log2(4.5)*h + (AL-1)*q + _cache[(u, n)] + max(0.0, lmu) + math.log2(k)
           + math.log2(abs(d)) + math.log2(5) + max(0.0, -lmu)/(AL-1))
    return (lam + q)*(AL**k - 1)/(AL - 1)

def shift_blocks(w, h):
    u = len(w)
    mis = [i for i in range(u) if w[i] != w[(i+h) % u]]
    if not mis: return None
    out = []
    for t in range(len(mis)):
        i1 = mis[t]; i2 = mis[(t+1) % len(mis)]
        ell = (i2 - i1) % u or u
        e, r = divmod(ell, h)
        out.append((h, e, r) if e >= 1 else (0, 0, ell))
    assert sum(b[0]*b[1] + b[2] for b in out) == u
    return out

def check_periodic(w, start, h, e):
    u = len(w)
    return all(w[(start + j) % u] == w[(start + j + h) % u] for j in range(h*(e-1)))

def greedy_blocks(w, rot, h, qmax):
    """from position rot: repeatedly take the longest v^e (|v| = h, e >= 1) then a window of length <= qmax, until the
    word is covered exactly once."""
    u = len(w); pos = 0; out = []
    while pos < u:
        rest = u - pos
        e = 0
        while h*(e+1) <= rest and check_periodic(w, rot+pos, h, e+1): e += 1
        if e == 0:
            ql = min(qmax if qmax > 0 else 1, rest); out.append((0, 0, ql)); pos += ql; continue
        pos += h*e
        ql = min(qmax, u - pos); out.append((h, e, ql)); pos += ql
    return out

def random_blocks(w, rng):
    u = len(w); pos = 0; out = []; rot = rng.randrange(u)
    while pos < u:
        rest = u - pos
        h = rng.randint(1, max(1, min(u-1, rest)))
        e = 0
        while h*(e+1) <= rest and check_periodic(w, rot+pos, h, e+1): e += 1
        e = rng.randint(0, e)
        pos += h*e
        ql = rng.randint(0 if e >= 1 else 1, u - pos) if pos < u else 0
        out.append((h, e, ql) if e >= 1 else (0, 0, ql)); pos += ql
    return out

def tparity(w):
    s = []
    for a in w: s += [1] + [0]*(a-1)
    return s

def longest_repeat(s):
    k = len(s); ss = s + s; best = 0; L = 1
    while L <= k:
        seen = set(); rep = False
        for i in range(k):
            f = tuple(ss[i:i+L])
            if f in seen: rep = True; break
            seen.add(f)
        if not rep: break
        best = L; L += 1
    return best

def main():
    fn = sys.argv[1]; NR = int(sys.argv[2]) if len(sys.argv) > 2 else 200
    rng = random.Random(18)
    worst = (1e9, None); worstNT = (1e9, None); worstK2 = (1e9, None); nd = 0; worstH = (1e9, None); nH = 0
    for line in open(fn):
        f = list(map(int, line.split()))
        d, u, n, xmin = f[:4]; w = f[4:]
        assert len(w) == u and sum(w) == n
        if u == 1 and n == 2 and d > 0 and xmin == d: pass    # trivial-type cycle x = d: still tested (blocks exist)
        cands = []
        if u >= 2:
            rots = range(u) if u <= 60 else rng.sample(range(u), 30)
            for h in range(1, u):
                b = shift_blocks(w, h)                  # rotation-invariant (cyclic blocks)
                if b: cands.append(b)
                if h <= 4:
                    for rot in rots:
                        for qm in (0, 1, 2, 4):
                            cands.append(greedy_blocks(w, rot, h, qm))
            for _ in range(NR): cands.append(random_blocks(w, rng))
        cands.append([(0, 0, u)])                       # one window, k = 1 (always valid)
        for b in cands:
            r = lam_rhs(u, n, d, b); nd += 1
            m = math.log2(r/u)
            if m < worst[0]: worst = (m, (d, u, n, xmin, b))
            if any(bb[1] >= 1 for bb in b):
                if m < worstNT[0]: worstNT = (m, (d, u, n, xmin, b))
                if len(b) >= 2 and m < worstK2[0]: worstK2 = (m, (d, u, n, xmin, b))
            assert r >= u, ("Theorem A violated", d, u, n, xmin, b, r)
        if d > 0 and xmin > 0:                          # Theorem H for the positive cycle of T_d
            s = tparity(w); k = len(s); x = u
            S = [0.0]; c = 0
            for t in range(k):
                c += s[t]; S.append(AL*c - (t+1))
            Hs = max(S) - min(S)
            Lam = mp.mpf(k)*mp.log(2) - mp.mpf(x)*mp.log(3)
            eps = float(Lam/mp.log(2))
            Q = Hs + eps + float(mp.log(mp.mpf(d)*x/(3*Lam), 2))
            Lr = longest_repeat(s); nH += 1
            if Q - Lr < worstH[0]: worstH = (Q - Lr, (d, u, k, xmin, Lr, Q))
            assert Lr < Q, ("Theorem H violated", d, u, xmin, Lr, Q)
    print(f"{fn}: Theorem A tested on {nd} decompositions; least log2(RHS/u) = {worst[0]:.4f} at d, u, n, xmin = "
          f"{worst[1][:4]}, blocks (h, e, q) = {worst[1][4]}")
    print(f"  least over decompositions with some periodic part (e >= 1): {worstNT[0]:.4f} at {worstNT[1]}")
    print(f"  least over decompositions with >= 2 blocks and some e >= 1: {worstK2[0]:.4f} at {worstK2[1]}")
    print(f"  Theorem H tested on {nH} positive cycles of T_d; least Q - (longest repeat) = {worstH[0]:.4f} at "
          f"(d, u, k, xmin, Lrep, Q) = {worstH[1]}")

if __name__ == "__main__":
    main()
