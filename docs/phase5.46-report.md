# Phase 5.46: is the sort-merge join practical in the Lean kernel? (kernel micro-benchmark)

**Outcome B (partial gain).** A kernel micro-benchmark of the three building blocks of the Phase 5.45 sort-merge
join (SMJ), 36 theorems, all `decide +kernel`, ran in two normal `lean-dev.yml` runs. Run 1
([49535065544](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49535065544)) evidences 18 of the 36
theorems; the other 18 were cut from the log by the workflow's `tail -60`. Run 2
([49542716006](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49542716006), same theorems, one
theorem per file) **evidences all 36 in its log**: each one has its `#print axioms` line in the right file, uses
only whitelisted axioms (`propext` or none) and has a kernel time; the four negative controls evaluate to `false`
as they must. Measured kernel costs, as intervals over both runs (the two runs ran on different runners and
differ by up to 1.8× for the same theorem): **41–75 µs per element per merge-sort level** (4-tuples),
**26–46 µs per iteration of the merge step** (Nat keys; 21–38 µs per consumed element), **0.29–0.82 ms per entry
for the pigeonhole validation with the payload c_K = 3^{−K} mod 2^W** (0.08–0.16 ms without the payload),
**0.34–3.5 ms per pair for the range test** with packed-table lookups. Put into the Phase 5.45 model (heuristic,
extrapolated 100–300× beyond the measured sizes), the kernel-sorted variant costs 1.1–3.3·10³ s at N = 845
(Join3: 1,689 s) and 2.9–9.7·10³ s at N = 1,371 (Join3: 9,297 s). **At both points the interval Join3 / SMJ
contains 1** (0.51–1.61 and 0.96–3.17): the model shows neither a clear gain nor a clear loss, and the Join3
numbers are whole-file times from other runners, not kernel times (§4). That is why the outcome is B, not A.
Nothing here is a finished `Join5` and nothing is an asymptotic speed-up.

Scope: no m = 115, no large certificates, no publication, PR #48 untouched, no change of a workflow, setting or
permission, no manual dispatch. Lean did not run in the cloud session (no toolchain); both CI runs were started by
normal pushes of benchmark files to the `mc/` branch (run 2: the one push approved for the review fix). Labels:
**kernel-checked (log)** = the theorem's `#print axioms` line is in the log, in its own file's section, with
whitelisted axioms and a kernel time (`parse_log.py`); **not in log** = neither success nor failure nor time is
visible; **finite computation** = Python; **heuristic** = model or extrapolation.

## 0. Review fix (task T-20261215-1332): result per point

1. **Merge-step normalisation fixed.** `mcnt` moves both pointers on an equal pair, so the merge of
   `genD 2 n` and `genD 3 n` does |A ∪ B| = 2n − (⌊2(n−1)/6⌋ + 1) iterations: **1,666 at n = 10³ and 16,666 at
   n = 10⁴**, not 1,999 / 19,999. `gen_bench.mcnt_trace` now counts every operation of one evaluation (same
   branch order as the Lean definition) and `mcnt_closed_form` gives the closed form; both are in
   `expected.json` and are tested (`tests/test_phase546.py`, which also has an independent simulator):

   | n | iterations | key comparisons (`beq` + `blt`) | consumed elements | equal pairs | terminal call |
   |---|---|---|---|---|---|
   | 10³ | 1,666 | 2,998 (1,666 + 1,332) | 2,000 | 334 | 1 |
   | 10⁴ | 16,666 | 29,998 (16,666 + 13,332) | 20,000 | 3,334 | 1 |

   With the run-1 times (71.4 ms, 767 ms): **42.86 and 46.02 µs per iteration**, 35.70 / 38.35 µs per consumed
   element, 23.8 / 25.6 µs per key comparison. Run 2: 26.4 / 25.6 µs per iteration. The times include generating
   both key lists in the kernel. The earlier "36–38 µs per merge step" was in fact the time per *consumed
   element*, mislabelled. In the model the merge term multiplies Phase 5.45's `merge_steps`, which counts
   consumed elements, so the lower end of that term changed by < 0.1 %; the run-1 model ratios are unchanged at
   the precision shown (0.51–0.99 and 0.96–1.95). The model now also uses run 2 (point 3, §4).
