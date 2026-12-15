# Phase 5.46: is the sort-merge join practical in the Lean kernel? (kernel micro-benchmark)

**Outcome B (partial gain).** A kernel micro-benchmark of the three building blocks of the Phase 5.45 sort-merge
join (SMJ) was written (`lean/dev/SMJ46_*.lean`, 36 theorems, all `decide +kernel`) and run once in the standard
`lean-dev.yml` workflow (run [49535065544](https://github.com/Polik9000/Collatz-conjecture/actions/runs/49535065544),
green, about 2.9 CPU minutes for the new files). **18 of the 36 theorems are kernel-checked with an explicit
identifier and a kernel time in the log**, among them every largest size (10⁴ sort and merge, 9,016-entry
validation, 9,000-pair range test) and one negative control. The other 18 ran, but their lines were cut by the
workflow's `tail -60`, so neither their success nor their time is visible (§2). Measured kernel costs: **66–75 µs per
element per merge-sort level** (4-tuples), **36–38 µs per merge step** (Nat keys), **0.41–0.82 ms per entry for the
full pigeonhole validation with the payload c_K = 3^{−K} mod 2^W**, **0.47–3.5 ms per pair for the range test** with
packed-table lookups. Put into the Phase 5.45 model, the kernel-sorted variant costs 1.7–3.3·10³ s at N = 845
(Join3: 1,689 s) and 4.8–9.7·10³ s at N = 1,371 (Join3: 9,297 s): **no measured regime is clearly better than
Join3**; the modelled crossover is near N ≈ 850–1,400, and the model extrapolates two orders of magnitude beyond the
measured sizes (§4). That is why the outcome is B, not A. Nothing here is a finished `Join5`.

Scope: no m = 115, no large certificates, no publication, PR #48 untouched, no change of a workflow, setting or
permission, no manual dispatch. Lean did not run in the cloud session (no toolchain); the one CI run was started by a
normal push of the benchmark files to the `mc/` branch. Labels: **kernel-checked (log)** = the `#print axioms` line of
the theorem is in the log; **prepared** = in the repository, ran in CI, not visible in the log; **finite computation**
= Python; **heuristic** = model or extrapolation.

## 1. What was built (task 1)

`results/phase5.46/gen_bench.py` writes the eleven Lean files and `expected.json`. Every expected value is computed
twice: by a line-by-line Python transliteration of the Lean definitions (same fuel, same fold order) and by
independent code (`sorted`, `pow`, Phase 5.45 `smj.build_S`, `smj.validate_S`, `smj.range_test`); the two must
agree. The Lean code imports nothing but `Init`, uses only `Nat.rec`/`List.rec`/`List.casesOn` and the kernel's GMP
operations on `Nat` (the Join3 pattern), and is checked by the workflow's grep (no `sorry`, `native_decide`,
`implemented_by`, axioms, `unsafe`, `extern`, `skipKernelTC`, `run_cmd`, `addDecl`). `#eval` is not used at all. Every
loop forces its accumulator before the tail call, so the kernel never builds a deep chain of unevaluated terms.

| file | what the kernel does | sizes | exact result checked |
|---|---|---|---|
| `SMJ46_0Import` | one trivial check | – | start-up baseline (0.96 s wall, Init only) |
| `SMJ46_1Gen` | generate n entries (cls, rv, K, l1) with realistic key ranges, checksum | 100, 10³, 10⁴ | order-dependent checksum mod 2⁶¹ − 1 |
| `SMJ46_2Sort` | the same, plus a structural bottom-up merge sort with fuel (⌈log₂ n⌉ levels) | 100, 10³, 10⁴ | checksum of the sorted list (= Python `sorted`); negatives: wrong checksum, one level too few |
| `SMJ46_3Merge` | two-pointer merge step of the join on two sorted key lists (2i, 3j) | 2 × (100, 10³, 10⁴) | exact match count; negative: count + 1 |
| `SMJ46_4/5/6Valid*` | pigeonhole validation of a **complete real field index S** of Phase 5.45 (N = 6, 30, 114; w0 = 20, wext = 5): V1 count against the closed form, V2 strict order, V3 entry. `v0` = without payload; `vP` = payload c_K by square-and-multiply; `vG` = payload by one big power; both check 3^K c ≡ 1 (mod 2^W) and recompute the bit-reversed field value | 106, 1,078, 9,016 entries; W = 845 (all), 325 and 1,371 (1,078) | `true` + checksum of all payloads; negative: one wrong field value |
| `SMJ46_7/8Range*` | range test (Lemma R) on **real emitted pairs** of the join (wext = 0) with c_k from a packed table built in the kernel (`cOf` of Join3); every passing pair plus evenly spaced failing ones | N = 325 (W = 750): 100, 10³, 9,000; N = 845 (W = 1,802) and 1,371 (W = 2,850): 10³ | checksum of the passing pairs (20, 11, 184 pass); negative: wrong checksum |

