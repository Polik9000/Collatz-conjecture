"""T0002: PES = packed external sort join for three-rise bounds. Exact Python mirror of the packed
(big-number) computations planned for the Lean kernel, plus the certificate generator.

Slot layout (S bits): [guard | value (w) | tag (TB)], tag = k << JB | (j + w), sorted as integers.
Entry (k, j): value = (win_j(c_k) - win_{N-k-1}(c_k)) mod 2^w, win_j(c) = bits [j, j+w) of c * 2^w >> w.
  j in [N-k, N-k-2+hi(k)]  : query (k0 = k, l0 = j-(N-k-1))
  j in [-w, N-k-2], k >= 2 : field (K = k, l1 = (N-k-1)-j)
See NOTES.md for the window lemma (violation => |f - q| <= 2 cyclically).
"""
import sys, time
import gmpy2
from gmpy2 import mpz

def ones(S, n):            # sum_{i<n} 2^(S i)
    return (mpz(1) << (S * n)) - 1 if S == 1 else ((mpz(1) << (S * n)) - 1) // ((mpz(1) << S) - 1)

def low_scan(x):           # index of lowest set bit (x > 0)
    return gmpy2.bit_scan1(mpz(x))

class Params:
    def __init__(self, N, B, w, b=8, cb=16, e=0):
        assert 1 <= w <= B + 3 - N
        self.N, self.B, self.w, self.b, self.cb = N, B, w, b, cb
        self.e, self.wv = e, w + e          # slot values are (w+e)-bit windows shifted down by e
        self.W = 2 * N + w + 80
        M = mpz(1) << self.W
        i3 = gmpy2.invert(mpz(3), M)
        self.i3 = i3
        c = [mpz(1)]
        for k in range(1, N + 1):
            c.append(c[-1] * i3 % M)
        self.c = c
        self.KB = (N + 1).bit_length()
        self.JB = (3 * N + 2 * w + 2).bit_length()
        self.TB = self.KB + self.JB
        self.S = 1 + w + e + self.TB
        self.hi = [0] * (N + 1)
        for k in range(1, N):
            A = N - k
            t0 = low_scan(c[k] >> A)
            self.hi[k] = A + t0 + 1
            assert A - 1 + self.hi[k] - 1 + w < self.W - 8, (k, t0)

    def field_keep(self, K, l1):
        """size filter (Lemma S): a violation with field (K, l1) needs
        3^K 2^(N-1) + 2*3^(K-1) + 2^(K+l1) >= 2^(B+1+l1)"""
        N, B = self.N, self.B
        return 3**K * 2**(N - 1) + 2 * 3**(K - 1) + 2**(K + l1) >= 2**(B + 1 + l1)

    def fmax(self, K):
        """largest l1 kept for block K (fields are l1 = 1..fmax), 0 if none"""
        L = self.N + self.w - 1 - K
        lo, hi = 0, L                      # keep is monotone decreasing in l1
        while lo < hi:
            mid = (lo + hi + 1) // 2
            if self.field_keep(K, mid): lo = mid
            else: hi = mid - 1
        return lo

    # ---- packed per-k block (mirror of the kernel computation) ----
    def spread(self, x, m):
        """bit t of x (t < m) -> bit t*S"""
        S = self.S
        R = max(1, (m - 1).bit_length())
        x = mpz(x) % (mpz(1) << m)
        for r in range(R - 1, -1, -1):
            # positions before round: P_{r+1}(t) = (t - t mod 2^{r+1}) S + t mod 2^{r+1}
            blk = (1 << (r + 1)) * S
            nblk = (m >> (r + 1)) + 1
            M = (((mpz(1) << (1 << (r + 1))) - (mpz(1) << (1 << r)))) * ones(blk, nblk)
            hi_ = x & M
            x = (x ^ hi_) | (hi_ << ((1 << r) * (S - 1)))
        return x

    def windows(self, x, n):
        """slot i (i < n) = bits [i, i+wv) of x, stride S"""
        S, w = self.S, self.wv
        m = n + w - 1
        cc = mpz(x) % (mpz(1) << m)
        sp = self.spread(cc, m)
        comb = ones(S - 1, w)
        X = (sp * comb) >> ((w - 1) * (S - 1))
        return X % (mpz(1) << (n * S))

    def block(self, k):
        """packed entries of k: fields l1 = fmax..1 (j = N-k-1-l1), ref removed, queries l0 = 1..hi-1"""
        N, w, S, TB, wv = self.N, self.w, self.S, self.TB, self.wv
        A = N - k
        hi = self.hi[k]
        fm = self.fmax(k) if k >= 2 else 0
        jlo = A - 1 - fm
        n = fm + hi                                  # windows j = jlo .. A+hi-2
        x = ((mpz(self.c[k]) << wv) >> (jlo + w))          # windows at positions j - e
        Wn = self.windows(x, n)
        ref = ((mpz(self.c[k]) << wv) >> (A - 1 + w)) % (1 << wv)
        O = ones(S, n)
        V = (Wn + ((1 << wv) - ref) * O) & (((1 << wv) - 1) * O)
        ramp = sum(mpz(i) << (i * S) for i in range(n))      # kernel: closed form
        X = (V << TB) | (((mpz((k << self.JB) + jlo + w)) * O) + ramp)
        r0 = fm                                      # ref slot
        low = X % (mpz(1) << (r0 * S))
        high = X >> ((r0 + 1) * S)
        return low | (high << (r0 * S)), n - 1

    # ---- slot helpers ----
    def slots(self, X, n):
        S = self.S
        m = (1 << S) - 1
        return [int((X >> (i * S)) & m) for i in range(n)]

    def decode(self, s):
        TB, JB, w = self.TB, self.JB, self.wv
        v = s >> TB
        tag = s & ((1 << TB) - 1)
        k = tag >> JB
        j = (tag & ((1 << JB) - 1)) - w
        return v, k, j