2. **Evidence.** Run 1 = run 49535065544, job 152509089872, event `push`, 2026-12-15 12:00:33–12:07:13 UTC,
   checkout 95cb2e5f32dcd8eadb5859bff21a784b2fca1980. Its 11 benchmark files are byte-identical in 95cb2e5 and in
   the PR head at review time (de1c81f; `git diff 95cb2e5 de1c81f -- lean/` is empty), and `gen_bench.py --check`
   regenerates them and compares their sha256. Its log shows 18 of 36; **the other 18 are not evidenced by run 1,
   neither as passed nor as failed** (the first version of this report said they "ran"; no log shows that, and
   the claim is withdrawn). Run 2 = run 49542716006, job 152535865259, `push` of fc31c79, 2026-12-15
   12:43:28–12:50:28 UTC: one theorem per file (36 files `lean/dev/SMJ46s_NN_<name>.lean`; definitions, literals
   and theorem text unchanged, only the literals a theorem does not use left out), so `tail -60` keeps
   everything needed (largest file section: 60 lines, each with the axioms line and the kernel time). **36 of 36
   evidenced**, no error line, no unexpected declaration. The green workflow status alone guarantees nothing (the
   step ends in `|| true`); the evidence is the parsed log. Both full job logs and the extracted dev steps are
   saved, and `verify.py` checks that each saved dev step equals its job log with timestamps cut.
3. **CPU vs wall corrected.** `lean-dev.yml` filters the `User time` and `System time` lines of `/usr/bin/time`,
   so run 1 has **no CPU figure**: its "2 min 51 s" is the summed *wall clock* of the new files (12:03:55–12:06:46
   UTC), not CPU time as the first version said. Run 2 adds one `#eval` at the end of each file that prints
   `/proc/self/stat`; the user + system ticks of the Lean process up to that point sum to **141 s CPU** for the 36
   files (wall 219 s). Not included: the `lake env` wrapper and process exit. The old "elaboration = wall −
   kernel" figure is relabelled **rest of the wall clock** (wall − kernel type checking − start-up): it contains
   parsing, elaboration and other overhead and is not a pure elaboration time. The Join3 baselines are
   whole-file / whole-module times, not the same quantity as the SMJ kernel times; §4 states this and no longer
   names a crossover point. The growth of the range-test cost with n is reported as measured and **not**
   attributed to a cache.
4. **`parse_log.py` / `verify.py` hardened.** A theorem is evidenced only if its axioms line occurs exactly once,
   in the file that `expected.json` assigns to it, all axioms are in the whitelist {`propext`, `Classical.choice`,
   `Quot.sound`} (anything else, e.g. `sorryAx`, fails), a kernel time is found between the previous theorem and
   this one, and the file section has no `error` line. Missing, empty or section-less logs end with exit code 2
   and write nothing. 15 unit tests (`tests/test_phase546.py`, picked up by the existing `unittest discover` in
   `tests.yml`): good log, missing log, empty or garbage log, truncated log, forbidden axiom, duplicate, wrong
   file, missing kernel time, no time borrowed from the previous theorem, error line, unexpected name, both
   saved logs (run-2 log read with the run-1 file assignment counts nothing), the mcnt counts.
5. **This section and §2–§8** give the per-point result, the commands, the limits and the gaps.

## 1. What was built

