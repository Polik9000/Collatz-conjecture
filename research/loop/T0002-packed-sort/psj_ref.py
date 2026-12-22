"""T0002 reference (unpacked) model of the sliding-window sort join for three-rise bounds.

Statement checked (Marshall's ThreeRise.AllTriples N B): for every odd n < 2^N, the first three rises
k0 + k1 + k2 of n <= B (rise = maximal run of odd steps of T(n) = (3n+1)/2 | n/2).
Equivalently n + 1 = 2^k0 * a with a odd, a <= 2^(N-k0).

Sliding-window reformulation (proof in NOTES.md):
  c_k = 3^(-k) mod 2^W,  win_j(c) = floor(c / 2^j) mod 2^w  (j < 0: (c << -j) mod 2^w),
  ref_k = win_{N-k-1}(c_k),
  query (k0, l0), 1 <= l0 <= A-1 (A = N-k0):   q = win_{N-k0-1+l0}(c_k0) - ref_k0  (mod 2^w)
  field (K, l1),  1 <= l1 <= L = N+w-1-K:       f = win_{N-K-1-l1}(c_K) - ref_K    (mod 2^w)
A violation with 1 <= k1 = K-k0 <= A-1 forces (f - q) mod 2^w in {0, 1, -1, -2}.
"""
import sys, time

def v2(x):
    return (x & -x).bit_length() - 1

def rises(n, r=3):
    """lengths of the first r rises of odd n (n >= 1)"""
    out = []
    for i in range(r):
        k = v2(n + 1)
        out.append(k)
        if i == r - 1:
            break
        m = ((n + 1) >> k) * 3**k - 1
        if m == 0:
            # n = 2^k - 1 ... -> 3^k - 1 > 0 always; m == 0 impossible for n>=1
            raise ValueError
        n = m >> v2(m)
    return out

def b3_brute(N):
    best, arg = 0, None
    for n in range(1, 2**N, 2):
        s = sum(rises(n))
        if s > best:
            best, arg = s, n
    return best, arg

def win(c, j, w):
    return ((c >> j) if j >= 0 else (c << -j)) % (1 << w)

class Setup:
    def __init__(self, N, B, w=None):
        self.N, self.B = N, B
        self.w = w if w is not None else B + 3 - N
        assert 1 <= self.w <= B + 3 - N, "window must satisfy 1 <= w <= B+3-N"
        self.W = 2 * N + self.w + 8
        M = 1 << self.W
        i3 = pow(3, -1, M)
        self.c = [1]
        for k in range(1, N + 1):
            self.c.append(self.c[-1] * i3 % M)
        self.M = M

    def ref(self, k):
        return win(self.c[k], self.N - k - 1, self.w)

    def entries(self):
        """yield (value, type, k, l) ; type 0 = query (k0,l0), 1 = field (K,l1)"""
        N, w = self.N, self.w
        mask = (1 << w) - 1
        for k in range(1, N):
            c, r = self.c[k], self.ref(k)
            A = N - k
            for l0 in range(1, A):
                yield ((win(c, N - k - 1 + l0, w) - r) & mask, 0, k, l0)
            if k >= 2:
                for l1 in range(1, N + w - 1 - k + 1):
                    yield ((win(c, N - k - 1 - l1, w) - r) & mask, 1, k, l1)

    def candidate_a(self, k0, l0, K, l1):
        """the unique a a violation with these parameters could have (Lemma R), or None"""
        N, w = self.N, self.w
        A = N - k0; P = A - 1; k1 = K - k0
        L = N + w - 1 - K
        l1e = min(l1, L)
        c0, c = self.c[k0], self.c[K]
        m = 1 << (P + w)
        X = ((c0 >> l0) - c0) % m
        Y = (c * ((1 << l1e) - 1)) % m
        ahat = (X - (Y << k1)) % m
        if ahat >= 1 << max(A - l0, 0):
            return None
        return (c0 % (1 << l0)) + (ahat << l0)

    def exact(self, a, k0):
        """rise sum of n = 2^k0 a - 1 if it is a legal start, else None"""
        N = self.N
        if a <= 0 or a % 2 == 0 or (a << k0) > (1 << N):
            return None
        return sum(rises((a << k0) - 1))

def check(N, B, w=None, verbose=False):
    """returns (ok, max_seen, stats). ok = no violation of B found by the method."""
    S = Setup(N, B, w)
    w = S.w; mask = (1 << w) - 1
    st = dict(Q=0, F=0, clusters=0, cl_entries=0, pairs=0, exact=0, side=0)
    best = 0
    found = set()
    def test(a, k0):
        nonlocal best
        st['exact'] += 1
        s = S.exact(a, k0)
        if s is not None:
            best = max(best, s)
            if s > B:
                found.add((a << k0) - 1)
    # side branches: k0 = N (a = 1); l0 >= A (a = c0 mod 2^A); k1 >= A (a = x mod 2^A, x = c0 - 2^l0 c0)
    test(1, N)
    for k0 in range(1, N):
        A = N - k0
        c0 = S.c[k0]
        test(c0 % (1 << A), k0)
        for l0 in range(1, A):
            x = (c0 - (c0 << l0)) % S.M
            # k1 >= A needs bits [A, A+l0) of x zero (then a = x mod 2^A)
            if (x >> A) % (1 << l0) == 0:
                st['side'] += 1
                test(x % (1 << A), k0)
    ents = sorted(S.entries())
    st['Q'] = sum(1 for e in ents if e[1] == 0); st['F'] = len(ents) - st['Q']
    # clusters: maximal runs with consecutive differences <= 2 (cyclic: also join last..first)
    n = len(ents)
    cuts = [i for i in range(n) if (ents[(i + 1) % n][0] - ents[i][0]) % (1 << w) > 2]
    # build clusters cyclically
    if not cuts:
        groups = [ents]
    else:
        groups = []
        for t in range(len(cuts)):
            s, e = cuts[t - 1] + 1, cuts[t]
            g = [ents[i % n] for i in range(s, e + 1 + (n if s > e else 0))] if s <= e + (n if s > e else 0) else []
            if t == 0:
                s = cuts[-1] + 1
                g = [ents[i % n] for i in range(s, cuts[0] + 1 + n)] if s > cuts[0] else [ents[i] for i in range(s, cuts[0] + 1)]
            groups.append(g)
    for g in groups:
        if len(g) < 2:
            continue
        qs = [e for e in g if e[1] == 0]; fs = [e for e in g if e[1] == 1]
        if not qs or not fs:
            continue
        st['clusters'] += 1; st['cl_entries'] += len(g)
        for (qv, _, k0, l0) in qs:
            for (fv, _, K, l1) in fs:
                if K > k0 and (fv - qv) % (1 << w) in (0, 1, mask, mask - 1):
                    st['pairs'] += 1
                    a = S.candidate_a(k0, l0, K, l1)
                    if a is not None:
                        test(a, k0)
    st['found'] = found
    return best <= B, best, st

if __name__ == '__main__':
    N, B = int(sys.argv[1]), int(sys.argv[2])
    w = int(sys.argv[3]) if len(sys.argv) > 3 else None
    t = time.time()
    ok, best, st = check(N, B, w)
    print(N, B, 'ok' if ok else 'VIOLATION', 'max_found', best, st, round(time.time() - t, 2), 's')
