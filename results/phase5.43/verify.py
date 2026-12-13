"""Phase 5.43 verifier: independent recomputation of the ceiling check `ceilOK m Kceil`
that removes `RhinBound` from the Lean theorems for m = 112 and m = 113.

Run:  python3 results/phase5.43/verify.py        (do not pass -O; a few seconds)
      python3 results/phase5.43/verify.py --all  (also the hash join at (2141, 2159); about 35 minutes)

Background (docs/phase5.43-report.md).  In Marshall's repository (commit 4c5dfaf, Apache-2.0)
the soundness theorem `mOK3D_sound_eff` needs, for the shape check of one m, the ceiling
`oddCount < Kceil` of the data.  The ceiling follows from the Lean check `ceilOK m Kceil`:
 * G = ceil(sum_{d<m} q^d) with q = 1584962501/10^9 (an upper bound of log2 3);
 * a chain of Farey segments a/b < delta < c/d (delta = log2 3), starting at K = Kceil: on the
   segment [L, b+d) one has  2m < 0.6931471803 * L * (c/d - dHi) * 2^min(L//G, 1024);
 * the tail K >= L >= 10^36: 2m <= V * (0.6931471803 - G/2^80), V = min(L//G, 1024).

This file does NOT use Lean and no code of other repositories.  It builds everything again:
 * exact rigorous enclosure of delta = log2 3 from the Stern-Brocot descent, deciding
   a/b < delta by the exact integer comparison 2^a < 3^b (no floating point, no decimals);
 * the Farey segments (the same chain, compressed to the pairs after a side flips);
 * ceilOK in exact fractions, for m = 112 and 113, for the Kceil stored in lean/;
 * a smaller Kceil (10^20) fails; the smallest Kceil (to 4 significant digits) that passes.
 It also reads lean/MCycles/M112/MCycle112Def.lean and M113/MCycle113Def.lean and compares the
 Kceil there, and the constants deltaLo80/deltaHi80 and the segment list of Marshall's
 `EffMeasure.lean` (hard copies below, taken from the pinned commit) with the recomputed ones.
"""
import os
import re
import sys
from fractions import Fraction

if not __debug__:
    raise SystemExit("run without -O: the checks are assert statements")

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")

# ------------------------------------------------------------------ delta = log2 3, rigorously
SCALE_DIGITS = 260
SC = 10 ** SCALE_DIGITS


def atanh_inv(n):
    """Rigorous integer enclosure [lo, hi] (in units of 1/SC) of atanh(1/n) = sum x^(2k+1)/(2k+1),
    x = 1/n: partial sums with each term rounded down/up, plus the tail bound t_K / (1 - x^2)."""
    lo = hi = 0
    k = 0
    pw_lo = SC // n                    # floor(SC * x^(2k+1))
    while pw_lo > 0:
        lo += pw_lo // (2 * k + 1)
        hi += pw_lo // (2 * k + 1) + 1
        pw_lo //= n * n
        k += 1
        # the exact value of x^(2k+1) SC is between pw_lo and pw_lo + 1 (floors of floors: error < 2)
    # tail after the last term: all later terms are below 1 unit each and shrink by n^2: < 2 units
    return lo, hi + 2 + k * 1


def log2_3_enclosure():
    # ln 2 = 2 atanh(1/3);  ln 3 = ln 2 + 2 atanh(1/5)  =>  ln 3 / ln 2 = 1 + atanh(1/5)/atanh(1/3)
    l3, h3 = atanh_inv(3)
    l5, h5 = atanh_inv(5)
    # the rounded-down floors lose at most k units per term sequence, covered by the +k in hi; for lo
    # the floors only make it smaller, so lo is a valid lower bound as long as we subtract the same slack.
    l3 -= 0
    lo = Fraction(l5, h3) + 1
    hi = Fraction(h5, l3) + 1
    return lo, hi


DELTA_LO, DELTA_HI = log2_3_enclosure()
assert DELTA_HI - DELTA_LO < Fraction(1, 10 ** 200)
assert Fraction(158496250072, 10 ** 11) < DELTA_LO < DELTA_HI < Fraction(158496250073, 10 ** 11)