`results/phase5.46/gen_bench.py` writes the Lean benchmark and `expected.json`. Every expected value is computed
twice: by a line-by-line Python transliteration of the Lean definitions (same fuel, same fold order) and by
independent code (`sorted`, `pow`, Phase 5.45 `smj.build_S`, `smj.validate_S`, `smj.range_test`); the two must
agree. The Lean code imports nothing but `Init`, uses only `Nat.rec`/`List.rec`/`List.casesOn` and the kernel's GMP
operations on `Nat` (the Join3 pattern), and is checked by the workflow's grep (no `sorry`, `native_decide`,
`implemented_by`, axioms, `unsafe`, `extern`, `skipKernelTC`, `run_cmd`, `addDecl`). The only `#eval` (run-2
layout) reads `/proc/self/stat` after the theorem and takes no part in any proof. Every loop forces its
accumulator before the tail call.

Two layouts of the same 36 theorems: the **run-1 layout** (11 files `SMJ46_*.lean`, several theorems per file;
now only in git at 95cb2e5, regenerated in memory by `--check`) and the **run-2 layout** (36 files
`SMJ46s_*.lean`, now in `lean/dev`).

| run-1 file | what the kernel does | sizes | exact result checked |
|---|---|---|---|
| `SMJ46_0Import` | one trivial check | – | start-up baseline |
| `SMJ46_1Gen` | generate n entries (cls, rv, K, l1) with realistic key ranges, checksum | 100, 10³, 10⁴ | order-dependent checksum mod 2⁶¹ − 1 |
| `SMJ46_2Sort` | the same, plus a structural bottom-up merge sort with fuel (⌈log₂ n⌉ levels) | 100, 10³, 10⁴ | checksum of the sorted list (= Python `sorted`); negatives: wrong checksum, one level too few |
| `SMJ46_3Merge` | two-pointer merge step of the join on two decreasing key lists (2i, 3j) | 2 × (100, 10³, 10⁴) | exact match count; negative: count + 1 |
| `SMJ46_4/5/6Valid*` | pigeonhole validation of a **complete real field index S** of Phase 5.45 (N = 6, 30, 114; w0 = 20, wext = 5): V1 count, V2 strict order, V3 entry. `v0` = without payload; `vP` = payload c_K by square-and-multiply; `vG` = payload by one big power | 106, 1,078, 9,016 entries; W = 845 (all), 325 and 1,371 (1,078) | `true` + checksum of all payloads; negative: one wrong field value |
| `SMJ46_7/8Range*` | range test (Lemma R) on **real emitted pairs** of the join (wext = 0) with c_k from a packed table built in the kernel (`cOf` of Join3) | N = 325 (W = 750): 100, 10³, 9,000; N = 845 (W = 1,802) and 1,371 (W = 2,850): 10³ | checksum of the passing pairs; negative: wrong checksum; `tbl_N` = table setup alone |

10⁵ was not run (not needed for this review).

## 2. What the runs show

| | run 1 | run 2 |
|---|---|---|
| run / job | 49535065544 / 152509089872 | 49542716006 / 152535865259 |
| commit checked out | 95cb2e5 (run-1 layout) | fc31c79 (run-2 layout) |
| time (UTC, 2026-12-15) | 12:00:33–12:07:13 | 12:43:28–12:50:28 |
| runner | ubuntu-26.04, Azure eastus2 | ubuntu-26.04, Azure centralus |
| theorems evidenced | 18 of 36 | **36 of 36** |
| wall clock of the new files (sum of `/usr/bin/time`) | 171 s | 219 s |
| CPU of the new files | not recorded | 141 s (Lean process, `/proc`, up to the `#eval`) |
| other dev files (GridTest, ShapesSplit), wall | 26.8 s | 19.2 s |
| build step (Join3 etc.), user + system CPU | 202 s | 163 s |

Kernel time = the profiler line "type checking took …" of the auxiliary lemma that `decide +kernel` sends to the
kernel. In run 2 the wall clock and CPU are per file, i.e. per theorem, and include the start-up (about 1 s wall,
0.2 s CPU).