def build(P):
    """canonical entries per k as slot ints; checks the packed mirror against a direct formula"""
    N, w = P.N, P.w
    out = {}
    for k in range(1, N):
        X, n = P.block(k)
        sl = P.slots(X, n)
        # direct check
        A = N - k
        e, wv = P.e, P.wv
        def winv(j):
            return int(((P.c[k] << wv) >> (j + wv)) % (1 << wv))
        ref = winv(A - 1 - e)
        direct = []
        fm = P.fmax(k) if k >= 2 else 0
        js = list(range(A - 1 - fm, A - 1)) + list(range(A, A + P.hi[k] - 1))
        for j in js:
            v = (winv(j - e) - ref) % (1 << wv)
            direct.append((v << P.TB) | (k << P.JB) | (j + w))
        assert sl == direct, k
        out[k] = sl
    return out

def exact_test(P, k0, l0, K, l1):
    """Lemma R: the unique a; returns rise sum or None"""
    N, w = P.N, P.w
    A = N - k0; Pp = A - 1; k1 = K - k0
    L = N + w - 1 - K
    l1e = min(l1, L)
    c0, c = int(P.c[k0]), int(P.c[K])
    m = 1 << (Pp + w)
    X = ((c0 >> l0) - c0) % m
    Y = (c * ((1 << l1e) - 1)) % m
    ahat = (X - (Y << k1)) % m
    if ahat >= 1 << max(A - l0, 0):
        return None
    a = (c0 % (1 << l0)) + (ahat << l0)
    if a % 2 == 0 or (a << k0) > (1 << N):
        return None
    from psj_ref import rises
    return sum(rises((a << k0) - 1))

def run(N, B, w=None, b=8, cb=16, verbose=True):
    if w is None: w = B + 3 - N
    t = time.time()
    P = Params(N, B, w, b, cb)
    ent = build(P)
    tb = time.time() - t
    # chunks: consecutive k with total <= 2^cb
    cap = 1 << cb
    chunks, cur, cnt = [], [], 0
    for k in range(1, N):
        n = len(ent[k])
        assert n <= cap
        if cnt + n > cap:
            chunks.append(cur); cur, cnt = [], 0
        cur.append(k); cnt += n
    chunks.append(cur)
    R = 1 << b
    shift = P.TB + (w - b)
    buckets = [[] for _ in range(R)]
    sbcount = 0
    for ch in chunks:
        allv = sorted(s for k in ch for s in ent[k])
        for s in allv:
            buckets[s >> shift].append(s)
        sbcount += R
    # pass 2: clusters (cyclic in value, across buckets handled by flattening in order)
    flat = [s for bk in buckets for s in sorted(bk)]
    E = len(flat)
    vals = [s >> P.TB for s in flat]
    mask = (1 << w) - 1
    best, viol, ncl, npairs, ntest = 0, [], 0, 0, 0
    # find maximal runs with cyclic gaps <= 2
    gaps = [(vals[(i + 1) % E] - vals[i]) % (1 << w) for i in range(E)]
    start = next(((i + 1) % E for i in range(E) if gaps[i] > 2), 0)
    i = start; seen = 0
    while seen < E:
        run_ = [i]
        while gaps[i] <= 2 and seen + len(run_) < E:
            i = (i + 1) % E; run_.append(i)
        seen += len(run_)
        i = (i + 1) % E
        if len(run_) > 1:
            ncl += 1
            ds = [P.decode(flat[t]) for t in run_]
            for (vq, kq, jq) in ds:
                if jq < N - kq:  # not a query
                    continue
                l0 = jq - (N - kq - 1)
                for (vf, kf, jf) in ds:
                    if jf >= N - kf - 1 or kf <= kq:
                        continue
                    if (vf - vq) % (1 << w) not in (0, 1, mask, mask - 1):
                        continue
                    npairs += 1
                    l1 = (N - kf - 1) - jf
                    s = exact_test(P, kq, l0, kf, l1)
                    ntest += 1
                    if s is not None:
                        best = max(best, s)
                        if s > B: viol.append((kq, l0, kf, l1, s))
    st = dict(E=E, S=P.S, TB=P.TB, chunks=len(chunks), clusters=ncl, pairs=npairs, tests=ntest,
              build_s=round(tb, 2), total_s=round(time.time() - t, 2))
    return best, viol, st, P

if __name__ == '__main__':
    N, B = int(sys.argv[1]), int(sys.argv[2])
    w = int(sys.argv[3]) if len(sys.argv) > 3 else None
    best, viol, st, P = run(N, B, w)
    print(N, B, 'join-branch violations:', len(viol), 'max', best, st)
