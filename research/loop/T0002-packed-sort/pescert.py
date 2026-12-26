"""T0002: PES certificate generator + Python mirror of the kernel checker (pass 1 + pass 2 + side branches).

The mirror recomputes everything the Lean kernel recomputes, from (N, B, w, b, d1) and the certificate,
with the same packed formulas where it matters, and reports the set of exact tests that were run.
"""
import sys, time
import gmpy2
from gmpy2 import mpz
from pes import Params, ones, low_scan
import psj_ref

def rise3(n):
    return sum(psj_ref.rises(n))

def win(c, j, w):
    c = int(c)
    return ((c >> j) if j >= 0 else (c << -j)) % (1 << w)

def side_hits(P, k):
    """l0 in [1, hi-1] with (win_A(c) - win_{A-l0}(c)) mod 2^min(l0,w) in {0,1}"""
    N, w = P.N, P.w
    A = N - k; c = int(P.c[k]); hi = P.hi[k]
    u = win(c, A, w)
    out = []
    for l0 in range(1, hi):
        m = min(l0, w)
        D = (u - win(c, A - l0, w)) % (1 << w)
        if D % (1 << m) <= 1:
            out.append(l0)
    return out

def side_candidate(P, k, l0):
    A = P.N - k; c = int(P.c[k])
    return ((c - (c << l0)) % (1 << A) << k) - 1

def make_cert(N, B, w, b, d1, e=0):
    assert w >= 3 and w - b >= 2 and b >= 1
    P = Params(N, B, w, b, d1, e)
    S, TB, JB = P.S, P.TB, P.JB
    R = 1 << b
    wv = w + e
    sh = TB + wv - b
    cap = 1 << d1
    blocks, fms = {}, {}
    for k in range(1, N):
        X, n = P.block(k)
        blocks[k] = P.slots(X, n)
        fms[k] = P.fmax(k) if k >= 2 else 0
    chunks, cur, cnt = [], [], 0
    for k in range(1, N):
        n = len(blocks[k])
        assert n <= cap
        if cnt + n > cap:
            chunks.append(cur); cur, cnt = [], 0
        cur.append(k); cnt += n
    chunks.append(cur)
    C = []
    for ch in chunks:
        allv = sorted(s for k in ch for s in blocks[k])
        pieces = [[] for _ in range(R)]
        for s in allv:
            pieces[s >> sh].append(s)
        C.append(dict(ka=ch[0], cnt=len(ch), c=int(P.c[ch[0]]), fms=[fms[k] for k in ch],
                      hits=[side_hits(P, k) for k in ch], pieces=pieces,
                      nmax=max(P.hi[k] - 1 for k in ch)))
    # overlaps: o[c][r] = prefix of pieces[c][(r+1)%R] with value < R_{r+1} + 2
    for cc in C:
        cc['over'] = []
        for r in range(R):
            r1 = (r + 1) % R
            lim = (r1 << (wv - b)) + (4 << e)
            cc['over'].append([s for s in cc['pieces'][r1] if (s >> TB) < lim])
    Bk = []
    for r in range(R):
        Y = [s for cc in C for s in cc['pieces'][r]] + [s for cc in C for s in cc['over'][r]]
        if r == R - 1:
            Y = [s ^ (1 << (wv - 1 + TB)) for s in Y]
        Y.sort()
        vh = [s >> (TB + e) for s in Y]
        T = 0
        while T + 1 < len(Y) and any(vh[i + T + 1] - vh[i] <= 3 for i in range(len(Y) - T - 1)):
            T += 1
        rel = []
        for t in range(1, T + 1):
            lst = []
            for i in range(len(Y) - t):
                if vh[i + t] - vh[i] > 3: continue
                if pair_relevant(P, Y[i], Y[i + t]):
                    lst.append(i)
            rel.append(lst)
        Bk.append(dict(T=T, rel=rel, cnt=len(Y)))
    return P, C, Bk

def decode(P, s):
    j1 = s & ((1 << P.JB) - 1)
    k = (s >> P.JB) & ((1 << P.KB) - 1)
    v = (s >> P.TB) & ((1 << P.wv) - 1)
    return v, k, j1

