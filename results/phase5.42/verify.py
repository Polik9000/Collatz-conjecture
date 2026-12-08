"""Phase 5.42 verifier: independent check of the three-rise bounds that the
Lean proof of "no Collatz m-cycle with m <= 112" (and m <= 113) adds to the published
m <= 111 proof (LeeMarshall1113/collatz-m-cycles, commit 4c5dfaf).

Run:  python3 results/phase5.42/verify.py          (do not pass -O; about 1 min)
      python3 results/phase5.42/verify.py --all    (also the m = 113 points 1185, 1244, 1371;
                                                    about 5 min more)

No Lean and no code from other repositories is used.  This file does not
import our own generator (lean/scripts/) either: the join and the exact
triple test are written again here, in a different form (a hash join on
field values instead of the packed bit join of MCycles/Join3.lean).

Statement checked (Marshall's `ThreeRise.AllTriples N B`, here `T(N, B)`):
for every k0 in [1, N] and every odd a with 2^k0 a <= 2^N and all
l0, k1, l1, k2 >= 1 and naturals a1, a2 with
    3^k0 a  + 2^l0 = 2^(l0+k1) a1 + 1,
    3^k1 a1 + 2^l1 = 2^(l1+k2) a2 + 1,
we have k0 + k1 + k2 <= B.

Sections (see docs/phase5.42-report.md, section 7):
  §1  brute force B3(N) for N <= 20 (all odd a); the join + exact test
      gives the same B3(N) (passes at B3(N), fails at B3(N) - 1)
  §2  the window lemma (`key` in Join3.lean) on random large instances:
      a violating (k0, l0, k1, l1) always has field(K, min(l1, L)) in
      {h, h - 1 mod 2^w}
  §3  the grid points used for m <= 111 (79, ..., 522) and the new
      points (731, 747), (767, 785), (845, 866) [with --all also (1185, 1203),
      (1244, 1268), (1371, 1390)]: T(N, B) holds, and T(N, B - 1) fails; the
      violation found gives an odd n < 2^N whose first three rises
      (computed directly) sum to B
  §4  the certificate sizes reported in the report (fields, queries,
      survivors) for (845, 866)
"""
import random
import sys
import time

if not __debug__:
    raise SystemExit("run without -O: the checks are assert statements")


def v2(x):
    assert x > 0
    return (x & -x).bit_length() - 1


# ---------------------------------------------------------------- brute force
def brute_B3(N):
    """max k0 + k1 + k2 over all instances of T(N, .), by enumeration of a."""
    best = 0
    for k0 in range(1, N + 1):
        A = N - k0
        for a in range(1, 2 ** A + 1, 2):
            X = 3 ** k0 * a - 1
            l0 = v2(X)                      # the only l0 with k1 >= 1
            k1max = v2(X + 2 ** l0) - l0
            for k1 in range(1, k1max + 1):
                a1 = (X + 2 ** l0) >> (l0 + k1)
                Y = 3 ** k1 * a1 - 1
                if Y == 0:
                    continue
                l1 = v2(Y)
                k2 = v2(Y + 2 ** l1) - l1
                best = max(best, k0 + k1 + k2)
    return best


# ------------------------------------------------- exact test of one (k0, l0, k1, l1)
def max_k2(N, k0, l0, k1, l1):
    """(max k2, an a attaining it) over all a (odd, 2^k0 a <= 2^N), a1, a2 for fixed k0, l0, k1, l1;
    (0, None) if there is no instance with k2 >= 1."""
    A = N - k0
    j = l0 + k1
    inv = pow(3 ** k0, -1, 2 ** j)
    r = (inv * (1 - 2 ** l0)) % 2 ** j       # a = r (mod 2^j)
    if r % 2 == 0 or r > 2 ** A:
        return 0, None
    if j >= A:                               # at most one a
        a1 = (3 ** k0 * r + 2 ** l0 - 1) >> j
        k2 = v2(3 ** k1 * a1 + 2 ** l1 - 1) - l1
        return (k2, r) if k2 >= 1 else (0, None)
    # a = r + 2^j t, 0 <= t < 2^e;  3^k1 a1 + 2^l1 - 1 = C + D t
    e = A - j
    a1r = (3 ** k0 * r + 2 ** l0 - 1) >> j
    C = 3 ** k1 * a1r + 2 ** l1 - 1
    D = 3 ** (k0 + k1)
    t = (-C * pow(D, -1, 2 ** e)) % 2 ** e   # the only t < 2^e with v2(C + D t) >= e
    k2 = v2(C + D * t) - l1
    return (k2, r + 2 ** j * t) if k2 >= 1 else (0, None)


