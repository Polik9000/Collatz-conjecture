"""Phase 5.45 (review): a transparent, HEURISTIC kernel-time model for the sort-merge join (SMJ) against
Join3.  Nothing here is a Lean measurement of SMJ.  Standard library only; about 10 s.

Every input is listed with its source.  The output is an interval, not a prediction.

Join3 baselines (Lean kernel CPU seconds of the Join3 certificate check, all from earlier reports):
  N =   845: 1,689 s       one Join3 file, `lake build` user time            (phase5.42 report, speed table)
  N = 1,371: 9,297 s       sum of the 100 `J1371` module times               (phase5.42 report, module table)
  N = 2,141: ~114,000 s    380 `C*` modules x "roughly 300 s" (Y* not counted) (phase5.43/5.44 reports; rough)
These are the same kind of number (kernel time of the J certificates).  Phase 5.44's estimate.py calls the 9,297 s
"generation"; in the 5.42 source it is the Lean module time, so it is used here as a kernel baseline.

SMJ step model (assumptions, none measured for SMJ):
  alpha  = 30 .. 75 us per kernel list step            (phase5.42 §5, from the Join4 experiment)
  E      = F + 2Q entries (S and R2)
  sort   = 3 steps per entry per merge-sort level, ceil(log2 E) levels (structural merge sort with fuel)
  payload= 5 steps per entry (compute the field / target of the entry: a few big-number operations)
  merge  = 5 steps per merge step and per emitted (raw, before the K > k0 filter) pair
  range  = 5 steps per emitted pair (range test; upper bound: applied to raw pairs)
  exact  = 20 steps per range-test survivor
The big-number (GMP) bit cost of SMJ is O(N^3 + raw_pairs * N) bits and is NOT in the model (at N = 845 that is
~10^8 bit operations, small next to the step cost, but unmeasured).  The non-join branches of Join3 (k1Loop for
k1 >= A, kTail for l0 >= hi, yOK) are the same for both checkers and are not separated in the baselines.
"""
import json
import math
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import smj  # noqa: E402

ALPHA = (30e-6, 75e-6)
S_SORT, S_PAY, S_MERGE, S_RANGE, S_EXACT = 3, 5, 5, 5, 20
JOIN3 = {845: 1689.0, 1371: 9297.0, 2141: 380 * 300.0}



def random_per_q(N, w0, wext):
    """heuristic: expected chance matches per query before the K > k0 filter.  Fields of width class wd match
    one of the 2 targets with probability 2 / 2^wd.  About N fields per class wd < wmax (one per K, l1 <= wext)
    and about N^2/2 fields of width wmax."""
    return sum(2 * N / 2 ** (w0 + l1 - 1) for l1 in range(1, wext + 1)) + (N * N / 2) * 2 / 2 ** (w0 + wext)


def steps(F, Q, merge_steps, raw, surv):
    E = F + 2 * Q
    lev = math.ceil(math.log2(E))
    parts = dict(sort=S_SORT * E * lev, payload=S_PAY * E, merge=S_MERGE * (merge_steps + raw),
                 range=S_RANGE * raw, exact=S_EXACT * surv)
    return sum(parts.values()), parts


