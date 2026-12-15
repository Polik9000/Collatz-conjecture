"""Phase 5.45 prototype: a sort-merge join (SMJ) for the three-rise filter of lean/MCycles/Join3.lean,
with an untrusted sorted index that is validated by a counting (pigeonhole) argument, and the
adaptive-width variant of the field window ("wext > 0").

Standard library only.  Nothing here is Lean; every time printed by this file is Python time.

Notation as in Join3.lean / docs/phase5.42-report.md:
  w0 = B + 3 - N (the Join3 window), wmax = w0 + wext, W the 2-adic precision,
  c_K = 3^(-K) mod 2^W, A = N - k0, P = A - 1.
  Field of (K, l1), 2 <= K <= N-1, 1 <= l1 <= Lmax(K) = N + wmax - 1 - K:
      width wd(l1) = min(w0 + l1 - 1, wmax), value yf(N, wd, c_K, K, l1)
      (for wext = 0 this is exactly Join3's field set; the entry l1 = Lmax stands for all l1 >= Lmax).
  Query (k0, l0), 1 <= k0 <= N-1, 1 <= l0 < hi(k0) = A + lowScan(c0 >> A) + 1:
      key h = hq(wmax, A, c0, l0), targets g0 = h, g1 = h - 1 mod 2^wmax.
  A field (K, l1) with K > k0 *matches* the query iff yf == g (mod 2^wd(l1)) for g in {g0, g1}.
  (wext = 0: the Join3 test "field in {h, h - 1 mod 2^w}".)

Certificate objects (all untrusted, produced by `build_*`, checked by `validate_*`):
  S  : list of field entries (cls, rv, K, l1, c), cls = wd - w0, rv = bit-reversal of the value on wd bits,
       c = claimed c_K; sorted strictly by (cls, rv, K, l1).
  R2 : list of target entries (rg, k0, l0, b, c0), b in {0, 1} selects g0 / g1, rg = bit-reversal of g_b
       on wmax bits, c0 = claimed c_k0; sorted strictly by (rg, k0, l0, b).
Bit reversal makes "equal modulo 2^wd" a prefix relation, so one order of R2 serves every width class.
"""
import random
import sys
import time

if not __debug__:
    raise SystemExit("run without -O: the checks are assert statements")


# ------------------------------------------------------------------ arithmetic of Join3.lean
def v2(x):
    return (x & -x).bit_length() - 1


def low_scan(x, f, s):
    for _ in range(f):
        if (x >> s) & 1:
            return s
        s += 1
    return s


def yf(N, w, c, K, l1):
    L = N + w - 1 - K
    return ((c * (2 ** l1 - 1)) % 2 ** L >> (N - K - 1)) % 2 ** w


def hq(w, A, c0, l0):
    M = 2 ** (A - 1 + w)
    return ((((M + (c0 >> l0) % M) - c0 % M) % M) >> (A - 1)) % 2 ** w


def rev(x, n):
    """bit reversal of x on n bits"""
    return int(format(x, "0%db" % n)[::-1], 2) if n else 0


class Params:
    def __init__(self, N, B, wext=0, W=None):
        """W = None: a generous precision.  An explicit W may be too small for some query; then
        validate_R2 rejects the certificate ("R2: precision W"), so a small W costs completeness, never
        soundness.  w0 >= 1 is a hypothesis of the method (Join3's chunkOK checks 1 <= w as well)."""
        self.N, self.B, self.wext = N, B, wext
        self.w0 = B + 3 - N
        assert self.w0 >= 1 and wext >= 0 and N >= 3
        self.wmax = self.w0 + wext
        self.W = 2 * N + 2 * self.wmax + 64 if W is None else W
        self.MW = 2 ** self.W
        self.i3 = pow(3, -1, self.MW)
        cs = [1]
        for _ in range(N):
            cs.append(cs[-1] * self.i3 % self.MW)
        self.cs = cs

    def Lmax(self, K):
        return self.N + self.wmax - 1 - K

    def wd(self, l1):
        return min(self.w0 + l1 - 1, self.wmax)

    def nfields(self):
        """closed form of the field domain size: sum_{K=2}^{N-1} Lmax(K)"""
        m = self.Lmax(2)
        n = self.Lmax(self.N - 1) - 1
        return m * (m + 1) // 2 - n * (n + 1) // 2

    def hi(self, k0, c0):
        A = self.N - k0
        return A + low_scan(c0 >> A, self.W, 0) + 1

    def targets(self, k0, c0, l0):
        h = hq(self.wmax, self.N - k0, c0, l0)
        return h, (h + 2 ** self.wmax - 1) % 2 ** self.wmax

    def cap(self, k0, c0, l0):
        A = self.N - k0
        x = c0 * (self.MW + 1 - 2 ** l0) % self.MW
        return A + low_scan(x >> A, self.W, 0) - l0