def kind(P, k, j1):
    t = j1 + k
    if t >= P.N + P.w: return 'q'
    if t < P.N + P.w - 1: return 'f'
    return 'r'

def small_q(P, k, j1):
    """query with l0 <= e (only the top w bits of its wide value are usable)"""
    return j1 + k < P.N + P.w + P.e

def pair_relevant(P, lo, hi_):
    """lo <= hi_ sorted slots; d = wide difference, D = difference of the top w bits"""
    v0, k0, j0 = decode(P, lo); v1, k1, j1 = decode(P, hi_)
    d = v1 - v0
    D = (v1 >> P.e) - (v0 >> P.e)
    t0, t1 = kind(P, k0, j0), kind(P, k1, j1)
    if t0 == 'q' and t1 == 'f' and k1 > k0:
        return D <= 2 if small_q(P, k0, j0) else d <= 1
    if t0 == 'f' and t1 == 'q' and k0 > k1:
        return D <= 3 if small_q(P, k1, j1) else d <= 2
    return False

def pair_test(P, lo, hi_):
    """exact test of a relevant pair; returns candidate n or None"""
    N, w = P.N, P.w
    v0, k0, j0 = decode(P, lo); v1, k1, j1 = decode(P, hi_)
    if kind(P, k0, j0) == 'q':
        kq, jq, kf, jf = k0, j0, k1, j1
    else:
        kq, jq, kf, jf = k1, j1, k0, j0
    A0 = N - kq
    l0 = jq - w - (A0 - 1)
    l1 = N - kf - 1 + w - jf
    kk1 = kf - kq
    c0, cK = int(P.c[kq]), int(P.c[kf])
    m = 1 << (A0 - 1 + w)
    X = ((c0 >> l0) + m - c0 % m) % m
    Yv = (cK * ((1 << l1) - 1)) % m
    ahat = (X + m - (Yv << kk1) % m) % m
    if ahat >= 1 << max(A0 - l0, 0):
        return None
    a = c0 % (1 << l0) + (ahat << l0)
    if (a << kq) > (1 << N):
        return None
    return (a << kq) - 1

def check(N, B, w, b, d1, e=0, verbose=False):
    """mirror of the full kernel check; returns (ok, tested candidate set, stats)"""
    P, C, Bk = make_cert(N, B, w, b, d1, e)
    R = 1 << b
    cands = set()
    st = dict(chunks=len(C), E=sum(len(p) for cc in C for p in cc['pieces']), side=0, rel=0, exact_cand=0,
              Tmax=max(x['T'] for x in Bk))
    ok = rise3((1 << N) - 1) <= B
    cands.add((1 << N) - 1)
    for cc in C:
        for i, k in enumerate(range(cc['ka'], cc['ka'] + cc['cnt'])):
            for l0 in cc['hits'][i]:
                n = side_candidate(P, k, l0)
                st['side'] += 1
                cands.add(n)
                ok = ok and rise3(n) <= B
    for r in range(R):
        Y = [s for cc in C for s in cc['pieces'][r]] + [s for cc in C for s in cc['over'][r]]
        if r == R - 1:
            Y = [s ^ (1 << (P.wv - 1 + P.TB)) for s in Y]
        Y.sort()
        for t, lst in enumerate(Bk[r]['rel'], start=1):
            for i in lst:
                st['rel'] += 1
                n = pair_test(P, Y[i], Y[i + t])
                if n is not None:
                    st['exact_cand'] += 1
                    cands.add(n)
                    ok = ok and rise3(n) <= B
    return ok, cands, st

if __name__ == '__main__':
    N, B = int(sys.argv[1]), int(sys.argv[2])
    w = int(sys.argv[3]) if len(sys.argv) > 3 else B + 3 - N
    b = int(sys.argv[4]) if len(sys.argv) > 4 else 8
    d1 = int(sys.argv[5]) if len(sys.argv) > 5 else 16
    e = int(sys.argv[6]) if len(sys.argv) > 6 else 0
    t = time.time()
    ok, cands, st = check(N, B, w, b, d1, e)
    print(N, B, w, 'ok' if ok else 'VIOLATION', st, round(time.time() - t, 2), 's')