def counts(N, B):
    """exact F, Q, Join3 scan size at (N, B), wext = 0 (O(N) big-number operations)"""
    p = smj.Params(N, B, 0)
    F = p.nfields()
    Q = sum(p.hi(k0, p.cs[k0]) - 1 for k0 in range(1, N))
    return F, Q, smj.join3_scan(p)


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    bench = [r for r in json.load(open(os.path.join(here, "bench.json"))) if r["wext"] == 0]
    rq = [r["raw_pairs"] / r["Q"] for r in bench]
    lo_rq, hi_rq = min(rq), max(rq)
    print(f"measured raw pairs (before the K > k0 filter) per query, wext = 0: {lo_rq:.2f} .. {hi_rq:.2f}")
    print(f"measured pairs after filter and dedup per query, wext = 0: "
          f"{min(r['pairs'] / r['Q'] for r in bench):.2f} .. {max(r['pairs'] / r['Q'] for r in bench):.2f}")
    print()
    print("fit of raw pairs per query = const + random_per_q (heuristic), all bench rows:")
    print("| N | w0 | wext | measured raw/Q | random_per_q | difference |")
    print("|---|---|---|---|---|---|")
    for r in json.load(open(os.path.join(here, "bench.json"))):
        rp = random_per_q(r["N"], r["w0"], r["wext"])
        print(f"| {r['N']} | {r['w0']} | {r['wext']} | {r['raw_pairs'] / r['Q']:.3f} | {rp:.3f} | "
              f"{r['raw_pairs'] / r['Q'] - rp:.3f} |")
    print()
    print("| N | source of counts | steps (sort / payload / merge+range+exact) | SMJ model s | Join3 kernel s | Join3 / SMJ |")
    print("|---|---|---|---|---|---|")
    rows = []
    for r in bench:
        if r["N"] not in JOIN3:
            continue
        tot, parts = steps(r["F"], r["Q"], r["merge_steps"], r["raw_pairs"], r["range_pass"])
        rows.append((r["N"], "bench.json (exact)", tot, parts, JOIN3[r["N"]]))
    F, Q, scan = counts(2141, 2159)
    for label, rpq in (("F, Q exact; raw pairs %.2f Q" % lo_rq, lo_rq), ("F, Q exact; raw pairs %.2f Q" % hi_rq, hi_rq)):
        raw = rpq * Q
        tot, parts = steps(F, Q, 2 * Q + F, raw, 200)
        rows.append((2141, label, tot, parts, JOIN3[2141]))
    for N, label, tot, parts, j3 in rows:
        lo, hi = tot * ALPHA[0], tot * ALPHA[1]
        print(f"| {N} | {label} | {tot:.3g} ({parts['sort']:.2g} / {parts['payload']:.2g} / "
              f"{parts['merge'] + parts['range'] + parts['exact']:.2g}) | {lo:,.0f} .. {hi:,.0f} | {j3:,.0f} | "
              f"{j3 / hi:.2f} .. {j3 / lo:.2f} |")
    print()
    for r in bench:
        if r["N"] in JOIN3:
            print(f"Join3 ns per scanned field at N = {r['N']}: {JOIN3[r['N']] / r['join3_scan'] * 1e9:.1f}")
    print(f"Join3 ns per scanned field at N = 2141: {JOIN3[2141] / scan * 1e9:.1f} (scan {scan:.3g}; baseline rough)")
    print()
    # N = 38,243: B3 unknown here (Marshall's grid value is not in this repository); w0 is varied.
    N = 38243
    print(f"N = {N}: B3 unknown here, so w0 = B3 + 3 - N is varied.  Counts from closed forms, Q ~ F.")
    print("raw pairs per query = 1.2 (measured constant part, rounded up) + random_per_q (heuristic);")
    print("merge with one pass per width class (no trie): merge steps ~ (wext + 1) * 2Q + F")
    print("| w0 | wext | raw pairs / Q | SMJ model CPU h | ratio to Join3 (N^4 from 845 / 1371 / 2141: "
          + " / ".join(f"{JOIN3[n] * (N / n) ** 4 / 3600:.3g}" for n in sorted(JOIN3)) + " CPU h) |")
    print("|---|---|---|---|---|")
    j3 = [JOIN3[n] * (N / n) ** 4 / 3600 for n in sorted(JOIN3)]
    for w0 in (10, 15, 20, 25):
        for wext in (0, 16, 24):
            wmax = w0 + wext
            Fx = sum(N + wmax - 1 - K for K in range(2, N))
            Qx = Fx  # measured Q/F = 0.94 .. 0.97 at wext = 0
            rpq = 1.2 + random_per_q(N, w0, wext)
            tot, _ = steps(Fx, Qx, (wext + 1) * 2 * Qx + Fx, rpq * Qx, 0)
            lo, hi = tot * ALPHA[0] / 3600, tot * ALPHA[1] / 3600
            print(f"| {w0} | {wext} | {rpq:.3g} | {lo:.3g} .. {hi:.3g} | {min(j3) / hi:.3g} .. {max(j3) / lo:.3g} |")
    print()
    print("CPU years for Join3 at 38,243 (N^4 from each baseline): "
          + ", ".join(f"{JOIN3[n] * (N / n) ** 4 / 3600 / 8766:.0f}" for n in sorted(JOIN3)))
    print("phase5.42 report §8 says '2.8e17 comparisons, about 2e5 CPU years'; 2.8e17 x 24.8 ns = "
          f"{2.8e17 * 24.8e-9 / 3600 / 8766:.0f} CPU years, so '2e5' is off by a factor of about 10^3.")


if __name__ == "__main__":
    main()