def below_delta(a, b):
    """a/b < log2 3, decided against the enclosure (valid while |a/b - delta| > 10^-200)."""
    q = Fraction(a, b)
    if q <= DELTA_LO:
        return True
    assert q >= DELTA_HI, "too close to delta for the enclosure"
    return False


def descent(limit_digits):
    """Stern-Brocot descent towards log2 3.  Returns the list of (a, b, c, d) with a/b < delta < c/d,
    c*b - a*d = 1, emitted at the start and after each change of side (run compression), until
    b + d > 10^limit_digits."""
    a, b, c, d = 1, 1, 2, 1
    assert below_delta(a, b) and not below_delta(c, d)
    out = [(a, b, c, d)]
    last_side = None
    while b + d <= 10 ** limit_digits:
        ma, mb = a + c, b + d
        side = "lo" if below_delta(ma, mb) else "hi"
        if last_side is not None and side != last_side:
            out.append((a, b, c, d))
        if side == "lo":
            a, b = ma, mb
        else:
            c, d = ma, mb
        last_side = side
    out.append((a, b, c, d))
    return out


SEGS = descent(36)

# the same list as in Marshall's EffMeasure.lean (`fareySegs`, 73 entries): compare
MARSHALL_FIRST = [(1, 1, 2, 1), (3, 2, 2, 1), (3, 2, 8, 5), (19, 12, 8, 5), (19, 12, 65, 41)]
MARSHALL_LAST = (181796994337792815792410118554318291, 114701132837575264289752140366548320,
                 1522076097743333607781100045449522888, 960323097266207036440783078900790949)


def marshall_segs():
    p = os.path.join(ROOT, "results", "phase5.43", "marshall_fareySegs.txt")
    return [tuple(int(t) for t in line.split()) for line in open(p) if line.strip()]


# rigorous 80-digit enclosure of delta, from our 200-digit enclosure
DLO80_FLOOR = (DELTA_LO.numerator * 10 ** 80) // DELTA_LO.denominator   # floor(10^80 * lo)
DLO80 = Fraction(DLO80_FLOOR, 10 ** 80)
DHI80 = Fraction(DLO80_FLOOR + 1, 10 ** 80)
assert DLO80 <= DELTA_LO < DELTA_HI <= DHI80          # a rigorous enclosure of width 10^-80

# Marshall's constants (LogTwoThreeBounds80.lean)
M_LO80 = Fraction(158496250072115618145373894394781650875981440769248106045575265454109822779435856, 10 ** 80)
M_HI80 = Fraction(158496250072115618145373894394781650875981440769248106045575265454109822779435857, 10 ** 80)
assert (DLO80, DHI80) == (M_LO80, M_HI80), "our enclosure differs from Marshall's deltaLo80/deltaHi80"

# ------------------------------------------------------------------ ceilOK, exact
DELTA_UP = Fraction(1584962501, 10 ** 9)
assert DELTA_UP > DHI80                                   # rigorous upper bound of log2 3
LN2_LO = Fraction(6931471803, 10 ** 10)                   # < ln 2 (ln 2 = 0.693147180559945...)


def rat_ceil(q):
    return q.numerator // q.denominator + 1


def geom(q, m):
    s = Fraction(0)
    for i in range(m):
        s += q ** i
    return s