# ------------------------------------------------------------------ untrusted generator
def build_S(p):
    S = []
    for K in range(2, p.N):
        c = p.cs[K]
        for l1 in range(1, p.Lmax(K) + 1):
            wd = p.wd(l1)
            S.append((wd - p.w0, rev(yf(p.N, wd, c, K, l1), wd), K, l1, c))
    S.sort()
    return S


def build_R2(p):
    R = []
    for k0 in range(1, p.N):
        c0 = p.cs[k0]
        for l0 in range(1, p.hi(k0, c0)):
            for b, g in enumerate(p.targets(k0, c0, l0)):
                R.append((rev(g, p.wmax), k0, l0, b, c0))
    R.sort()
    return R


# ------------------------------------------------------------------ validation (the kernel's part)
class Reject(Exception):
    pass


def need(cond, why):
    if not cond:
        raise Reject(why)


def validate_S(p, S, checks=("count", "order", "entry")):
    """V1 count, V2 strict order, V3 each entry in the domain and correct.  `checks` is only for the
    ablation tests; the real validator runs all three."""
    N, W, MW = p.N, p.W, p.MW
    p3 = [pow(3, K, MW) for K in range(N + 1)]  # the kernel computes 3^K with one GMP op per entry
    if "count" in checks:
        need(len(S) == p.nfields(), "S: count")
    prev = None
    for e in S:
        need(len(e) == 5, "S: shape")
        cls, rv, K, l1, c = e
        if "order" in checks:
            need(prev is None or prev < (cls, rv, K, l1), "S: not strictly sorted")
            prev = (cls, rv, K, l1)
        if "entry" in checks:
            need(2 <= K <= N - 1, "S: K out of range")
            need(1 <= l1 <= p.Lmax(K), "S: l1 out of range")
            wd = p.wd(l1)
            need(cls == wd - p.w0, "S: width class")
            need(0 <= c < MW and p3[K] * c % MW == 1, "S: c_K")
            need(rv == rev(yf(N, wd, c, K, l1), wd), "S: field value")
    return True


def validate_R2(p, R, checks=("count", "order", "entry")):
    N, MW = p.N, p.MW
    p3 = [pow(3, k, MW) for k in range(N + 1)]
    if "count" in checks:
        # O(N) streaming pass: hi(k0) from c_k0 = c_{k0-1} * i3
        tot, c = 0, 1
        need(3 * p.i3 % MW == 1, "i3")
        for k0 in range(1, N):
            c = c * p.i3 % MW
            tot += p.hi(k0, c) - 1
        need(len(R) == 2 * tot, "R2: count")
    prev = None
    for e in R:
        need(len(e) == 5, "R2: shape")
        rg, k0, l0, b, c0 = e
        if "order" in checks:
            need(prev is None or prev < (rg, k0, l0, b), "R2: not strictly sorted")
            prev = (rg, k0, l0, b)
        if "entry" in checks:
            need(1 <= k0 <= N - 1, "R2: k0 out of range")
            need(0 <= c0 < MW and p3[k0] * c0 % MW == 1, "R2: c0")
            need(1 <= l0 < p.hi(k0, c0), "R2: l0 out of range")
            need(l0 + (N - k0 - 1) + p.wmax <= p.W, "R2: precision W")
            need(b in (0, 1), "R2: b")
            need(rg == rev(p.targets(k0, c0, l0)[b], p.wmax), "R2: target value")
    return True


