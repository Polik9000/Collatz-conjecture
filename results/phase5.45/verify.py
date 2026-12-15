"""Phase 5.45 verifier (standard library only; about 1 min; do not pass -O).

Tests the sort-merge-join prototype results/phase5.45/smj.py against independent oracles.
  §1  exhaustive small cases N = 6..16, all B with w0 >= 1 near B3(N), wext in {0, 1, 3}:
      every violating instance (brute force over all odd a) of the join branch (1 <= k1 < A, l0 < hi) is
      matched by the merge join, passes the range test, and is found by exact_pair; decide_join agrees with
      brute force on "the join branch has a violation"
  §2  the merge join equals the O(Q F) nested-loop oracle (N <= 40) and, for wext = 0, Join3's packed scan
      (zOf, N <= 128); with wext > 0 the listed triples are a subset of Join3's
  §3  2,000 random violating instances, N = 40..400: the field of the adaptive width matches, and
      R = floor(a / 2^l0) (Lemma R)
  §4  corrupted certificates are rejected (S and R2); ablation: without the strict order check (or the
      count check, or the entry check) a suitable corruption passes and the violation is lost; the
      wraparound target 2^wmax - 1 matches fields of value 2^wd - 1 in every width class
  §5  B3(N) at (79, 88), (122, 135), (203, 216): decide_join finds no violation at B and finds the known one
      at B - 1 (or the violation lies outside the join branch, which is reported)
"""
import os
import random
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import smj  # noqa: E402

if not __debug__:
    raise SystemExit("run without -O: the checks are assert statements")


def join_branch_violations(N, B):
    """brute force: violating instances with k0 < N, 1 <= k1 < A, l0 < hi(k0) (the join branch)"""
    p = smj.Params(N, B, 0)
    out = []
    for a, k0, l0, k1, l1, k2 in smj.instances(N):
        if k0 + k1 + k2 <= B or k0 >= N:
            continue
        A = N - k0
        if k1 < A and l0 < p.hi(k0, p.cs[k0]):
            out.append((a, k0, l0, k1, l1, k2))
    return out


def s1():
    n_inst = n_cases = 0
    for N in range(6, 17):
        b3 = max(k0 + k1 + k2 for _, k0, _, k1, _, k2 in smj.instances(N))
        for B in range(max(N - 2, b3 - 4), b3 + 1):
            viol = join_branch_violations(N, B)
            for wext in (0, 1, 3):
                p = smj.Params(N, B, wext)
                S, R = smj.build_S(p), smj.build_R2(p)
                assert smj.validate_S(p, S) and smj.validate_R2(p, R)
                pairs = smj.merge_join(p, S, R)
                for a, k0, l0, k1, l1, k2 in viol:
                    K = k0 + k1
                    ent = min(l1, p.Lmax(K))
                    q = (k0, l0, K, ent)
                    assert q in pairs, (N, B, wext, q)
                    assert smj.range_test(p, *q), (N, B, wext, q)
                    n_inst += 1
                bad, _ = smj.decide_join(p, S, R)
                assert (bad is None) == (not viol), (N, B, wext, bad, viol[:1])
                if bad:
                    k0, k1, k2, a = bad
                    assert any(v[0] == a and v[1] == k0 and v[3] == k1 for v in viol), bad
                n_cases += 1
    return n_inst, n_cases


def s2():
    for N, B in ((12, 20), (20, 28), (31, 40), (40, 50)):
        for wext in (0, 2, 5):
            p = smj.Params(N, B, wext)
            assert smj.merge_join(p, smj.build_S(p), smj.build_R2(p)) == smj.oracle_naive(p), (N, B, wext)
    for N, B in ((40, 50), (64, 74), (128, 140)):
        p0 = smj.Params(N, B, 0)
        T0 = {q[:3] for q in smj.merge_join(p0, smj.build_S(p0), smj.build_R2(p0))}
        assert T0 == smj.oracle_packed(p0), (N, B)
        for wext in (3, (N - 1).bit_length()):
            p = smj.Params(N, B, wext)
            T = {q[:3] for q in smj.merge_join(p, smj.build_S(p), smj.build_R2(p))}
            assert T <= T0, (N, B, wext)