| theorem | n | W | kernel s, run 1 | kernel s, run 2 | wall s, run 2 | CPU s, run 2 |
|---|---|---|---|---|---|---|
| `imp_base` | | | 0.000154 | 0.0000975 | 1.02 | 0.19 |
| `gen_100` / `gen_1000` / `gen_10000` | 10², 10³, 10⁴ | | – / 0.0543 / 0.722 | 0.00316 / 0.0297 / 0.466 | 1.04 / 1.09 / 1.54 | 0.21 / 0.24 / 0.68 |
| `sort_100` / `sort_1000` / `sort_10000` | 10², 10³, 10⁴ | | – / 0.718 / 11.2 | 0.0232 / 0.435 / 9.11 | 1.07 / 1.54 / 10.17 | 0.23 / 0.64 / 9.31 |
| `sort_100_neg_hash` / `_neg_lev` (must be false) | 10² | | – / – | 0.0214 / 0.0125 | 1.10 / 1.05 | 0.24 / 0.22 |
| `merge_100` / `merge_1000` / `merge_10000` | 10², 10³, 10⁴ | | – / 0.0714 / 0.767 | 0.00441 / 0.0440 / 0.427 | 1.05 / 1.10 / 1.48 | 0.20 / 0.25 / 0.62 |
| `merge_100_neg` (must be false) | 10² | | – | 0.00471 | 1.06 | 0.21 |
| `v0_106` / `vP_106` / `vG_106` | 106 | 845 | – / – / 0.032 | 0.00743 / 0.0343 / 0.0196 | 1.13 / 1.21 / 1.17 | 0.30 / 0.34 / 0.31 |
| `vP_106_W845_neg` (must be false) | 106 | 845 | 0.0245 | 0.0159 | 1.20 | 0.30 |
| `v0_1078` / `vP_1078` / `vG_1078` | 1,078 | 845 | – / 0.728 / 0.445 | 0.0900 / 0.457 / 0.317 | 2.31 / 2.42 / 2.29 | 1.40 / 1.95 / 1.81 |
| `vP_1078` / `vG_1078` | 1,078 | 325 | – / – | 0.551 / 0.340 | 2.73 / 2.41 | 2.23 / 1.94 |
| `vP_1078` / `vG_1078` | 1,078 | 1,371 | 0.740 / 0.465 | 0.443 / 0.286 | 2.31 / 2.21 | 1.86 / 1.67 |
| `v0_9016` / `vP_9016` / `vG_9016` | 9,016 | 845 | – / 7.41 / 5.05 | 1.43 / 6.46 / 4.01 | 39.7 / 40.1 / 38.7 | 14.4 / 24.8 / 19.1 |
| `tbl_325` / `tbl_845` / `tbl_1371` (setup alone) | | 750 / 1,802 / 2,850 | – / – / – | 0.0207 / 0.189 / 0.863 | 1.11 / 1.24 / 1.88 | 0.23 / 0.39 / 1.06 |
| `range_325_100` / `_neg` (neg must be false) | 100 | 750 | – / – | 0.0348 / 0.0345 | 1.19 / 1.20 | 0.32 / 0.33 |
| `range_325_1000` / `range_325_9000` | 10³ / 9·10³ | 750 | 0.465 / 31.6 | 0.335 / 17.3 | 2.27 / 39.6 | 1.74 / 46.1 |
| `range_845_1000` | 10³ | 1,802 | – | 0.866 | 2.70 | 2.17 |
| `range_1371_1000` | 10³ | 2,850 | 2.27 | 1.58 | 3.59 | 2.96 |

(– = not in the run-1 log.) Axioms: `propext` for all `gen`, `sort` and `vP` theorems, none for the others;
identical in both runs wherever both logs show them.

Per-item values: sort 66 / 75 µs (run 1) and 41 / 62 µs (run 2) per element per level at n = 10³ / 10⁴;
validation with payload 0.29–0.82 ms per entry, without payload (`v0`, run 2) 0.08–0.16 ms; the W dependence is
within run-to-run noise (W = 1,371 against 845: +1.6 / +4.5 % in run 1, −3 / −10 % in run 2; W = 325 is not
faster); range test incl. table 0.34–3.5 ms per pair; without the separately measured table (run 2) 0.31
(N = 325, 10³ pairs), 1.92 (N = 325, 9·10³), 0.68 (N = 845) and 0.72 ms (N = 1,371) per pair.