def merge_join(p, S, R, stats=None):
    """Two-pointer merge, one pass over R per width class.  Returns the matched field-level pairs
    {(k0, l0, K, l1)}.  `steps` counts list steps (elements consumed + pairs looked at)."""
    out = set()
    steps = raw = 0
    for cls in range(p.wext + 1):
        wd = p.w0 + cls
        Sj = [e for e in S if e[0] == cls]          # S is sorted by cls first: a contiguous run
        sh = p.wmax - wd
        i = j = 0
        while i < len(R) and j < len(Sj):
            kr = R[i][0] >> sh
            ks = Sj[j][1]
            if kr < ks:
                i += 1; steps += 1
            elif ks < kr:
                j += 1; steps += 1
            else:
                i2 = i
                while i2 < len(R) and R[i2][0] >> sh == kr:
                    i2 += 1
                j2 = j
                while j2 < len(Sj) and Sj[j2][1] == ks:
                    j2 += 1
                steps += (i2 - i) + (j2 - j)
                for r in R[i:i2]:
                    for s in Sj[j:j2]:
                        raw += 1
                        if s[2] > r[1]:
                            out.add((r[1], r[2], s[2], s[3]))
                i, j = i2, j2
        steps += (len(R) - i) + (len(Sj) - j)
    if stats is not None:
        stats.update(merge_steps=steps, raw_pairs=raw, pairs=len(out))
    return out


def triples(p, pairs):
    """(k0, l0, K) listed; split into tOK and dismissed by Join3's cap rule"""
    T = {(k0, l0, K) for (k0, l0, K, _) in pairs}
    tok = sum(1 for (k0, l0, K) in T if K - k0 <= p.cap(k0, p.cs[k0], l0))
    return T, tok, len(T) - tok


# ------------------------------------------------------------------ oracles (independent code paths)
def oracle_naive(p):
    """O(Q * F) nested loop straight from the definitions (small N only)."""
    out = set()
    fields = [(K, l1, p.wd(l1), yf(p.N, p.wd(l1), p.cs[K], K, l1))
              for K in range(2, p.N) for l1 in range(1, p.Lmax(K) + 1)]
    for k0 in range(1, p.N):
        c0 = p.cs[k0]
        for l0 in range(1, p.hi(k0, c0)):
            gs = p.targets(k0, c0, l0)
            for K, l1, wd, v in fields:
                if K > k0 and any((v - g) % 2 ** wd == 0 for g in gs):
                    out.add((k0, l0, K, l1))
    return out


def oracle_packed(p, stats=None):
    """Join3's bit-parallel scan (zOf of Join3.lean) for wext = 0: listed triples (k0, l0, K).
    Also counts the scanned fields (Join3's `cost`)."""
    assert p.wext == 0
    N, w = p.N, p.w0
    f = w + 1
    blocks = []                                    # (K, start, length), K = 2..N-1, low fields first
    vals = []
    for K in range(2, N):
        blocks.append((K, len(vals), p.Lmax(K)))
        vals += [yf(N, w, p.cs[K], K, l1) for l1 in range(1, p.Lmax(K) + 1)]
    YS = int("".join(format(v, "0%db" % f) for v in reversed(vals)) or "0", 2)
    out = set()
    scanned = 0
    for k0 in range(1, N):
        c0 = p.cs[k0]
        s0 = sum(b[2] for b in blocks if b[0] <= k0)
        n = len(vals) - s0
        Y = YS >> (f * s0)
        O = (2 ** (f * n) - 1) // (2 ** f - 1)
        G = 2 ** w * O
        for l0 in range(1, p.hi(k0, c0)):
            h, h2 = p.targets(k0, c0, l0)
            z1 = ((Y ^ (h * O)) + (2 ** w - 1) * O) & G
            z2 = ((Y ^ (h2 * O)) + (2 ** w - 1) * O) & G
            Z = G ^ (z1 & z2)                      # guard bit set <=> field in {h, h2}
            scanned += n
            while Z:
                pos = (Z & -Z).bit_length() - 1
                i = s0 + pos // f
                K = next(b[0] for b in blocks if b[1] <= i < b[1] + b[2])
                out.add((k0, l0, K))
                Z &= Z - 1
    if stats is not None:
        stats.update(scanned=scanned)
    return out


def instances(N):
    """all (a, k0, l0, k1, l1, k2) of T(N, .) with l1, k2 >= 1, by enumeration of odd a (tiny N)"""
    for k0 in range(1, N + 1):
        A = N - k0
        for a in range(1, 2 ** A + 1, 2):
            X = 3 ** k0 * a - 1
            l0 = v2(X)
            k1max = v2(X + 2 ** l0) - l0
            for k1 in range(1, k1max + 1):
                a1 = (X + 2 ** l0) >> (l0 + k1)
                Y = 3 ** k1 * a1 - 1
                if Y == 0:
                    continue
                l1 = v2(Y)
                k2 = v2(Y + 2 ** l1) - l1
                if l1 >= 1 and k2 >= 1:          # Marshall's AllTriples: l0, k1, l1, k2 >= 1
                    yield a, k0, l0, k1, l1, k2