def s3():
    rng = random.Random(5450)
    cnt = 0
    while cnt < 2000:
        N = rng.randrange(40, 400)
        k0 = rng.randrange(1, N - 3)
        A = N - k0
        l0 = rng.randrange(1, min(6, A - 1) + 1)
        k1 = rng.randrange(1, A)
        l1 = rng.randrange(1, 12)
        k2 = smj.max_k2(N, k0, l0, k1, l1)
        if k2 < 1:
            continue
        B = k0 + k1 + k2 - 1                    # the instance violates T(N, B)
        if B + 3 - N < 1:
            continue
        # recover a (the instance with this k2) as in phase5.42/verify.py
        j = l0 + k1
        r = (pow(3 ** k0, -1, 2 ** j) * (1 - 2 ** l0)) % 2 ** j
        if j >= A:
            a = r
        else:
            a1r = (3 ** k0 * r + 2 ** l0 - 1) >> j
            C = 3 ** k1 * a1r + 2 ** l1 - 1
            D = 3 ** (k0 + k1)
            e = A - j
            a = r + 2 ** j * ((-C * pow(D, -1, 2 ** e)) % 2 ** e)
        wext = rng.randrange(0, 12)
        p = smj.Params(N, B, wext)
        if l0 >= p.hi(k0, p.cs[k0]):
            continue
        K = k0 + k1
        ent = min(l1, p.Lmax(K))
        wd = p.wd(ent)
        v = smj.yf(N, wd, p.cs[K], K, ent)
        h, h2 = p.targets(k0, p.cs[k0], l0)
        assert v in (h % 2 ** wd, h2 % 2 ** wd), (N, k0, l0, k1, l1, wext)
        assert smj.range_test(p, k0, l0, K, ent)
        bad = smj.exact_pair(p, k0, l0, K, ent)
        assert bad is not None and bad[3] == a, (N, k0, l0, k1, l1, wext, bad, a)
        cnt += 1
    return cnt


def s4():
    N, B = 24, 31                     # B = B3(24) - 1 ... found below; any point with a join-branch violation
    while not join_branch_violations(N, B):
        B -= 1
    p = smj.Params(N, B, 2)
    S, R = smj.build_S(p), smj.build_R2(p)
    assert smj.decide_join(p, S, R)[0] is not None
    rng = random.Random(4)

    def rejects(fn, X):
        try:
            fn(p, X)
        except smj.Reject:
            return True
        return False

    i = rng.randrange(1, len(S) - 1)
    e = S[i]
    capi = next(k for k, s in enumerate(S) if s[3] == p.Lmax(s[2]))
    bad_S = {
        "drop": S[:i] + S[i + 1:],
        "duplicate": S[:i] + [e] + S[i:],
        "swap": S[:i - 1] + [S[i], S[i - 1]] + S[i + 1:],
        "wrong value": S[:i] + [(e[0], e[1] ^ 1) + e[2:]] + S[i + 1:],
        "wrong K": S[:i] + [e[:2] + (e[2] + 1,) + e[3:]] + S[i + 1:],
        "wrong l1": S[:i] + [e[:3] + (e[3] + 1, e[4])] + S[i + 1:],
        "K = N": S[:-1] + [(9, 0, N, 1, p.cs[N])],
        "l1 = Lmax + 1 (saturation)": S[:capi] + [S[capi][:3] + (S[capi][3] + 1, S[capi][4])] + S[capi + 1:],
        "l1 = 0": [(0, 0, 2, 0, p.cs[2])] + S[1:],
        "wrong c_K": S[:i] + [e[:4] + ((e[4] + 2 ** (p.W - 1)) % p.MW,)] + S[i + 1:],
        "width class": S[:i] + [((e[0] + 1) % (p.wext + 1),) + e[1:]] + S[i + 1:],
        "drop + duplicate": S[:i] + [S[i + 1]] + S[i + 1:],
        "drop + fabricated in-domain entry": sorted(S[:i] + S[i + 1:] + [(e[0], e[1] ^ 2) + e[2:]]),
    }
    for name, X in bad_S.items():
        assert rejects(smj.validate_S, X), "S corruption accepted: " + name
    j = rng.randrange(1, len(R) - 1)
    f = R[j]
    bad_R = {
        "drop": R[:j] + R[j + 1:],
        "duplicate": R[:j] + [f] + R[j:],
        "wrong target": R[:j] + [(f[0] ^ 1,) + f[1:]] + R[j + 1:],
        "b = 2": R[:j] + [f[:3] + (2, f[4])] + R[j + 1:],
        "k0 = N": R[:-1] + [(2 ** p.wmax, N, 1, 0, p.cs[N])],
        "l0 = hi": R[:-1] + [(2 ** p.wmax, 1, p.hi(1, p.cs[1]), 0, p.cs[1])],
        "wrong c0": R[:j] + [f[:4] + ((f[4] + 2 ** (p.W - 1)) % p.MW,)] + R[j + 1:],
        "drop + duplicate": R[:j] + [R[j + 1]] + R[j + 1:],
    }
    for name, X in bad_R.items():
        assert rejects(smj.validate_R2, X), "R2 corruption accepted: " + name
    # wraparound: h = 0 gives the second target 2^wmax - 1, which is -1 modulo every 2^wd
    q = smj.Params(N, B, 2)
    found = False
    for k0 in range(1, N):
        for l0 in range(1, q.hi(k0, q.cs[k0])):
            h, h2 = q.targets(k0, q.cs[k0], l0)
            assert h2 == (h - 1) % 2 ** q.wmax
            for wd in range(q.w0, q.wmax + 1):
                assert h2 % 2 ** wd == (h % 2 ** wd - 1) % 2 ** wd
            found |= h == 0
    # ablation: without the strict order check, "drop the violating field + duplicate a neighbour" passes
    bad = smj.decide_join(p, S, R)[0]
    k0, k1, k2, a = bad
    K = k0 + k1
    l0 = smj.v2(3 ** k0 * a - 1)
    idx = [t for t, s in enumerate(S) if s[2] == K and smj.range_test(p, k0, l0, K, s[3])
           and smj.exact_pair(p, k0, l0, K, s[3])]
    t = idx[0]
    nbr = S[t - 1] if t > 0 else S[t + 1]
    X = S[:t] + [nbr] + S[t + 1:]
    assert smj.validate_S(p, X, checks=("count", "entry"))         # passes without the order check
    assert rejects(smj.validate_S, X)                               # the full validator rejects it

    def lost(X):
        pairs = smj.merge_join(p, sorted(X), R)
        return not any(smj.exact_pair(p, *qq) for qq in pairs
                       if qq[0] == k0 and qq[2] == K and smj.range_test(p, *qq))

    assert lost(X)
    # ablation of the count check: just drop the violating field
    X2 = S[:t] + S[t + 1:]
    assert smj.validate_S(p, X2, checks=("order", "entry")) and rejects(smj.validate_S, X2) and lost(X2)
    # ablation of the entry check: flip the top bit of its value (order kept)
    e2 = S[t]
    X3 = sorted(S[:t] + S[t + 1:] + [(e2[0], e2[1] ^ 1) + e2[2:]])
    assert smj.validate_S(p, X3, checks=("count", "order")) and rejects(smj.validate_S, X3) and lost(X3)
    # wraparound in the merge: target 2^wmax - 1 (from h = 0) meets a field of value 2^wd - 1 for every width
    for wd in range(p.w0, p.wmax + 1):
        rr = [(smj.rev(2 ** p.wmax - 1, p.wmax), 1, 1, 1, 0)]
        ss = [(wd - p.w0, smj.rev(2 ** wd - 1, wd), 5, 1 if wd == p.w0 else wd - p.w0 + 1, 0)]
        assert smj.merge_join(p, ss, rr) == {(1, 1, 5, ss[0][3])}
    return len(bad_S), len(bad_R), found