Operand sizes: the payloads are W = 325, 845, 1,371 bits (validation) and 750, 1,802, 2,850 bits (range, Phase 5.45
default W; the packed tables have N·W = 0.24, 1.5 and 3.9 Mbit). The literal certificates stay below 9,290 entries,
the largest list literal the repository had elaborated before (`ShapesSplit.lean`), to keep the single run safe; the
sort and merge lists are generated in the kernel, so 10⁴ was possible there. **10⁵ was not run** (§5).

Existing dev tests before the run (checked first, as the task asked): `GridTest` 3 s, `ShapesSplit` 22 s; a whole
push run took about 4 minutes. One normal run was therefore proportionate.

## 2. What the run shows (task 2)

`results/phase5.46/ci_run_49535065544_dev.log` is the "Run lean/dev/*.lean" step of the run (timestamps cut);
`parse_log.py` turns it into `ci_results.json`. A theorem counts as kernel-checked only if its `#print axioms` line
is in the log ("does not depend on any axioms" or "[propext]"); the line exists only if `decide +kernel` succeeded and
the declaration was added. Its time is the profiler line "type checking took …" of the auxiliary lemma that
`decide +kernel` sends to the kernel. No line of the saved log contains `error`.

| theorem | n | W | kernel s | per item |
|---|---|---|---|---|
| `gen_1000` / `gen_10000` | 10³ / 10⁴ | | 0.054 / 0.722 | 54 / 72 µs per entry |
| `sort_1000` / `sort_10000` | 10³ / 10⁴ | | 0.718 / 11.2 | 66 / 75 µs per entry per level (after the `gen` baseline) |
| `merge_1000` / `merge_10000` | 2·10³ / 2·10⁴ keys | | 0.071 / 0.767 | 36 / 38 µs per merge step |
| `vP_106_W845_neg` (negative, must be false) | 106 | 845 | 0.025 | stops at the corrupted entry |
| `vG_106_W845` | 106 | 845 | 0.032 | 0.30 ms per entry |
| `vP_1078_W845` / `vG_1078_W845` | 1,078 | 845 | 0.728 / 0.445 | 0.68 / 0.41 ms per entry |
| `vP_1078_W1371` / `vG_1078_W1371` | 1,078 | 1,371 | 0.740 / 0.465 | +1.6 % / +4.5 % against W = 845 |
| `vP_9016_W845` / `vG_9016_W845` | 9,016 | 845 | 7.41 / 5.05 | 0.82 / 0.56 ms per entry |
| `range_325_1000` / `range_325_9000` | 10³ / 9·10³ | 750 | 0.465 / 31.6 | 0.47 / 3.5 ms per pair (incl. table) |
| `range_1371_1000` | 10³ | 2,850 | 2.27 | 2.3 ms per pair (incl. table) |
| `imp_base` | – | | 0.0002 | |

**Not in the log** (ran; the workflow keeps only the last 60 lines of each file and the profiler prints about 20
lines per theorem): `gen_100`, `sort_100` and its two negatives, `merge_100` and its negative, `v0_*` (all three),
`vP_106_W845`, `vP/vG_1078_W325`, `tbl_325/845/1371`, `range_325_100` and its negative, `range_845_1000`. The
per-file "cumulative type checking" line covers them, but does not show success. Upper bounds from it: `v0_1078`
≤ 0.15 s, `v0_9016` ≤ 1.5 s (about ≤ 0.17 ms per entry), the W = 325 pair of 1,078 ≈ 1.2 s together, `tbl_845` +
`range_845_1000` + `tbl_1371` ≈ 2.3 s together.

**Setup and import, separated.** Start-up with `Init` only: 0.96 s wall per file (baseline `SMJ46_0Import`). The
literal certificates are *not* a kernel cost but cost much more than the kernel check: the 9,016-entry file took
66.2 s wall against 14.0 s of kernel time, the 9,000-pair file 65.4 s against 31.6 s. Elaborating a literal entry
therefore costs roughly **3.6–5.6 ms** (wall time minus kernel time minus start-up; an estimate, not a profiler
line). Max RSS: up to 2.1 GB (sort 10⁴), 3.0 GB (range at N = 1,371).

**CPU used.** The new files took 2 min 51 s of wall time on one core (12:03:55–12:06:46 UTC); the whole job about
7 minutes. Target was ≤ 15 CPU minutes, cap 30.

## 3. The hypotheses of Phase 5.45, checked against the measurements (task 3)