# ------------------------------------------------------------------ exact test of a field-level pair
def max_k2(N, k0, l0, k1, l1):
    """largest k2 over all a for fixed (k0, l0, k1, l1) (2-adic solve; same method as phase5.42/verify.py)"""
    A = N - k0
    j = l0 + k1
    r = (pow(3 ** k0, -1, 2 ** j) * (1 - 2 ** l0)) % 2 ** j
    if r % 2 == 0 or r > 2 ** A:
        return 0
    a1r = (3 ** k0 * r + 2 ** l0 - 1) >> j
    if j >= A:
        k2 = v2(3 ** k1 * a1r + 2 ** l1 - 1) - l1
        return max(k2, 0)
    e = A - j
    C = 3 ** k1 * a1r + 2 ** l1 - 1
    D = 3 ** (k0 + k1)
    t = (-C * pow(D, -1, 2 ** e)) % 2 ** e
    return max(v2(C + D * t) - l1, 0)


def l1_top(N, k0, l0, k1):
    a1max = (3 ** k0 * 2 ** (N - k0) + 2 ** l0) >> (l0 + k1)
    return (3 ** k1 * a1max).bit_length() + 1


def residual_ok(p, pairs):
    """every matched field-level pair (with k1 <= cap) has no violation: k0 + k1 + k2 <= B.
    Returns (number of exact (k0, l0, k1, l1) tests, first violation or None)."""
    n = 0
    for (k0, l0, K, l1) in sorted(pairs):
        k1 = K - k0
        if k1 >= p.N - k0 or k1 > p.cap(k0, p.cs[k0], l0):
            continue
        l1s = [l1] if l1 < p.Lmax(K) else range(l1, max(l1 + 1, l1_top(p.N, k0, l0, k1)))
        for l in l1s:
            n += 1
            if k0 + k1 + max_k2(p.N, k0, l0, k1, l) > p.B:
                return n, (k0, l0, k1, l)
    return n, None


# ------------------------------------------------------------------ second-stage exact range test
def range_test(p, k0, l0, K, l1):
    """Necessary condition, exact identity (see report, Lemma R): with P = A - 1, wd = wd(l1),
    L = N + wd - 1 - K, u = (floor(c0 / 2^l0) - c0) mod 2^(P + wd), Y' = c_K (2^min(l1, L) - 1) mod 2^L,
    a violation with these (k0, l0, k1 = K - k0, l1) forces R = (u - 2^k1 Y') mod 2^(P + wd) = floor(a / 2^l0),
    hence R < 2^max(A - l0, 0).  Returns that test (O(1) big-number operations)."""
    N = p.N
    A = N - k0
    P = A - 1
    k1 = K - k0
    wd = p.wd(l1)
    L = N + wd - 1 - K
    M = 2 ** (P + wd)
    c0, c = p.cs[k0], p.cs[K]
    u = ((c0 >> l0) - c0) % M
    Y = c * (2 ** min(l1, L) - 1) % 2 ** L
    R = (u - (Y << k1)) % M
    return R < 2 ** max(A - l0, 0)


def exact_pair(p, k0, l0, K, l1):
    """Exact decision for one matched pair that passed range_test: the only candidate is
    a = (c0 mod 2^l0) + 2^l0 R.  Returns the violating (k0, k1, k2, a) or None.  O(1) big-number operations."""
    N = p.N
    A = N - k0
    P = A - 1
    k1 = K - k0
    wd = p.wd(l1)
    L = N + wd - 1 - K
    M = 2 ** (P + wd)
    c0, c = p.cs[k0], p.cs[K]
    R = (((c0 >> l0) - c0) % M - ((c * (2 ** min(l1, L) - 1) % 2 ** L) << k1)) % M
    a = c0 % 2 ** l0 + (R << l0)
    if a % 2 == 0 or a >= 2 ** A:
        return None
    X = 3 ** k0 * a - 1
    if v2(X) != l0 or v2(X + 2 ** l0) - l0 < k1:
        return None
    a1 = (X + 2 ** l0) >> (l0 + k1)
    Y = 3 ** k1 * a1 - 1
    if Y == 0:
        return None
    m = v2(Y)                                   # the forced l1
    if not (m == l1 if l1 < L else m >= L):
        return None
    k2 = v2(Y + 2 ** m) - m
    return (k0, k1, k2, a) if k2 >= 1 and k0 + k1 + k2 > p.B else None