def s5():
    out = []
    for N, B in ((79, 88), (122, 135), (203, 216)):
        for wext in (0, (N - 1).bit_length()):
            p = smj.Params(N, B, wext)
            bad, st = smj.decide_join(p)
            assert bad is None, (N, B, wext, bad)
            p1 = smj.Params(N, B - 1, wext)
            bad1, _ = smj.decide_join(p1)
            out.append((N, B, wext, st["range_pass"], bad1 is not None))
    return out


def min_W(N, B, wext):
    """smallest precision W for which every query of the join branch passes l0 + P + wmax <= W
    (hi(k0) itself depends on W, so iterate)"""
    W = 1
    while True:
        p = smj.Params(N, B, wext, W)
        if all(l0 + (N - k0 - 1) + p.wmax <= W
               for k0 in range(1, N) for l0 in range(1, p.hi(k0, p.cs[k0]))):
            return W
        W += 1


def s6():
    """adversarial small cases at the edges of the hypotheses: w0 = 1 (B = N - 2), large w0, wext > N,
    the smallest precision W that passes validation (and W - 1, which must be rejected), N = 3.  For every
    violating instance of the join branch (brute force over all odd a, with THIS W): the entry e(l1) is
    emitted, R (Lemma R) equals floor(a / 2^l0) exactly, exact_pair returns a; decide_join agrees with brute
    force.  Also counts the edge cases met (l0 > A, l1 > Lmax, l1 <= wext, L = l1) and checks that the
    width bound of Lemma K' is sharp (one bit more would lose an instance)."""
    stats = dict(cases=0, inst=0, l0_gt_A=0, sat=0, l1_le_wext=0, L_eq_l1=0, sharp=0, rejected_smallW=0,
                 noncanonical=0)
    for N in range(3, 14):
        inst = list(smj.instances(N))
        b3 = max((k0 + k1 + k2 for _, k0, _, k1, _, k2 in inst), default=N)
        for B in sorted({N - 2, N - 1, b3 - 2, b3 - 1, b3, N + 12}):
            if B + 3 - N < 1:
                continue
            for wext in (0, 1, N + 2):
                Wm = min_W(N, B, wext)
                for W in (Wm, None):
                    p = smj.Params(N, B, wext, W)
                    S, R = smj.build_S(p), smj.build_R2(p)
                    assert smj.validate_S(p, S) and smj.validate_R2(p, R)
                    pairs = smj.merge_join(p, S, R)
                    viol = [v for v in inst if v[1] + v[3] + v[5] > B and v[1] < N and v[3] < N - v[1]
                            and v[2] < p.hi(v[1], p.cs[v[1]])]
                    for a, k0, l0, k1, l1, k2 in viol:
                        A, K = N - k0, k0 + k1
                        ent = min(l1, p.Lmax(K))
                        assert (k0, l0, K, ent) in pairs, (N, B, wext, W, a)
                        wd = p.wd(ent)
                        L = N + wd - 1 - K
                        M = 2 ** (A - 1 + wd)
                        Rv = (((p.cs[k0] >> l0) - p.cs[k0]) % M - ((p.cs[K] * (2 ** min(ent, L) - 1)) % 2 ** L << k1)) % M
                        assert Rv == a >> l0 and a % 2 ** l0 == p.cs[k0] % 2 ** l0, (N, B, wext, W, a)
                        assert smj.range_test(p, k0, l0, K, ent)
                        bad = smj.exact_pair(p, k0, l0, K, ent)
                        assert bad is not None and bad[3] == a, (N, B, wext, W, a, bad)
                        stats["inst"] += 1
                        stats["l0_gt_A"] += l0 > A
                        stats["sat"] += l1 > p.Lmax(K)
                        stats["l1_le_wext"] += l1 <= wext
                        stats["L_eq_l1"] += L == ent
                        # sharpness of K': width wd + 1 (with enough precision W) can miss the instance
                        w1 = wd + 1
                        v1 = smj.yf(N, w1, p.cs[K], K, min(l1, N + w1 - 1 - K))
                        h1 = smj.hq(w1, A, p.cs[k0], l0)
                        if l0 + A - 1 + w1 <= p.W and v1 not in (h1, (h1 - 1) % 2 ** w1):
                            stats["sharp"] += 1
                    bad, _ = smj.decide_join(p, S, R)
                    assert (bad is None) == (not viol), (N, B, wext, W, bad)
                    stats["cases"] += 1
                # one bit less precision: the certificate must be rejected (completeness lost, soundness kept)
                p = smj.Params(N, B, wext, Wm - 1)
                try:
                    smj.validate_R2(p, smj.build_R2(p))
                except smj.Reject:
                    stats["rejected_smallW"] += 1
                # a non-canonical c_K (c + 2^W) is rejected, so the key is a function of (K, l1)
                p = smj.Params(N, B, wext, Wm)
                S = smj.build_S(p)
                if S:
                    e = S[0]
                    try:
                        smj.validate_S(p, [e[:4] + (e[4] + p.MW,)] + S[1:])
                    except smj.Reject:
                        stats["noncanonical"] += 1
    return stats