**Run-to-run spread.** For every theorem in both logs, run 2 took 0.55–0.87× the kernel time of run 1
(range_325_9000: 17.3 s against 31.6 s). The runners were in different Azure regions; their CPU model is not in
the log. All constants below are therefore intervals over both runs; one run is not a precise measurement.

**Rest of the wall clock for literal certificates** (wall − cumulative kernel type checking − start-up
baseline, per literal entry): 5.7 ms (run 1, 9,016-entry file with three theorems), 3.6–4.1 ms (run 2, three
9,016-entry files), 3.65 ms (run 1) and 2.35 ms (run 2) for the 9,000-pair file. This holds parsing, elaboration,
other profiler categories and process overhead; it is not a profiler line for elaboration. In every literal file
it is larger than the kernel time. Max RSS up to 2.1 GB (sort 10⁴) and 3.0 GB (range at N = 1,371).

**CPU vs wall.** In run 2 the Lean CPU is below the wall clock for most files (start-up of `lake env`; for the
three 9,016-entry files 14–25 s CPU against 39–40 s wall, which is not explained) and above it for
`range_325_9000` (46 s CPU, 39.6 s wall; the Lean process runs several threads). No complete CPU figure of the job
exists: the build step's user + system time is printed (163 s), the dev step's is filtered by the workflow.

## 3. The hypotheses of Phase 5.45, checked against the measurements

| hypothesis (5.42/5.45) | measured (both runs) | verdict |
|---|---|---|
| α = 30–75 µs per kernel list step (Join4, 5.42) | 26–46 µs per merge iteration, 30–72 µs per generated entry, 41–75 µs per element and level in the sort | **confirmed in order of magnitude** |
| sort: 3 steps × α per entry per level (90–225 µs) | 41–75 µs per entry per level (n = 10³, 10⁴) | **too pessimistic by 1.2–5.6×** |
| payload: 5 steps × α per entry (150–375 µs) | full V1–V3 with payload 0.29–0.82 ms per entry | **too optimistic by up to 5.5×** (0.8–5.5×) |
| merge: 5 steps × α per merge step (150–375 µs) | 26–46 µs per iteration (21–38 µs per consumed element), Nat keys | **too pessimistic by 3.3–15×** (tuple keys not measured directly) |
| range: 5 steps × α per pair (150–375 µs) | 0.34–3.5 ms per pair incl. table, 0.31–1.9 ms without | **too optimistic by 0.9–23×**; per-pair cost grows with n |
| big-number (bit) cost negligible against steps | validation: no W effect beyond noise; range: per-pair cost higher at N = 845 / 1,371 than at 325 | **true for the payload; not true for the range test with packed tables** |
| merge sort is Θ(E log E) steps | per element and level 66 → 75 µs (run 1), 41 → 62 µs (run 2) from 10³ to 10⁴ | **slightly superlinear per item**; holds up to 10⁴, not tested beyond |

The rise of the range cost with n (per pair without table, N = 325: 0.31 → 1.92 ms from 10³ to 9·10³ pairs in
run 2; ×7.6 incl. table in run 1) is **measured and not explained**. This report makes no claim about its cause.

## 4. The cost model with the measured constants (heuristic)

`results/phase5.46/model.py` keeps the structure of `phase5.45/estimate.py` and the counts of `phase5.45/bench.json`
(F, Q, merge steps = consumed elements, raw pairs, pairs), and replaces the assumed constants by the intervals
above (min and max over both runs and all sizes). Two variants:

