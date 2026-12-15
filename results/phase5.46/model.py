"""Phase 5.46: the Phase 5.45 cost model of the sort-merge join (SMJ), with the step constants replaced by the
kernel times measured in lean-dev run 49535065544 (`ci_results.json`).  HEURISTIC extrapolation; standard library.

    python3 results/phase5.46/model.py

Measured (Lean kernel, `decide +kernel`, GitHub runner, one thread; only theorems whose `#print axioms` line is in
the log are used, see parse_log.py):
  sort   per element per merge level  = (sort_n - gen_n) / (n * lev):  n = 1000: 66.4 us, n = 10000: 74.8 us
  gen    per element (generate + checksum)                              n = 1000: 54.3 us, n = 10000: 72.2 us
  merge  per merge step (Nat keys, 2n - 1 steps)                        n = 1000: 35.7 us, n = 10000: 38.4 us
  valid  per entry, full V1-V3 + payload c_K (vG .. vP, W = 845)        n = 1078: 413 .. 675 us, n = 9016: 560 .. 822 us
         W = 1371 instead of 845 (n = 1078): +4.5 % (vG), +1.6 % (vP)
  range  per pair, incl. packed-table setup and lookups                 N = 325: 465 us (1000 pairs), 3.51 ms (9000)
                                                                        N = 1371: 2.27 ms (1000 pairs)
  literal certificate elaboration (not kernel; wall minus kernel time): about 3.6 ms per pair (9000), 5.6 ms per
         field entry (9016)
Not measured / not in the log: v0 (pigeonhole without payload), W = 325, the n = 100 rows, tbl_* (setup alone).

Model (same structure as phase5.45/estimate.py, counts from phase5.45/bench.json, rows wext = 0 and wext = lg N):
  variant K (kernel sorts, empty certificate):
      E = F + 2Q entries generated in the kernel   E * [gen .. valid]            (lower: generation only; upper: the
                                                                                  full per-entry check with payload)
      sort                                         E * ceil(log2 E) * sort
      merge                                        (merge_steps + raw_pairs) * [merge .. sort]   (Nat .. tuple keys)
      range                                        pairs * range
  variant C (untrusted sorted certificate, pigeonhole validation):
      kernel  E * valid + merge + range as above;  elaboration of the literal certificate E * 3.6 .. 5.6 ms
The extrapolation goes from n <= 10^4 measured to E ~ 10^6 (N = 845) and 3*10^6 (N = 1,371): two orders of magnitude.
The measured per-item costs rise with n (sort 66 -> 75 us, valid 675 -> 822 us, range 0.47 -> 3.5 ms); the model
takes the measured interval and does NOT model that rise further.  The output is an interval, not a prediction.
"""
import json
import math
import os

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))

JOIN3 = {845: 1689.0, 1371: 9297.0}          # Lean kernel s of the Join3 certificates (phase5.42; see phase5.45 §5.2)


def measured():
    r = {t["name"]: t["kernel_s"] for t in json.load(open(os.path.join(HERE, "ci_results.json")))["theorems"]}
    c = {}
    c["sort"] = ((r["sort_1000"] - r["gen_1000"]) / (1000 * 10), (r["sort_10000"] - r["gen_10000"]) / (10000 * 14))
    c["gen"] = (r["gen_1000"] / 1000, r["gen_10000"] / 10000)
    c["merge"] = (r["merge_1000"] / 1999, r["merge_10000"] / 19999)
    c["valid"] = (r["vG_1078_W845"] / 1078, r["vP_9016_W845"] / 9016)
    c["valid_9016"] = (r["vG_9016_W845"] / 9016, r["vP_9016_W845"] / 9016)
    c["range"] = (r["range_325_1000"] / 1000, r["range_325_9000"] / 9000)
    c["range_1371"] = r["range_1371_1000"] / 1000
    c["w1371_vs_845"] = (r["vG_1078_W1371"] / r["vG_1078_W845"] - 1, r["vP_1078_W1371"] / r["vP_1078_W845"] - 1)
    c["elab"] = (3.6e-3, 5.6e-3)
    return c


def lo_hi(x):
    return (min(x), max(x))


def rows():
    c = measured()
    sort = lo_hi(c["sort"])
    gen = lo_hi(c["gen"])
    merge = (min(c["merge"]), max(c["sort"]))
    valid = lo_hi(c["valid"])
    rng = (min(c["range"]), max(max(c["range"]), c["range_1371"]))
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
        Ce = tuple(E * e for e in c["elab"])
        out.append(dict(N=b["N"], wext=b["wext"], E=E, lev=lev, sort=t_sort, gen=t_gen, merge=t_merge, range=t_range,
                        K=K, C_kernel=Ck, C_elab=Ce, join3=JOIN3[b["N"]]))
    return c, out


def fmt(x):
    return "%.3g–%.3g" % x


def main():
    c, rs = rows()
    print("measured constants (s):", {k: v for k, v in c.items()})
    print()
    print("| N | wext | E | sort | entries | merge + raw pairs | range | variant K total | variant C kernel | "
          "variant C elaboration | Join3 | Join3 / K |")
    print("|---|---|---|---|---|---|---|---|---|---|---|---|")
    for r in rs:
        print("| %d | %d | %d | %s | %s | %s | %s | %s | %s | %s | %.0f | %.2f–%.2f |" % (
            r["N"], r["wext"], r["E"], fmt(r["sort"]), fmt(r["gen"]), fmt(r["merge"]), fmt(r["range"]), fmt(r["K"]),
            fmt(r["C_kernel"]), fmt(r["C_elab"]), r["join3"], r["join3"] / r["K"][1], r["join3"] / r["K"][0]))


if __name__ == "__main__":
    main()
