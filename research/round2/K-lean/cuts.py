"""Round 2 · K · data and checks for the Lean proof of `no_117_cycle_barina_only`.

Standard library only (Python 3.10+), exact integer/rational arithmetic. Run without -O.

What it does
  1. delta = log2 3 to 130 digits with `decimal` (correctly rounded ln), and the check that
     Marshall's 80-digit enclosure deltaLo80 < delta < deltaHi80 used by the Lean proof holds.
  2. The recursion S/H exactly as in `lean/MCycles/R2/Height.lean` (truncated subtraction) and,
     separately, with signed integers as in X/cycles.py; both must agree (no negative H occurs).
  3. Farey neighbours for each cut by plain mediants from 1/1, 2/1 (no continued fractions).
  4. Every inequality that `Data117.lean` asks the kernel to check, plus Marshall's `ceilOK m 10^26`
     for m = 1..117 (replicated from `Collatz/EffMeasure.lean`).
  5. Negative controls: the same checks must FAIL for perturbed inputs.
  6. Writes `lean/MCycles/R2/Data117Gen.lean` (only data, no proofs) when called with --write.
"""
import re
import sys
from decimal import Decimal, getcontext
from fractions import Fraction as Q
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run without -O")

ROOT = Path(__file__).resolve().parents[3]
MARSHALL = ROOT / "lean/.lake/packages/collatz/Collatz"

# ---------------------------------------------------------------- inputs
# G: the 21 rows of grids.json["117"] (X, commit f4b26d0), as (r, N, B).
G117 = [(2, 123, 128), (2, 3485, 3494), (2, 5613, 5626), (2, 9040, 9054), (2, 14558, 14573),
        (2, 23446, 23458), (2, 37763, 37775), (2, 60821, 60836), (2, 97951, 97965),
        (2, 151960, 151978), (2, 247533, 247549), (2, 403213, 403231), (2, 647476, 647493),
        (3, 79, 88), (3, 122, 135), (3, 203, 216), (3, 325, 340), (3, 522, 539), (3, 845, 866),
        (3, 1371, 1390), (3, 2141, 2159)]
M = 117
KF = 10 ** 26       # K >= KF is excluded by Marshall's ceilOK (checked below)

# E2 (E, CYCLES.md section 5; X grids.json["122"]): 22 rows; H loose for 119.
G122 = [(2, 123, 128), (2, 9040, 9054), (2, 14558, 14573), (2, 23446, 23458), (2, 37763, 37775),
        (2, 60821, 60836), (2, 97951, 97965), (2, 151960, 151978), (2, 247533, 247549),
        (2, 403213, 403231), (2, 647476, 647493), (3, 522, 539), (3, 845, 866), (3, 1371, 1390),
        (3, 3499, 3519), (3, 5582, 5604), (4, 74, 89), (4, 76, 91), (4, 123, 144), (3, 2228, 2246),
        (4, 201, 221), (4, 326, 349)]
H119 = [(3, 3499, 3539), (3, 5582, 5622)]
KF122 = 10 ** 27

# cut variants: list of (lower end of K, tests [(b, t)]); the upper end is the next lower end / KF
K1 = [(1, []),
      (4640282259296926456, [(112, 20)]),
      (27444133206411171953, [(112, 8)]),
      (205632218873398596256, [(74, 1), (75, 2), (112, 3)]),
      (7941964418702608664581, [(112, 1)])]
ORIG = [(1, []),
        (4640282259296926456, [(88, 20)]),
        (27444133206411171953, [(88, 8)]),
        (205632218873398596256, [(74, 1), (75, 2), (88, 3)]),
        (7941964418702608664581, [(120, 1)]),
        (10 ** 25, [(400, 1)])]

# ---------------------------------------------------------------- delta
getcontext().prec = 140
DELTA = Decimal(3).ln() / Decimal(2).ln()
DELTA_Q = Q(DELTA)              # exact rational of a 140-digit decimal, error < 1e-135
src80 = (MARSHALL / "LogTwoThreeBounds80.lean").read_text()
lo80 = int(re.search(r"def deltaLo80 : ℚ :=\s*(\d+) / 10 \^ 80", src80).group(1))
hi80 = int(re.search(r"def deltaHi80 : ℚ :=\s*(\d+) / 10 \^ 80", src80).group(1))
D_LO, D_HI = Q(lo80, 10 ** 80), Q(hi80, 10 ** 80)
assert D_LO + Q(1, 10 ** 120) < DELTA_Q < D_HI - Q(1, 10 ** 120), "80-digit enclosure"
LN2_LO = Q(6931471803, 10 ** 10)      # Marshall's log_two_gt_q
getcontext().prec = 60
assert LN2_LO < Q(Decimal(2).ln())