| hypothesis (5.42/5.45) | measured | verdict |
|---|---|---|
| α = 30–75 µs per kernel list step (Join4, 5.42) | 36–38 µs per merge step on Nat keys, 54–72 µs per generated entry, 66–75 µs per tuple merge step | **confirmed in order of magnitude**, top of the range for tuple keys |
| sort: 3 steps × α per entry per level (90–225 µs) | 66–75 µs per entry per level (n = 10³, 10⁴) | **too pessimistic by 1.2–3.4×** |
| payload: 5 steps × α per entry (150–375 µs) | full V1–V3 with payload 0.41–0.82 ms per entry | **too optimistic by about 1.1–5.5×** |
| merge: 5 steps × α per merge step (150–375 µs) | 36–38 µs (Nat keys) | too pessimistic (tuple keys: about 2× more, not measured directly) |
| range: 5 steps × α per pair (150–375 µs) | 0.47–3.5 ms per pair with packed-table lookups | **too optimistic by 1.2–23×**; the cost per pair grows with n |
| big-number (bit) cost negligible against steps | validation: W 845 → 1,371 adds 1.6–4.5 %; range: per-pair cost grows with N·W of the table | **true for the payload, false for packed-table lookups** |
| merge sort is Θ(E log E) steps | per entry and level 66 → 75 µs from 10³ to 10⁴ | **slightly superlinear per item**; holds up to 10⁴, not tested beyond |

The rise of the range cost with n (×7.6 per pair from 10³ to 9·10³ at the same N) and with N is **not explained**.
A plausible cause, not verified, is that the kernel's reduction cache keeps every shifted copy of the packed table
(up to N·W bits each; RSS 1.8–3.0 GB); the per-pair arithmetic itself is a few operations on P + w ≤ N + w bits.

## 4. The cost model with the measured constants (task 3; heuristic)

`results/phase5.46/model.py` keeps the structure of `phase5.45/estimate.py` and the counts of `phase5.45/bench.json`
(F, Q, merge steps, raw pairs, pairs), and replaces the assumed constants by the measured intervals above. Two
variants:

* **K (the kernel sorts, empty certificate):** E = F + 2Q entries generated in the kernel (cost between `gen` and
  the full per-entry check `vP`), merge sort with ⌈log₂ E⌉ levels, merge steps and raw pairs (36–75 µs each), range
  test per emitted pair (0.47–3.5 ms).
* **C (untrusted sorted certificate, pigeonhole validation):** kernel E × 0.41–0.82 ms + merge + range, **plus** the
  elaboration of a literal certificate of E entries at 3.6–5.6 ms each.

| N | wext | E | sort s | entries s | merge s | range s | **K total s** | C kernel s | C elaboration s | Join3 s | Join3 / K |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 845 | 0 | 1.09·10⁶ | 1,520–1,710 | 59–896 | 54–113 | 81–614 | **1,710–3,340** | 585–1,620 | 3,920–6,100 | 1,689 | 0.51–0.99 |
| 845 | 10 | 1.10·10⁶ | 1,530–1,730 | 60–903 | 309–647 | 78–585 | 1,980–3,860 | 840–2,140 | 3,950–6,150 | 1,689 | 0.44–0.85 |
| 1,371 | 0 | 2.85·10⁶ | 4,160–4,690 | 155–2,340 | 155–324 | 306–2,310 | **4,770–9,660** | 1,640–4,970 | 10,300–15,900 | 9,297 | 0.96–1.95 |
| 1,371 | 11 | 2.86·10⁶ | 4,180–4,710 | 155–2,350 | 879–1,840 | 205–1,550 | 5,420–10,500 | 2,270–5,740 | 10,300–16,000 | 9,297 | 0.89–1.72 |

Reading, with the limits stated:

* **Sort dominates variant K.** About 21–22 levels × 66–75 µs per entry: 1.4–1.6 ms per entry, against 0.41–0.82 ms
  for the pigeonhole check of one entry. In kernel time alone the pigeonhole variant C is the cheaper one.
* **But a literal certificate costs more to elaborate than to check** (3.6–5.6 ms per entry). With literal lists,
  variant C is the most expensive. Whether a packed numeric certificate (one big `Nat`, as Join3 uses) avoids this is
  **not measured**; it would trade elaboration for field extraction by shifts, which the range test shows can be
  costly.
* **Against Join3:** variant K is 1.0–2.0× *slower* at N = 845 and between 1.04× slower and 1.95× faster at
  N = 1,371 (wext = 0). The 5.45 model said 0.27–0.67 and 0.54–1.34; the measured constants move the crossover down
  from about N ≈ 1,200–2,000 to about **N ≈ 850–1,400** (interpolating the two ratios), but no measured or modelled point is clearly better.
