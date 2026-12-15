"""Phase 5.46: the Phase 5.45 cost model of the sort-merge join (SMJ), with the step constants replaced by the
kernel times measured in two lean-dev runs (`ci_results.json` = run 49535065544, 18 of 36 theorems in the log;
`ci_results_run2.json` = run 49542716006, 36 of 36).  HEURISTIC extrapolation; standard library.

    python3 results/phase5.46/model.py

Measured quantities (Lean kernel, `decide +kernel`, profiler "type checking took", GitHub runner; only theorems with
status "kernel-checked (log)" are used).  Every constant is an interval [min, max] over both runs and all sizes;
the two runs ran on different runners and differ by up to 1.8x for the same theorem (e.g. range_325_9000: 31.6 s
vs 17.3 s), so the interval is mostly run-to-run spread, not a size effect.
  sort        per element per merge level, (sort_n - gen_n) / (n * levels), n = 10^3 (10 levels), 10^4 (14)
  gen         per element (generate in the kernel + checksum)
  merge       `mcnt` on genD 2 n / genD 3 n (Nat keys), exact counts from gen_bench.mcnt_trace (expected.json):
                n = 1000: 1666 iterations, 2000 consumed elements, 2998 key comparisons, 1 terminal call
                n = 10000: 16666 iterations, 20000 consumed elements, 29998 key comparisons, 1 terminal call
              merge_iter / merge_elem / merge_cmp = time per iteration / consumed element / key comparison; the
              time includes generating both key lists in the kernel.  (An earlier version divided by 2n - 1 =
              1999 / 19999 and called that "merge steps"; that was wrong: an equal pair moves both pointers.)
  valid       per entry, full V1-V3 with payload c_K (vG and vP, W = 845; 1,078 and 9,016 entries)
  v0          per entry, V1-V3 without payload (run 2 only)
  range       per pair incl. packed-table setup (N = 325: 10^3, 9*10^3 pairs; N = 845, 1,371: 10^3)
  range_no_tbl  the same minus the separately measured table setup tbl_N (run 2 only)
  rest_wall   per literal entry: file wall clock - cumulative kernel type checking - start-up baseline (imp_base
              file).  NOT a pure elaboration time: it holds parsing, elaboration, other profiler categories and
              process overhead.

Model (same structure as phase5.45/estimate.py, counts from phase5.45/bench.json, rows wext = 0 and wext = lg N):
  variant K (kernel sorts, empty certificate):
      E = F + 2Q entries generated in the kernel   E * [gen .. valid]            (lower: generation only; upper: the
                                                                                  full per-entry check with payload)
      sort                                         E * ceil(log2 E) * sort
      merge                                        (merge_steps + raw_pairs) * [merge_elem .. max(sort, merge_iter)]
          phase5.45 `merge_steps` counts consumed elements (plus the unconsumed tails), so the lower end is the
          measured cost per consumed element (Nat keys); the upper end is the sort constant per element and level
          (tuple keys, lt4), which is above every measured cost per iteration.
      range                                        pairs * range
  variant C (untrusted sorted certificate, pigeonhole validation):
      kernel  E * valid + merge + range as above;  plus E * rest_wall for a literal certificate.
The extrapolation goes from n <= 10^4 measured to E ~ 10^6 (N = 845) and 3*10^6 (N = 1,371): two orders of magnitude.
Within a run the per-item costs rise with n (sort, valid, range); the model takes the measured interval and does
NOT extrapolate that rise.  The output is an interval, not a prediction.
"""
import json
import math
import os

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))

# Join3 baselines (phase5.42 §2 and §8 table, phase5.45 §5.2): N = 845: 1,689 s = USER CPU time of the whole Lean
# process on one certificate file (run 48087768592; wall 9 min 4 s); N = 1,371: 9,297 s = sum of the 100 `J1371`
# module times of the build.  Both are whole-file / whole-module times (parsing + elaboration of the packed certificate
# + kernel check), not kernel-only times.  The SMJ side of the comparison is profiler kernel time (+ for variant C the
# rest-of-wall estimate of a literal certificate).  These are different quantities; the ratio is indicative only.
JOIN3 = {845: 1689.0, 1371: 9297.0}


RUNS = [("run 1 (49535065544)", "ci_results.json", {"SMJ46_6Valid9016.lean": 9016, "SMJ46_7Range325b.lean": 9000},
         "SMJ46_0Import.lean"),
        ("run 2 (49542716006)", "ci_results_run2.json",
         {"SMJ46s_24_v0_9016_W845.lean": 9016, "SMJ46s_25_vP_9016_W845.lean": 9016,
          "SMJ46s_26_vG_9016_W845.lean": 9016, "SMJ46s_31_range_325_9000.lean": 9000},
         "SMJ46s_00_imp_base.lean")]