* **K (the kernel sorts, empty certificate):** E = F + 2Q entries generated in the kernel (cost between `gen` and
  the full per-entry check `valid`), merge sort with ⌈log₂ E⌉ levels, merge steps and raw pairs (from 21 µs per
  consumed element up to the sort constant 75 µs), range test per emitted pair (0.34–3.5 ms).
* **C (untrusted sorted certificate, pigeonhole validation):** kernel E × 0.29–0.82 ms + merge + range, **plus**
  the rest of the wall clock of a literal certificate of E entries at 2.4–5.7 ms each.

| N | wext | E | sort s | entries s | merge s | range s | **K total s** | C kernel s | C rest of wall s | Join3 s (whole file / modules) | Join3 / K |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 845 | 0 | 1.09·10⁶ | 928–1,710 | 32–896 | 32–113 | 59–614 | **1,050–3,340** | 411–1,620 | 2,570–6,190 | 1,689 | 0.51–1.61 |
| 845 | 10 | 1.10·10⁶ | 935–1,730 | 33–903 | 185–647 | 56–585 | 1,210–3,860 | 563–2,140 | 2,590–6,240 | 1,689 | 0.44–1.40 |
| 1,371 | 0 | 2.85·10⁶ | 2,540–4,690 | 85–2,340 | 93–324 | 220–2,310 | **2,940–9,660** | 1,150–4,970 | 6,700–16,200 | 9,297 | 0.96–3.17 |
| 1,371 | 11 | 2.86·10⁶ | 2,550–4,710 | 85–2,350 | 525–1,840 | 148–1,550 | 3,310–10,500 | 1,510–5,740 | 6,740–16,300 | 9,297 | 0.89–2.81 |

With run 1 alone the ratios at wext = 0 are 0.51–0.99 / 0.96–1.95 (as in the first version), with run 2 alone
0.64–1.61 / 1.25–3.17. Reading, with the limits stated:

* **Sort dominates variant K.** About 21–22 levels × 41–75 µs per entry: 0.9–1.6 ms per entry, against
  0.29–0.82 ms for the pigeonhole check of one entry. In kernel time alone variant C is the cheaper one.
* **But a literal certificate costs more wall time than its kernel check** (2.4–5.7 ms per entry, rest of wall).
  Whether a packed numeric certificate avoids this is **not measured**.
* **Against Join3: no conclusion either way.** At N = 845 and at N = 1,371 the interval Join3 / K contains 1.
  The comparison is between unlike quantities: the Join3 numbers are the user CPU time of one whole file
  (N = 845, Phase 5.42 run 48087768592) and a sum of 100 module times (N = 1,371), both including parsing and
  elaboration of the packed certificates and measured on other runners; the SMJ numbers are profiler kernel
  times (variant K has no certificate to elaborate). The first version named a crossover near N ≈ 850–1,400;
  with the run-to-run spread and the mixed baselines **no crossover can be placed**. A fair test would run Join3
  and the SMJ building blocks on the same runner in the same job.
* **Scope of the extrapolation:** measured n ≤ 10⁴; the model uses E ≈ 1.1·10⁶ and 2.9·10⁶, a factor 100–300
  beyond. The per-item costs rose with n in every series; the model takes the measured interval and does not
  extrapolate that rise. The branches shared with Join3 (`k1Loop`, `kTail`, `yOK`) are in neither side.
* **No asymptotic claim.** Θ(E log E)-like behaviour of the sort is seen up to 10⁴ only; the Phase 5.45 condition
  P_raw = o(w0·N³) for an asymptotic gain is untouched.

## 5. Corrections of older figures

* `docs/phase5.42-report.md` §8: "about 2·10⁵ CPU years" for Join3 at N = 38,243 is replaced by about 220 CPU
  years (2.8·10¹⁷ scanned fields × 24.8 ns) and 180–370 CPU years from the three Join3 baselines, with a pointer to
  the Phase 5.45 review (§5.2). The conclusion "far out of reach" stands.