def l1_top(N, k0, l0, k1):
    """every instance has l1 = v2(3^k1 a1 - 1) < this bound"""
    A = N - k0
    a1max = (3 ** k0 * 2 ** A + 2 ** l0) >> (l0 + k1)
    return (3 ** k1 * a1max).bit_length() + 1


# ------------------------------------------------------------- the hash join
def check_point(N, B, w=None, stats=None):
    """True iff T(N, B); otherwise returns a violating (k0, l0, k1, l1, k2)."""
    if w is None:
        w = B + 3 - N
    assert 1 <= w and w + N <= B + 3
    M = 2 * N + 2 * w + 64
    MOD = 2 ** M
    inv3 = pow(3, -1, MOD)
    cpow = [1]
    for _ in range(N + 1):
        cpow.append(cpow[-1] * inv3 % MOD)
    # fields: value -> list of (K, l1); l1 = L stands for every l1 >= L
    table = {}
    nf = 0
    for K in range(2, N):
        L = N + w - 1 - K
        c = cpow[K] % 2 ** L
        sh = N - K - 1
        for l1 in range(1, L + 1):
            f = ((c * (2 ** l1 - 1)) % 2 ** L >> sh) % 2 ** w
            table.setdefault(f, []).append((K, l1))
            nf += 1
    nq = ns = nc = 0
    for k0 in range(1, N + 1):
        A = N - k0
        need = B - k0                        # violation: k1 + k2 > need
        c0 = cpow[k0]
        # (i) l0 >= A: only a = c0 mod 2^A, l0 = v2(3^k0 a - 1)
        # (ii) l0 < A, k1 >= A: a unique as well
        # both are covered by a direct scan over the few a that occur
        cand_a = set()
        if A == 0:
            cand_a.add(1)
        else:
            cand_a.add(c0 % 2 ** A)
            for l0 in range(1, A):
                cand_a.add((c0 * (1 - 2 ** l0)) % 2 ** A)
        for a in cand_a:
            if a % 2 == 0 or a == 0 or 2 ** k0 * a > 2 ** N:
                continue
            X = 3 ** k0 * a - 1
            l0 = v2(X)
            k1max = v2(X + 2 ** l0) - l0
            k1lo = 1 if (A == 0 or l0 >= A) else max(1, A)
            for k1 in range(k1lo, k1max + 1):
                a1 = (X + 2 ** l0) >> (l0 + k1)
                Y = 3 ** k1 * a1 - 1
                if Y == 0:
                    continue
                l1 = v2(Y)
                k2 = v2(Y + 2 ** l1) - l1
                if k0 + k1 + k2 > B:
                    return (k0, l0, k1, l1, k2, a)
        if A == 0:
            continue
        # (iii) 1 <= l0 <= A - 1, 1 <= k1 <= A - 1: the join
        P = A - 1
        mod = 2 ** (P + w)
        for l0 in range(1, A):
            nq += 1
            u = ((c0 >> l0) - c0) % mod
            h = (u >> P) % 2 ** w
            for key in (h, (h - 1) % 2 ** w):
                for K, l1c in table.get(key, ()):
                    if K <= k0:
                        continue
                    k1 = K - k0
                    L = N + w - 1 - K
                    ns += 1
                    if l1c < L:
                        l1s = [l1c]
                    else:
                        nc += 1
                        l1s = range(L, l1_top(N, k0, l0, k1))
                    for l1 in l1s:
                        k2, a = max_k2(N, k0, l0, k1, l1)
                        if k2 >= 1 and k1 + k2 > need:
                            return (k0, l0, k1, l1, k2, a)
    if stats is not None:
        stats.update(fields=nf, queries=nq, survivors=ns, clamped=nc)
    return True