def decide_join(p, S=None, R=None):
    """Join branch (1 <= k1 < A, l0 < hi) of T(N, B) by index + range test + exact_pair.
    Returns (violation or None, stats)."""
    S = build_S(p) if S is None else S
    R = build_R2(p) if R is None else R
    validate_S(p, S)
    validate_R2(p, R)
    st = {}
    pairs = merge_join(p, S, R, st)
    surv = [q for q in sorted(pairs) if range_test(p, *q)]
    st["range_pass"] = len(surv)
    for q in surv:
        bad = exact_pair(p, *q)
        if bad:
            return bad, st
    return None, st


# ------------------------------------------------------------------ cost model (heuristic)
def join3_scan(p):
    """Join3's scanned field count (sum over queries of the suffix size), closed form per k0"""
    tot = 0
    F = p.nfields()
    s0 = 0
    for k0 in range(1, p.N):
        if k0 >= 2:
            s0 += p.Lmax(k0)
        tot += (p.hi(k0, p.cs[k0]) - 1) * (F - s0)
    return tot


def bench(N, B, wexts, oracle=True, exact=True):
    """Python CPU times (time.process_time) of each stage; counts.  Not Lean times."""
    rows = []
    for wext in wexts:
        p = Params(N, B, wext)
        st = {}
        T0 = time.process_time
        t = T0(); S = build_S(p); R = build_R2(p); tb = T0() - t
        t = T0(); validate_S(p, S); tvs = T0() - t
        t = T0(); validate_R2(p, R); tvr = T0() - t
        t = T0(); pairs = merge_join(p, S, R, st); tm = T0() - t
        t = T0(); surv = [q for q in sorted(pairs) if range_test(p, *q)]; tr = T0() - t
        t = T0(); bad = [q for q in surv if exact_pair(p, *q)]; te = T0() - t
        assert not bad, (N, B, wext, bad[:1])
        T, tok, dis = triples(p, pairs)
        row = dict(N=N, B=B, w0=p.w0, wext=wext, W=p.W, F=len(S), Q=len(R) // 2, join3_scan=join3_scan(p),
                   join3_triples=None, triples=len(T), tok=tok, dismissed=dis, pairs=len(pairs),
                   merge_steps=st["merge_steps"], raw_pairs=st["raw_pairs"], range_pass=len(surv),
                   t_build=round(tb, 3), t_validate_S=round(tvs, 3), t_validate_R2=round(tvr, 3),
                   t_merge=round(tm, 3), t_range=round(tr, 3), t_exact=round(te, 3))
        if wext == 0:
            row["join3_triples"], row["join3_tok"] = len(T), tok
        if oracle and wext == 0:
            ost = {}
            t = T0(); OT = oracle_packed(p, ost); row["t_join3_packed_python"] = round(T0() - t, 3)
            assert OT == T, (N, B, "packed oracle differs")
            assert ost["scanned"] == row["join3_scan"]
        if exact:
            t = T0(); n, viol = residual_ok(p, pairs); row["t_maxk2_all_pairs"] = round(T0() - t, 3)
            assert viol is None, (N, B, wext, viol)
            row["maxk2_tests"] = n
        rows.append(row)
        print(row, flush=True)
    return rows


if __name__ == "__main__":
    # usage: python3 smj.py N:B [N:B ...] [--no-oracle] [--no-exact] [--json FILE]
    import json
    args = sys.argv[1:]
    pts = [(int(a), int(b)) for a, b in (x.split(":") for x in args if ":" in x)] or [(64, 74), (128, 140)]
    rows = []
    for N, B in pts:
        lg = max(1, (N - 1).bit_length())
        rows += bench(N, B, [0, lg], oracle="--no-oracle" not in args, exact="--no-exact" not in args)
    if "--json" in args:
        with open(args[args.index("--json") + 1], "w") as fh:
            json.dump(rows, fh, indent=1)