* `BLOCKED.md` item 7: the same correction.
* `results/phase5.44/estimate.py`: a docstring note records that the 9,297 s called "generation" is the Lean module
  time of `J1371`; **no number was changed** (output byte-identical; `phase5.44/verify.py` passes).
* This revision: the merge-step unit (§0.1); "about 2.9 CPU minutes" → 2 min 51 s wall, CPU not recorded (§0.3);
  "elaboration" → rest of the wall clock (§0.3); "the other 18 ran" → not evidenced by run 1 (§0.2); the crossover
  N ≈ 850–1,400 → no crossover can be placed (§4); the cache hypothesis for the range test → removed (§3).

## 6. What could not be checked (remaining gaps)

* **Runner hardware and variance.** Two runs on two runners differ by up to 1.8×; two samples do not
  characterise the spread. Join3 was not re-measured on either runner.
* **CPU of the whole job.** The dev step's `User time` is filtered by the workflow; the `/proc` figure covers the
  Lean process up to the last `#eval` only (not `lake env`, not process exit). Run 1 has no CPU figure at all.
* **The 18 theorems missing from run 1** are evidenced by run 2 (same theorem text, other file layout), not by
  run 1; the run-1 log says nothing about them.
* **Cause of the growing range cost** and of CPU < wall for the 9,016-entry files: not investigated.
* Tuple-key merge steps were not measured separately (Nat keys only); 10⁵ entries were not run.
* `results/phase5.46/verify.py` is not in the phase loop of `.github/workflows/tests.yml` (no workflow changes
  allowed); the new unit tests in `tests/` run in the existing `unittest discover` step.

## 7. Next step (proposal)

1. If the SMJ line is continued: one job that runs Join3 (the N = 845 file) and the SMJ blocks on the same runner,
   to remove the baseline mismatch, before any design work.
2. Only if a cheaper sort or a cheap certificate format is found: compare (i) kernel sort with per-block payload,
   (ii) a packed numeric certificate with pigeonhole validation, (iii) Join3 with Lemma R replacing `tOK` (a small,
   certain gain of 1–2 %, Phase 5.45 §7). Writing `Join5.lean` is not justified by these measurements.

## 8. Reproduce

```
python3 results/phase5.46/gen_bench.py --check          # run-1 layout (sha256) and run-2 files reproduced, ~3 min
python3 results/phase5.46/parse_log.py                  # run 1 -> ci_results.json (18 of 36)
python3 results/phase5.46/parse_log.py --layout run2 results/phase5.46/ci_run_49542716006_dev.log \
        results/phase5.46/ci_results_run2.json          # run 2 -> 36 of 36
python3 results/phase5.46/model.py                      # cost model, both runs
python3 results/phase5.46/verify.py                     # all checks (--quick: about 1 s)
python3 -m unittest tests.test_phase546                 # parser and counter tests
gh api repos/Polik9000/Collatz-conjecture/actions/jobs/152535865259/logs   # raw job log of run 2 (also saved)
```

## Files

* `lean/dev/SMJ46s_NN_<name>.lean` (36 files, generated): the benchmark, run-2 layout, run by `lean-dev.yml` on
  push. The run-1 layout (`SMJ46_*.lean`, 11 files) is in git at 95cb2e5.
* `results/phase5.46/gen_bench.py`: generator, Python mirror, mcnt counter; `--check` reproduces both layouts.
* `results/phase5.46/expected.json`: every theorem with its expected value, both file assignments, mcnt counts.
* `results/phase5.46/ci_job_152509089872_full.log`, `ci_run_49535065544_dev.log`: run 1, full job log and dev step.
* `results/phase5.46/ci_job_152535865259_full.log`, `ci_run_49542716006_dev.log`: run 2, full job log and dev step.
* `results/phase5.46/parse_log.py`, `ci_results.json`, `ci_results_run2.json`: evidence extraction and validation.
* `results/phase5.46/model.py`: the cost model (heuristic).
* `results/phase5.46/verify.py`, `tests/test_phase546.py`: checks.