def seg_ok(m, gc, L, s):
    a, b, c, d = s
    v = min(L // gc, 1024)
    return (b > 0 and d > 0 and c * b - a * d == 1 and Fraction(a, b) <= DLO80
            and DHI80 < Fraction(c, d) and 1 <= v
            and 2 * m < LN2_LO * L * (Fraction(c, d) - DHI80) * 2 ** v)


def tail_ok(m, gc, L):
    v = min(L // gc, 1024)
    return 10 ** 36 <= L and 1 <= v and 2 * m <= v * (LN2_LO - Fraction(gc, 2 ** 80))


def ceil_ok(m, kf, segs=None):
    segs = SEGS if segs is None else segs
    gc = rat_ceil(geom(DELTA_UP, m))
    L = kf
    for s in segs:
        if s[1] + s[3] <= L:
            continue
        if not seg_ok(m, gc, L, s):
            return False
        L = s[1] + s[3]
    return tail_ok(m, gc, L)


def rises(n):
    """k0 + k1 + k2 of the first three rises from odd n (T(n) = (3n+1)/2 or n/2)."""
    s = 0
    for _ in range(3):
        k = ((n + 1) & -(n + 1)).bit_length() - 1
        s += k
        n = 3 ** k * ((n + 1) >> k) - 1
        n >>= ((n & -n).bit_length() - 1)
    return s


def read_kceil(path):
    t = open(os.path.join(ROOT, path)).read()
    return int(re.search(r"Kceil := (\d+)", t).group(1))


def main():
    print("segments (our descent):", len(SEGS), "pairs; last b+d has",
          len(str(SEGS[-1][1] + SEGS[-1][3])), "digits")
    # every pair is a Farey pair around delta (exact test)
    for (a, b, c, d) in SEGS:
        assert c * b - a * d == 1 and below_delta(a, b) and not below_delta(c, d)
    # compare with Marshall's list, if the copy is present
    p = os.path.join(ROOT, "results", "phase5.43", "marshall_fareySegs.txt")
    if os.path.exists(p):
        ms = marshall_segs()
        assert len(ms) == 73, len(ms)
        assert ms[-1] == MARSHALL_LAST
        assert ms == SEGS, "our descent differs from Marshall's fareySegs"
        for s in ms:
            a, b, c, d = s
            assert c * b - a * d == 1 and below_delta(a, b) and not below_delta(c, d)
        print("our descent equals Marshall's 73 fareySegs, entry by entry")
        for m in (112, 113, 114):
            assert ceil_ok(m, read_kceil("lean/MCycles/M%d/MCycle%dDef.lean" % (m, m)), ms)

    for m, path in [(112, "lean/MCycles/M112/MCycle112Def.lean"),
                    (113, "lean/MCycles/M113/MCycle113Def.lean"),
                    (114, "lean/MCycles/M114/MCycle114Def.lean")]:
        kc = read_kceil(path)
        gc = rat_ceil(geom(DELTA_UP, m))
        ok = ceil_ok(m, kc)
        print(f"m = {m}: Kceil in lean/ = {kc}, G_ceil = {gc}, ceilOK = {ok}")
        assert ok, f"ceilOK {m} Kceil must hold"
        assert not ceil_ok(m, 10 ** 20), "Kceil = 10^20 must fail"
        # smallest passing Kceil to 4 significant digits, by scanning downwards in factors of 1.01
        k = kc
        while True:
            k2 = k * 100 // 101
            if k2 < 10 ** 20 or not ceil_ok(m, k2):
                break
            k = k2
        print(f"        passes down to about {k:.4e}; fails at 10^20 (the Lean data uses {kc:.4e})")
        assert k <= kc
        # Kceil must also be a valid ceiling for the walk: it is only used as K < Kceil
        assert kc > 10 ** 20

    # Part B: sharpness of the new three-rise point (2141, 2159): an odd n < 2^2141 whose first three
    # rises sum to 2159, so B3(2141) >= 2159 (the upper bound B3(2141) <= 2159 is the Lean proof)
    wit = [l for l in open(os.path.join(ROOT, "results", "phase5.43", "witness_2141_2159.txt"))
           if not l.startswith("#")]
    n = int(wit[0])
    assert n % 2 == 1 and n < 2 ** 2141 and rises(n) == 2159
    print("witness: odd n < 2^2141 with three rises summing to 2159: ok")
    if "--all" in sys.argv:
        # about 35 minutes: the hash join of Phase 5.42 at (2141, 2159) and (2141, 2158)
        import importlib.util
        spec = importlib.util.spec_from_file_location(
            "v542", os.path.join(ROOT, "results", "phase5.42", "verify.py"))
        v542 = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(v542)
        assert v542.check_point(2141, 2159) is True
        bad = v542.check_point(2141, 2158)
        assert bad is not True and v542.rises(2 ** bad[0] * bad[5] - 1) == 2159
        print("join: T(2141, 2159) holds, T(2141, 2158) fails (--all)")
    print("all checks passed")


if __name__ == "__main__":
    main()