def per_run(res, lit_files, base_file):
    """Constants (seconds per unit) of one run; only theorems with status kernel-checked (log) are used."""
    r = {t["name"]: t["kernel_s"] for t in res["theorems"] if t["status"].startswith("kernel-checked")}
    ops = {t["name"]: t["ops"] for t in json.load(open(os.path.join(HERE, "expected.json")))["theorems"]
           if t["name"] in ("merge_1000", "merge_10000")}
    c = {}
    c["sort"] = [(r["sort_1000"] - r["gen_1000"]) / (1000 * 10), (r["sort_10000"] - r["gen_10000"]) / (10000 * 14)]
    c["gen"] = [r["gen_1000"] / 1000, r["gen_10000"] / 10000]
    c["merge_iter"] = [r[k] / ops[k]["iterations"] for k in ("merge_1000", "merge_10000")]
    c["merge_elem"] = [r[k] / ops[k]["consumed"] for k in ("merge_1000", "merge_10000")]
    c["merge_cmp"] = [r[k] / ops[k]["comparisons"] for k in ("merge_1000", "merge_10000")]
    c["valid"] = [r[k] / n for k, n in (("vG_1078_W845", 1078), ("vP_1078_W845", 1078), ("vG_9016_W845", 9016),
                                        ("vP_9016_W845", 9016))]
    c["v0"] = [r[k] / n for k, n in (("v0_1078_W845", 1078), ("v0_9016_W845", 9016)) if k in r]
    c["range"] = [r[k] / n for k, n in (("range_325_1000", 1000), ("range_325_9000", 9000), ("range_845_1000", 1000),
                                        ("range_1371_1000", 1000)) if k in r]
    c["range_no_tbl"] = [(r[k] - r[t]) / n for k, t, n in (("range_325_1000", "tbl_325", 1000),
                                                           ("range_325_9000", "tbl_325", 9000),
                                                           ("range_845_1000", "tbl_845", 1000),
                                                           ("range_1371_1000", "tbl_1371", 1000)) if k in r and t in r]
    base = res["files"][base_file]["wall"]
    c["rest_wall"] = [(res["files"][f]["wall"] - res["files"][f]["cum_tc"] - base) / n for f, n in lit_files.items()]
    return c


def measured():
    """Interval [min, max] of every constant over both runs and all measured sizes."""
    per = [per_run(json.load(open(os.path.join(HERE, f))), lit, base) for _, f, lit, base in RUNS]
    c = {}
    for k in per[0]:
        v = [x for p in per for x in p[k]]
        c[k] = (min(v), max(v)) if v else None
    return c, per


def rows():
    c, _ = measured()
    sort = c["sort"]
    gen = c["gen"]
    merge = (c["merge_elem"][0], max(c["sort"][1], c["merge_iter"][1]))
    valid = c["valid"]
    rng = c["range"]
    out = []
    for b in json.load(open(os.path.join(ROOT, "results", "phase5.45", "bench.json"))):
        if b["N"] not in JOIN3:
            continue
        E = b["F"] + 2 * b["Q"]
        lev = math.ceil(math.log2(E))
        t_sort = tuple(E * lev * s for s in sort)
        t_gen = (E * gen[0], E * valid[1])
        t_merge = tuple((b["merge_steps"] + b["raw_pairs"]) * m for m in merge)
        t_range = tuple(b["pairs"] * x for x in rng)
        K = (t_sort[0] + t_gen[0] + t_merge[0] + t_range[0], t_sort[1] + t_gen[1] + t_merge[1] + t_range[1])
        t_val = tuple(E * v for v in valid)
        Ck = (t_val[0] + t_merge[0] + t_range[0], t_val[1] + t_merge[1] + t_range[1])
        Ce = tuple(E * e for e in c["rest_wall"])
        out.append(dict(N=b["N"], wext=b["wext"], E=E, lev=lev, sort=t_sort, gen=t_gen, merge=t_merge, range=t_range,
                        K=K, C_kernel=Ck, C_elab=Ce, join3=JOIN3[b["N"]]))
    return c, out


def fmt(x):
    return "%.3g–%.3g" % x


def main():
    c, rs = rows()
    _, per = measured()
    print("measured constants, s per unit (interval over both runs and all sizes):")
    for k, v in c.items():
        print("  %-13s %.3g .. %.3g   (%s)" % (k, v[0], v[1], "; ".join(
            "%s: %s" % (RUNS[i][0], ", ".join("%.3g" % x for x in p[k]) or "-") for i, p in enumerate(per))))
    print()
    print("| N | wext | E | sort | entries | merge + raw pairs | range | variant K total | variant C kernel | "
          "variant C rest of wall (literal) | Join3 module time | Join3 / K |")
    print("|---|---|---|---|---|---|---|---|---|---|---|---|")
    for r in rs:
        print("| %d | %d | %d | %s | %s | %s | %s | %s | %s | %s | %.0f | %.2f–%.2f |" % (
            r["N"], r["wext"], r["E"], fmt(r["sort"]), fmt(r["gen"]), fmt(r["merge"]), fmt(r["range"]), fmt(r["K"]),
            fmt(r["C_kernel"]), fmt(r["C_elab"]), r["join3"], r["join3"] / r["K"][1], r["join3"] / r["K"][0]))


if __name__ == "__main__":
    main()