def rises(n):
    """k0 + k1 + k2 of the first three rises from odd n (T(n) = (3n+1)/2 or n/2)."""
    s = 0
    for _ in range(3):
        k = v2(n + 1)
        s += k
        n = (3 ** k * ((n + 1) >> k) - 1)
        n >>= v2(n)
    return s


def main():
    t0 = time.time()
    # §1
    for N in range(4, 21):
        b = brute_B3(N)
        assert check_point(N, b, w=b + 3 - N) is True, N
        bad = check_point(N, b - 1, w=b + 2 - N)
        assert bad is not True and bad[0] + bad[2] + bad[4] == b, (N, bad)
        assert rises(2 ** bad[0] * bad[5] - 1) == b, (N, bad)
    print(f"§1 brute force = join for N = 4..20                     ok  ({time.time() - t0:.1f} s)")

    # §2
    rng = random.Random(5420)
    cnt = 0
    while cnt < 3000:
        N = rng.randrange(40, 400)
        k0 = rng.randrange(1, N - 3)
        A = N - k0
        l0 = rng.randrange(1, min(5, A - 1) + 1)
        k1 = rng.randrange(1, A)
        l1 = rng.randrange(1, 8)
        k2, a = max_k2(N, k0, l0, k1, l1)    # the instance with the largest k2
        if k2 < 1:
            continue
        a1, rem = divmod(3 ** k0 * a + 2 ** l0 - 1, 2 ** (l0 + k1))
        a2, rem2 = divmod(3 ** k1 * a1 + 2 ** l1 - 1, 2 ** (l1 + k2))
        assert a % 2 == 1 and 2 ** k0 * a <= 2 ** N and rem == 0 and rem2 == 0
        B = k0 + k1 + k2 - 1                  # the instance violates T(N, B)
        w = B + 3 - N
        if w < 1:
            continue
        K = k0 + k1
        L = N + w - 1 - K
        c = pow(3, -K, 2 ** L)
        c0 = pow(3, -k0, 2 ** (2 * N + 2 * w + 64))
        f = ((c * (2 ** min(l1, L) - 1)) % 2 ** L >> (N - K - 1)) % 2 ** w
        P = A - 1
        h = ((((c0 >> l0) - c0) % 2 ** (P + w)) >> P) % 2 ** w
        assert f in (h, (h - 1) % 2 ** w), (N, k0, l0, k1, l1)
        cnt += 1
    print(f"§2 window lemma on {cnt} random violating instances      ok  ({time.time() - t0:.1f} s)")

    # §3
    pts = [(79, 88), (122, 135), (203, 216), (325, 340), (498, 512), (522, 539),
           (731, 747), (767, 785), (845, 866)]
    if "--all" in sys.argv[1:]:
        pts += [(1185, 1203), (1244, 1268), (1371, 1390)]
    st = {}
    for N, B in pts:
        s = {} if N == 845 else None
        assert check_point(N, B, stats=s) is True, (N, B)
        if s is not None:
            st = s
        bad = check_point(N, B - 1)
        assert bad is not True, (N, B)
        n = 2 ** bad[0] * bad[5] - 1
        assert n % 2 == 1 and n < 2 ** N and rises(n) == B, (N, B, bad)
        print(f"§3 T({N}, {B}) holds; n < 2^{N} with rises summing to {B} found   ok  ({time.time() - t0:.1f} s)")

    # §4
    assert st["fields"] == 375135, st
    print(f"§4 (845, 866): {st['fields']} fields, {st['queries']} queries, {st['survivors']} survivors   ok")
    print("all checks passed")


if __name__ == "__main__":
    main()