* **Scope of the extrapolation:** measured n ≤ 10⁴; the model uses E ≈ 1.1·10⁶ and 2.9·10⁶, i.e. a factor 100–300
  beyond. The per-item costs grew with n in every series (sort +13 %, validation +22–36 %, range ×7.6); the model
  takes the measured interval and does not extrapolate that growth. The Join3 baselines are module times of real
  certificates (with elaboration), the SMJ numbers kernel times plus, for C, an estimated elaboration. The branches
  shared with Join3 (`k1Loop`, `kTail`, `yOK`) are not in either side of the comparison.
* **No asymptotic claim.** The measurements confirm Θ(E log E)-like behaviour of the sort up to 10⁴ and nothing
  about larger sizes; the Phase 5.45 condition P_raw = o(w0·N³) for an asymptotic gain is untouched.

Phase 5.45's N = 38,243 table is not recomputed: its inputs (w0 there, P_raw) are unchanged and the per-item costs
are now known to drift with n, so a new number would suggest more precision than there is.

## 5. Corrections of older figures (task 4)

* `docs/phase5.42-report.md` §8: "about 2·10⁵ CPU years" for Join3 at N = 38,243 is replaced by about 220 CPU
  years (2.8·10¹⁷ scanned fields × 24.8 ns) and 180–370 CPU years from the three Join3 baselines, with a pointer to the
  Phase 5.45 review (§5.2). Units: CPU years of one core. The conclusion "far out of reach" stands.
* `BLOCKED.md` item 7: the same correction, same reference.
* `results/phase5.44/estimate.py`: a note in the docstring (and one comment) records that the 9,297 s called
  "generation" is the Lean module time of `J1371` (5.42 §2), that "Lean check = 2.06 × generation" is therefore a
  ratio of two Lean module times, and that the totals add kernel time (1 + 2.06) times the N⁴ prediction. **No number
  was changed**; the script's output is byte-identical before and after (checked), and `phase5.44/verify.py` passes.
  Recomputing those estimates would need a measured generation cost, which this phase did not make.

## 6. What could not be checked, and what needs a decision

* **18 of 36 theorems are not evidenced in the log** (cut by `tail -60` in `lean-dev.yml`; the profiler output of
  about 20 lines per theorem made this worse). They are `prepared`, not `kernel-checked (log)`. Among them: all three
  pigeonhole-only runs `v0_*`, the W = 325 validation, the sort and merge negative controls, the table setups. To
  evidence them, one more normal run is needed with less output per theorem (for example the profiler only on the
  `decide` step, or one theorem per file) — **not done, needs approval** (the task allows no repeated attempts).
  Changing `lean-dev.yml` (for example the `tail -60`) is outside the limits of this task.
* **10⁵ entries were not run.** By the measured scaling, sort 10⁵ would take about 2.5 min and the other operations
  less (range, with its superlinear growth, is the uncertain one), so it would fit a small budget, but it needs that
  second run and, for literal certificates, a list literal 10× larger than anything elaborated so far.
* Tuple-key merge steps were not measured separately (Nat keys only); the upper bound uses the sort constant.
* The cause of the growing range cost is a hypothesis (§3).
* `results/phase5.46/verify.py` is not added to the phase loop of `.github/workflows/tests.yml`, because this task
  must not change workflows. It runs locally in about 2.5 min (`--quick`: 1 s).

## 7. Next step (proposal)

1. One more normal `lean-dev` run with the same files but quieter output (profiler only around `decide`, or
   `#print axioms` only plus one theorem per file) to evidence the remaining 18 theorems, plus 10⁵ for sort, merge
   and kernel-generated validation entries. About 5–10 CPU minutes. Needs approval.
2. Only if a cheaper sort or a cheap certificate format is found: the three designs to compare are (i) kernel sort
   with per-block payload, (ii) a packed numeric certificate with pigeonhole validation, (iii) Join3 with Lemma R
   replacing `tOK` (a small, certain gain of 1–2 %, Phase 5.45 §7). Writing `Join5.lean` is not justified by these
   measurements alone.

## Files

* `lean/dev/SMJ46_*.lean` (11 files, generated) — the benchmark; run by `lean-dev.yml` on push.
* `results/phase5.46/gen_bench.py` — generator and Python mirror; `--check` reproduces the files.
* `results/phase5.46/expected.json` — every theorem with its expected value.
* `results/phase5.46/ci_run_49535065544_dev.log` — the dev step of the CI run (raw log, timestamps cut).
* `results/phase5.46/parse_log.py`, `ci_results.json` — extraction of the kernel times.
* `results/phase5.46/model.py` — the cost model with measured constants (heuristic).
* `results/phase5.46/verify.py` — checks 1–3 (`all checks passed`).