# ---------------------------------------------------------------- recursion
def hgt(b, j, S):
    """Height bound of Height.lean: natural numbers, truncated subtraction."""
    return max(0, 10 ** 6 * b + j + 584963 * S - 10 ** 6 * j)


def S_lean(b, grid, n, strict=False):
    """[S_0, ..., S_n] exactly as Svals/nextS/rowStep of Height.lean.
    strict=True replaces `H <= 10^6 N` by `<` (to see what the threshold equality is worth)."""
    S = [0]
    for j in range(1, n + 1):
        prev = S[::-1]                       # [S_{j-1}, ..., S_0]
        acc = prev[0] + hgt(b, j - 1, prev[0]) // 10 ** 6
        for r, N, B in grid:
            if 1 <= r <= j:
                h = hgt(b, j - r, prev[r - 1])
                if (h < 10 ** 6 * N) if strict else (h <= 10 ** 6 * N):
                    acc = min(acc, prev[r - 1] + B)
        S.append(acc)
    return S


def S_signed(b, grid, n):
    """The same with signed heights, as arc() of X/cycles.py."""
    S, h = [0], [b * 10 ** 6]
    for j in range(1, n + 1):
        cand = [S[j - 1] + h[j - 1] // 10 ** 6]
        for r, N, B in grid:
            if j >= r and h[j - r] <= N * 10 ** 6:
                cand.append(S[j - r] + B)
        S.append(min(cand))
        h.append((b - j) * 10 ** 6 + j + 584963 * S[j])
    assert min(h) >= 0, "negative height"
    return S


def arc_bound(b, t, grid, m=M):
    S = S_lean(b, grid, m)
    A = max(S[1:m + 2 - t])                  # 1 <= l <= M + 1 - t
    Bm = max(S[1:m // 2 + 1]) if m // 2 >= 1 else 0
    return A + (t - 1) * Bm


def cost_bound(m, c, tests):
    if not tests:
        return Q(m, 2 ** c)
    (b, t), rest = tests[0], tests[1:]
    return max(t - 1, 0) * (Q(1, 2 ** c) - Q(1, 2 ** b)) + cost_bound(m, b, rest)


# ---------------------------------------------------------------- Farey
def neighbours(limit, start=(2, 1, 1, 1)):
    """Plain mediants from 1/1 < delta < 2/1 until b + e >= limit; returns (a, b, c, e) with
    c/e < delta < a/b."""
    a, b, c, e = start
    while b + e < limit:
        p, k = a + c, b + e
        if Q(p, k) > DELTA_Q:
            a, b = p, k
        else:
            c, e = p, k
    return a, b, c, e


def cuts_of(variant, kf=KF):
    out = []
    for i, (lo, tests) in enumerate(variant):
        hi = variant[i + 1][0] if i + 1 < len(variant) else kf
        out.append((lo, hi, *neighbours(hi), tests))
    return out


def cut_ok(cut, grid, m=M, verbose=False):
    lo, hi, a, b, c, e, tests = cut
    ok = (a * e - b * c == 1 and b * D_HI < a and c < e * D_LO and hi <= b + e)
    mono = all(x <= y for x, y in zip([71] + [bt[0] for bt in tests], [bt[0] for bt in tests]))
    ok = ok and mono and all(t >= 1 for _, t in tests)
    bounds = [arc_bound(bb, t, grid, m) for bb, t in tests]
    ok = ok and all(x < lo for x in bounds)
    cost = cost_bound(m, 71, tests)
    lower = LN2_LO * (a - b * D_HI)
    ok = ok and cost <= lower
    if verbose:
        print(f"  K in [{lo}, {hi}): neighbours {c}/{e} < delta < {a}/{b}")
        for (bb, t), x in zip(tests, bounds):
            print(f"    test b={bb} t={t}: arc bound {x} < {lo}: {x < lo}  (margin {float((lo - x) / lo):.3%})")
        print(f"    2^71 * cost = {float(cost * 2 ** 71):.6g}  <=  2^71 * 0.6931471803 (a - b deltaHi80) = "
              f"{float(lower * 2 ** 71):.6g}: {cost <= lower}")
    return ok


def cover_ok(cuts, kf=KF):
    return cuts[0][0] <= 1 and all(x[1] == y[0] for x, y in zip(cuts, cuts[1:])) and cuts[-1][1] >= kf


# ---------------------------------------------------------------- Marshall's ceilOK
src_eff = (MARSHALL / "EffMeasure.lean").read_text()
SEGS = [tuple(map(int, t)) for t in re.findall(r"⟨(\d+), (\d+), (\d+), (\d+)⟩", src_eff)]
assert len(SEGS) == 73
DELTA_UP = Q(1584962501, 10 ** 9)


def ceil_ok(m, kf):
    gc = sum(DELTA_UP ** d for d in range(m))
    gc = gc.numerator // gc.denominator + 1                  # ratCeil
    L = kf
    for a, b, c, d in SEGS:
        if b + d <= L:
            continue
        V = min(L // gc, 1024)
        if not (0 < b and 0 < d and c * b - a * d == 1 and Q(a, b) <= D_LO and D_HI < Q(c, d)
                and 1 <= V and 2 * m < LN2_LO * L * (Q(c, d) - D_HI) * 2 ** V):
            return False
        L = b + d
    V = min(L // gc, 1024)
    return 10 ** 36 <= L and 1 <= V and 2 * m <= V * (LN2_LO - Q(gc, 2 ** 80))


# ---------------------------------------------------------------- main
def main():
    write = "--write" in sys.argv
    print("delta enclosure ok; ln2 lower bound ok")
    # recursion agrees with the signed version
    for b in (74, 75, 88, 112, 120, 400):
        assert S_lean(b, G117, M) == S_signed(b, G117, M), b
    print("recursion: truncated = signed for b in 74, 75, 88, 112, 120, 400 (no negative H)")
    for name, variant in (("K1 (Lean)", K1), ("E original", ORIG)):
        cuts = cuts_of(variant)
        print(name, "cover", cover_ok(cuts))
        assert cover_ok(cuts)
        for cut in cuts:
            assert cut_ok(cut, G117, verbose=True), cut
    # Marshall's ceiling
    bad = [m for m in range(1, M + 1) if not ceil_ok(m, KF)]
    assert not bad, bad
    print("ceilOK m 10^26 for m = 1..117: all true")
    assert not ceil_ok(117, 10 ** 25) and not ceil_ok(114, 10 ** 25)
    print("ceilOK 117 10^25 and ceilOK 114 10^25: false (so 10^26 is not arbitrary)")

    # ------------------------------------------------ negative controls
    cuts = cuts_of(K1)
    neg = {}
    neg["without (3, 2141, 2159)"] = all(cut_ok(c, [r for r in G117 if r[1] != 2141]) for c in cuts)
    neg["M = 118, same data"] = all(cut_ok(c, G117, m=118) for c in cuts)
    neg["every b raised by 1"] = all(cut_ok((lo, hi, a, b, c, e, [(x + 1, t) for x, t in ts]), G117)
                                     for lo, hi, a, b, c, e, ts in cuts)
    neg["every t lowered by 1 (t >= 1)"] = all(
        cut_ok((lo, hi, a, b, c, e, [(x, max(t - 1, 1)) for x, t in ts]), G117)
        for lo, hi, a, b, c, e, ts in cuts if ts)
    neg["neighbours of the previous cut"] = all(
        cut_ok((lo, hi, *cuts[i - 1][2:6], ts), G117)
        for i, (lo, hi, a, b, c, e, ts) in enumerate(cuts) if i > 0)
    neg["cover from 2 instead of 1"] = cover_ok([(2,) + cuts[0][1:]] + cuts[1:])
    neg["last cut ends at 10^25"] = cover_ok(cuts_of(K1, 10 ** 25)[:-1] + [cuts[-1][:1] + (10 ** 25,) + cuts[-1][2:]])
    for k, v in neg.items():
        print("negative control:", k, "->", "PASSES (bad)" if v else "fails as expected")
        assert not v, k
    # each single row of G: is it removable in the Lean variant?
    removable = [row for row in G117 if all(cut_ok(c, [r for r in G117 if r != row]) for c in cuts)]
    print("rows of G removable one at a time in variant K1:", removable)
    # threshold equality: what if the grid condition were strict?
    same = all(S_lean(b, G117, M, strict=True) == S_lean(b, G117, M) for b in (74, 75, 112))
    print("strict '<' instead of '<=' in the grid condition changes S:", not same)

    # 119 and 122 (finite part, Kf = 10^27; the tail is Ceil200.lean in Lean)
    c27 = cuts_of(K1, KF122)
    assert cover_ok(c27, KF122)
    assert all(cut_ok(c, G117 + H119, m=119) for c in c27)
    assert all(cut_ok(c, G122, m=122) for c in c27)
    assert not all(cut_ok(c, G122, m=123) for c in c27)
    assert not all(cut_ok(c, G117 + H119, m=120) for c in c27)
    print("K1 cuts to 10^27: 119 with G + loose H, 122 with the 22 rows of E2 pass; 123, 120 fail")
    if write:
        write_lean(cuts)
        write_lean122(c27)


def lean_cut(cut):
    lo, hi, a, b, c, e, tests = cut
    ts = ", ".join(f"({x}, {t})" for x, t in tests)
    return f"  ⟨{lo}, {hi}, {a}, {b}, {c}, {e}, [{ts}]⟩"


def write_lean(cuts):
    g2 = ", ".join(f"({n}, {b})" for r, n, b in G117 if r == 2)
    g3 = ", ".join(f"({n}, {b})" for r, n, b in G117 if r == 3)
    body = ",\n".join(lean_cut(c) for c in cuts)
    body_e = ",\n".join(lean_cut(c) for c in cuts_of(ORIG))
    out = f"""import MCycles.R2.Cuts

/-!
# Round 2 · K · data for `m ≤ 117` (generated by `research/round2/K-lean/cuts.py --write`)

Data only. `G2_117`, `G3_117` are the 13 two-rise and 8 three-rise rows of `grids.json["117"]` of X
(commit `f4b26d0`); `grid117` joins them as rows `(r, N, B)`. The cuts are the variant K1 of X
(heights 74, 75, 112) with the last cut ending at `10²⁶`, above which Marshall's `ceilOK`
applies. Everything is checked by the kernel in `MCycles/R2/Main117.lean`.
-/

namespace MCycles.R2

/-- The two-rise rows `(N, B)` of `G`. -/
def G2_117 : List (ℕ × ℕ) := [{g2}]

/-- The three-rise rows `(N, B)` of `G`. -/
def G3_117 : List (ℕ × ℕ) := [{g3}]

/-- `G` as rows `(r, N, B)`. -/
def grid117 : List (ℕ × ℕ × ℕ) :=
  G2_117.map (fun e => (2, e.1, e.2)) ++ G3_117.map (fun e => (3, e.1, e.2))

/-- The cuts of `1 ≤ K < 10²⁶` (variant K1). -/
def cuts117 : List Cut := [
{body}]

/-- For comparison: the cuts of E's original variant (heights 74, 75, 88, 120, 400), cut at `10²⁶`. -/
def cutsE117 : List Cut := [
{body_e}]

end MCycles.R2
"""
    path = ROOT / "lean/MCycles/R2/Data117.lean"
    path.write_text(out)
    print("wrote", path.relative_to(ROOT))


def write_lean122(cuts):
    pairs = lambda rows, r: ", ".join(f"({n}, {b})" for rr, n, b in rows if rr == r)
    new3 = [x for x in G122 if x[0] == 3 and x not in G117]
    old3 = [x for x in G122 if x[0] == 3 and x in G117]
    body = ",\n".join(lean_cut(c) for c in cuts)
    out = f"""import MCycles.R2.Cuts

/-!
# Round 2 · K · data for `m ≤ 119` and `m ≤ 122` (generated by `research/round2/K-lean/cuts.py --write`)

`E122_*` are the 22 rows of `grids.json["122"]` of X (= E2 of E): 11 two-rise and 3 three-rise rows
also in `G`, and the **new, unproved** rows `E122_3new` (sharp `H` and `(2228, 2246)`) and `E122_4`
(`J` and `(201, 221)`, `(326, 349)`). `H119` are the two loose three-rise rows of B. The cuts are those
of `Data117.lean` with the last one extended to `10²⁷`.
-/

namespace MCycles.R2

def E122_2 : List (ℕ × ℕ) := [{pairs(G122, 2)}]
def E122_3old : List (ℕ × ℕ) := [{", ".join(f"({n}, {b})" for r, n, b in old3)}]
def E122_3new : List (ℕ × ℕ) := [{", ".join(f"({n}, {b})" for r, n, b in new3)}]
def E122_4 : List (ℕ × ℕ) := [{pairs(G122, 4)}]
def H119 : List (ℕ × ℕ) := [{pairs(H119, 3)}]

def grid122 : List (ℕ × ℕ × ℕ) :=
  E122_2.map (fun e => (2, e.1, e.2)) ++ (E122_3old ++ E122_3new).map (fun e => (3, e.1, e.2)) ++
    E122_4.map (fun e => (4, e.1, e.2))

/-- The cuts of `1 ≤ K < 10²⁷` (variant K1). -/
def cuts122 : List Cut := [
{body}]

end MCycles.R2
"""
    path = ROOT / "lean/MCycles/R2/Data122.lean"
    path.write_text(out)
    print("wrote", path.relative_to(ROOT))


if __name__ == "__main__":
    main()