def main():
    t0 = time.time()
    n_inst, n_cases = s1()
    print(f"§1 exhaustive N = 6..16: {n_cases} (N, B, wext) cases, {n_inst} violating instances covered   ok  "
          f"({time.time() - t0:.1f} s)")
    s2()
    print(f"§2 merge join = nested-loop oracle and = Join3 packed scan; adaptive width is a subset   ok  "
          f"({time.time() - t0:.1f} s)")
    cnt = s3()
    print(f"§3 adaptive-width window and Lemma R on {cnt} random violating instances   ok  ({time.time() - t0:.1f} s)")
    ns, nr, wrap = s4()
    print(f"§4 {ns} S corruptions and {nr} R2 corruptions rejected; ablation of the order, count or entry check loses a violation"
          f"   ok  ({time.time() - t0:.1f} s; h = 0 occurred: {wrap})")
    for N, B, wext, rp, found in s5():
        print(f"§5 ({N}, {B}) wext = {wext}: no violation in the join branch, {rp} range-test survivors; "
              f"at B - 1 the join branch {'has' if found else 'has no'} violation")
    st = s6()
    assert st["sharp"] > 0 and st["l0_gt_A"] > 0 and st["sat"] > 0 and st["L_eq_l1"] > 0
    print(f"§6 edge cases (w0 = 1, large w0, wext > N, smallest W, N = 3..13): {st}   ok  ({time.time() - t0:.1f} s)")
    print(f"all checks passed ({time.time() - t0:.1f} s)")


if __name__ == "__main__":
    main()
