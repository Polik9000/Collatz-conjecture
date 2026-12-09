"""Exact Python mirror of lean/MCycles/Join3.lean (the packed-join three-rise checker) and the generator
of its certificates. Mirrors every kernel computation so that the Lean `decide +kernel` checks pass."""
import sys, time
import os
# Marshall's exact Python mirror of his Lean three-rise checker (Apache-2.0), from the pinned dependency
MR = os.environ.get('MARSHALL', os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '.lake', 'packages', 'collatz'))
sys.path.insert(0, os.path.join(MR, 'research', 'scripts', 'mcycle105'))
import threerise_mirror as TM

def low_scan(x, f, s):
    for _ in range(f):
        if (x >> s) & 1: return s
        s += 1
    return s

def bL(N, w, K): return max(0, N + w - 1 - K)
def tri(m): return m * (m + 1) // 2
def fB(N, w, K): return max(0, tri(bL(N, w, 2)) - tri(bL(N, w, K)))
def nsub(a, b): return a - b if a >= b else 0

def yf(N, w, c, K, l1):
    return ((c * (2**l1 - 1)) % 2**bL(N, w, K) >> nsub(nsub(N, K), 1)) % 2**w

def hq(w, A, c0, l0):
    M = 2**(nsub(A, 1) + w)
    return ((((M + (c0 >> l0) % M) - c0 % M) % M) >> nsub(A, 1)) % 2**w

def params(N, B, E1=16, w=None):
    W = TM.Wof(N, B, E1)
    i3 = (2**(W + 1) + 1) // 3
    if w is None: w = B + 3 - N
    return W, i3, w

def build_ys(N, w, W, i3):
    """packed fields, K = 2..N-1, l1 = 1..bL(K), low field first; also the c_K table."""
    f = w + 1
    parts = []; pos = 0
    c = 1; cs = [1]
    for K in range(1, N + 1):
        c = c * i3 % 2**W; cs.append(c)
    YS = 0
    fields = []
    for K in range(2, N):
        assert pos == fB(N, w, K)
        c = cs[K]
        for l1 in range(1, bL(N, w, K) + 1):
            fields.append(yf(N, w, c, K, l1))
        pos += bL(N, w, K)
    assert pos == fB(N, w, N)
    # pack
    YS = int(''.join(format(v, '0%db' % f) for v in reversed(fields)) or '0', 2)
    CS = 0
    for K in range(N, -1, -1):
        CS = (CS << W) | cs[K]
    return YS, CS, cs, fields

def gen(N, B, E1=16, w=None, mirror_z=False, stats=None, run_tok=True):
    """returns (YS, CS, per-k0 list of (c0, [ks per l0], hi)) and checks everything the kernel checks."""
    W, i3, w = params(N, B, E1, w)
    f = w + 1
    assert 1 <= w and w + N <= B + 3
    YS, CS, cs, fields = build_ys(N, w, W, i3)
    # index: field value -> list of K
    idx = {}
    for K in range(2, N):
        base = fB(N, w, K)
        for j in range(bL(N, w, K)):
            idx.setdefault(fields[base + j], set()).add(K)
    W2 = 2**W
    st = stats if stats is not None else {}
    for k in ('queries', 'listed', 'tok', 'dismissed', 'k1loop'): st.setdefault(k, 0)
    out = {}
    for k0 in range(1, N):
        A = N - k0
        c0 = cs[k0]
        t0 = low_scan(c0 >> A, W, 0)
        assert ((c0 >> A) >> t0) & 1 == 1
        hi = A + t0 + 1          # kTail3: bit hi-1 of c0 set, hi >= A+1
        s0 = fB(N, w, k0 + 1); n = fB(N, w, N) - s0
        if mirror_z:
            Y = YS >> (f * s0)
            O = (2**(f * n) - 1) // (2**f - 1)
            G = 2**w * O
            assert Y < 2**(f * n) and Y & G == 0
        certs = []
        for l0 in range(1, hi):
            st['queries'] += 1
            x = c0 * (W2 + 1 - 2**l0) % W2
            t = low_scan(x >> A, W, 0)
            assert ((x >> A) >> t) & 1 == 1 and l0 <= A + t
            assert l0 + (A - 1 + w) <= W, (k0, l0)
            cap = A + t - l0
            if A <= cap:
                cnt = cap + 1 - A
                st['k1loop'] += cnt
                if run_tok:
                    assert TM.k1_loop(B, E1, W, i3, A, 2**A, W2, k0, x, l0, cnt, A, cs[N - 1]), (k0, l0)
            h = hq(w, A, c0, l0); h2 = (h + 2**w - 1) % 2**w
            ks = sorted(K for K in (idx.get(h, set()) | idx.get(h2, set())) if K > k0)
            if mirror_z:
                def z(hh):
                    return ((Y ^ (hh * O)) + (2**w - 1) * O) & G
                Z = G ^ (z(h) & z(h2))
                MS = 0
                for K in ks:
                    MS |= (2**(f * bL(N, w, K)) - 1) << (f * (fB(N, w, K) - s0))
                assert Z & MS == Z
                # and exactness: every listed block has a hit
                for K in ks:
                    blk = (2**(f * bL(N, w, K)) - 1) << (f * (fB(N, w, K) - s0))
                    assert Z & blk
            for K in ks:
                st['listed'] += 1
                if cap < K - k0:
                    st['dismissed'] += 1
                else:
                    st['tok'] += 1
                    if run_tok:
                        assert 3**K * cs[K] % W2 == 1
                        assert TM.t_ok(B, E1, W, A, 2**A, W2, k0, x, l0, K - k0, cs[K]), (k0, l0, K)
            certs.append(ks)
        out[k0] = (c0, certs, hi)
    # k0 = N: Marshall's rangeOK3 for [N, N+1)
    if run_tok:
        assert TM.k_ok(N, B, E1, W, i3, N, cs[N])
    return dict(W=W, i3=i3, w=w, YS=YS, CS=CS, cs=cs, out=out, nfields=len(fields))

if __name__ == '__main__':
    N, B = int(sys.argv[1]), int(sys.argv[2])
    mz = len(sys.argv) > 3 and sys.argv[3] == 'z'
    t = time.time(); st = {}
    r = gen(N, B, mirror_z=mz, stats=st)
    print(N, B, 'ok', round(time.time() - t, 1), 's', st, 'fields', r['nfields'], 'YS bits', r['YS'].bit_length())
