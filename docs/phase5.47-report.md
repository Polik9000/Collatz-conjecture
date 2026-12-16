# Phase 5.47: controlled benchmark and decision on the sort-merge join (SMJ)

**Outcome B (INCONCLUSIVE), with one sub-result that is a NO-GO: the variant in which the Lean kernel sorts the index
("variant K") is ruled out by measurement.** All numbers below were measured on **one machine** (a cloud container: Intel
Xeon @ 2.1 GHz, 4 cores, 16 GB; Lean 4.35.0-rc3 with the Mathlib cache), one job at a time, pinned to one core, with Join3 and
the SMJ building blocks run on the same hardware with the same toolchain and the same profiler. This is **not a GitHub Actions
run** (no workflow run ID exists for this phase; see §2).

Short version of the evidence:

* **Join3 was measured here**: the complete certificate check at N = 325 (**107 CPU s**, 8 modules, 1 run) and, for N = 845, the
  `Data`, `Y0`–`Y8`, `YAll` modules and 2 of the 32 chunk modules (`C0`, `C15`). From these N = 845 is **estimated at 1.2–2.3 ks
  (mid 1.75 ks)**; the Phase 5.42 figure from another runner is 1,689 s. At N = 845 a chunk is 89 % kernel type checking.
* **Variant K is dead.** The kernel merge sort costs 81–112 µs per element and level here (n = 10³ … 3·10⁴) and **176 KB of RSS per
  element** (measured 6.0 GB at n = 3·10⁴). At N = 325 (E = 163,777 entries) the sort alone is 240–330 s, i.e. **2.2–3.1× the whole
  Join3 check (107 s)**, and would need ~29 GB; at N = 845 ~190 GB. This does not depend on any extrapolation of the join.
* **The variant with an untrusted sorted certificate (C)** improved a lot once three measured bottlenecks were removed
  (call it C′): a packed numeric certificate cut the wall time of a 9,016-entry check from **74 s to 10.6 s (7×)**; payload from a
  packed table plus a butterfly bit reversal cut the per-entry validation from **1.26–1.38 ms to 0.48–0.51 ms (2.6×)**; chunking the
  certificate list removed the superlinear range-test cost (**114–126 s → 8.6 s for the same 9,000 pairs, 13–14×**).
* **But no complete comparable workload exists for C′**, and the model built from these constants gives, against the
  same-machine Join3 estimate, **Join3 / C′ = 1.15–1.82 at N = 845 (mid Join3 value; 0.80–2.39 over the whole Join3 range)**: below the 2×
  target. At N = 1,371 it gives 1.8–3.0, but there the Join3 figure is from another runner. The ratio is also **hardware dependent**
  (SMJ blocks are step-bound, Join3 is big-number-bound; the SMJ blocks run 1.4–3.4× slower here than in the Phase 5.46 CI runs while
  Join3 at N = 845 is not slower), so on a runner like those of Phase 5.46 the same model would give about 2.5–4 at N = 845.
  That sign flip is the precise remaining uncertainty. Nothing here is an asymptotic claim and nothing is a finished `Join5`.

## 1. Executive summary and decision

| question | answer | label |
|---|---|---|
| Is kernel-side sorting (variant K) viable? | **No.** Sort alone ≥ 2.2× Join3's total at N = 325; memory 176 KB per element. | measured (sort, memory) + model (scaling) |
| Does the untrusted-certificate variant C′ reach ≥ 2× over Join3 at N = 845 on the same machine? | **Not shown.** Model: 1.15–1.82 (mid Join3), interval reaches 2.39. | model from measured blocks |
| Do the Phase 5.46 overheads shrink? | **Yes:** literal-certificate overhead 7×, per-entry validation 2.6×, range-test superlinearity removed (13–14× at 9,000 pairs). | measured |
| Is the Phase 5.46 range-test growth explained? | **Partly.** It is a function of the length of the single list the kernel recurses over (not of table, content, size of numbers). The mechanism inside the kernel is not identified. | measured effect, hypothesis for the cause |
| Is there a path to a complete checker? | Yes in outline (§8), but not demonstrated; the soundness proofs of Lemma R, the pigeonhole counting argument and chunk composition are not written in Lean. | plan |

**Decision: B.** Not A, because no complete workload was run for SMJ and the modelled ratio at the representative point N = 845
is below 2× on the machine where Join3 was measured. Not C, because the measured gains of §5 are large, the same-machine model
reaches ≥ 2× from roughly N ≈ 1,000–1,400 (extrapolated ×100 beyond the measured sizes), and its sign at N = 845 depends on the
hardware. **Variant K is closed (NO-GO).** **Recommendation:** do not write `Join5` now. Continue only if m = 115 (N = 3,499) is a
goal; then run the single follow-up experiment of §8 first. Otherwise park the SMJ line with the results below preserved.

## 2. Experimental methodology

* **Where.** One cloud container, 4 cores (Intel Xeon @ 2.1 GHz, `lscpu` in `results/phase5.47/environment.json`), 16 GB RAM. Lean
  4.35.0-rc3 installed with `elan`, Mathlib cache from `lake exe cache get` (84.9 s wall, 157 CPU s, counted in the ledger). The task
  asked for a GitHub Actions job "preferably"; it is not possible to start one without pushing to `lean/dev/**` (which re-runs all
  36 old files) or dispatching a workflow, and the phase forbids changing CI. The container gives a stronger control of everything
  else (pinning, repetition, one job at a time), at the price that **no workflow run ID or runner hardware of Actions is recorded**.
* **Same-machine comparison.** Join3 and all SMJ blocks run here, sequentially, `taskset -c 1` (Join3) or `-c 2` (everything else),
  `LEAN_NAT_MAX_SIZE=2147483648` as in `lean-dev.yml`, `-Dprofiler=true`. The wrapper `tm.py` records wall, user, sys CPU, maximum RSS
  (`ledger.jsonl`); `collect.py` adds the profiler categories (kernel = cumulative "type checking") and the axioms line
  (`measurements.json`, 66 records). Raw logs: `logs.tgz` (1.8 MB), last 40 lines of each in `logs_tail/`.
* **Repetition.** Phase 5.46 files: runs `a` and `b` (the six reference files, in the order a-set then b-set, not interleaved
  per file). Everything new: one run, except where stated. Join3 N = 325: one run; N = 845: one run of 13 modules. Spread
  between a and b is 0.1–15 %; no confidence intervals are claimed. Failed attempts that are not in the ledger (wrong `LEAN_PATH`,
  3 aborted Join3 runs, one failed generator call) cost about 15 CPU s.
* **Which comparisons are complete checkers and which are blocks.** *Join3 N = 325:* the complete checker (all modules of
  `genmods.py 325 340 50000000 0 4`, generated in 1.8 s of Python; `Data`, `Y0`, `YAll`, `C0`–`C3`, `All`). *Join3 N = 845:* a
  **partial** run (see above). *SMJ:* **only isolated building blocks**: sort, merge step, pigeonhole validation of a real field index
  (N = 6…114 domains with a W = 845 payload), range test on real emitted pairs of N = 325 (and 1,000 pairs at N = 845). No SMJ
  checker exists, so no SMJ number is a complete-checker number.
* **Quantities not compared as if equal.** Kernel time (= profiler "type checking", cumulative) is always kept apart from wall,
  CPU and elaboration; Phase 5.46's "kernel vs whole-file" mismatch is removed on the Join3 side by taking Join3's own kernel and
  CPU numbers (§3.1).
* **Negative controls** (all compile and evaluate to `false` as intended): packed range test with one flipped bit in a passing pair
  (`R_pack9_neg`), validation with the checksum + 1 (`V_vT2neg_1078`, `V_vT2neg_9016`), packed validation with a flipped bit in entry 4000
  (`V_pk2neg_9016`), plus the Phase 5.46 negative controls (not re-run). Python asserts that each corruption changes the expected value.
* **Hygiene.** The new Lean files live in `results/phase5.47/exp_range/` (not `lean/dev/`, so no workflow is triggered). The
  workflow's forbidden-construct `grep` (`sorry`, `native_decide`, `implemented_by`, `axiom`, `unsafe`, `extern`, …) is applied to all 29 files by
  `verify.py`; axioms printed: none or `propext` only.

## 3. Measurements

### 3.1 Join3 on this machine (complete N = 325; partial N = 845)

| item | wall s | CPU s (user + sys) | kernel s | elaboration s | max RSS |
|---|---|---|---|---|---|
| `lake build MCycles.Join3` (shared base, not counted below) | 20.6 | 34.9 | – | – | 2.1 GB |
| **N = 325, all 8 modules (1 run)** | 113 | **107.5** | 46.2 | 28.7 (+13.4 typeclass inference, 8.5 interpretation, 7.1 import) | 2.3 GB |
| N = 845 `Data`, `Y0`–`Y8`, `YAll` | 46 | 55.3 | – | – | 2.4 GB |
| N = 845 `C0` (1 of 32 chunk modules) | 73.3 | 70.4 | 61.9 | 5.5 | 3.4 GB |
| N = 845 `C15` | 37.8 | 36.5 | 31.2 | 2.8 | 3.3 GB |

N = 845 estimate = `Data`+`Y` (55 s) + 32 × chunk: 1.21 ks (all chunks like C15) … **1.75 ks (mean of the two)** … 2.30 ks (all like C0).
The two chunks differ by 2×, so this is a coarse estimate; the Phase 5.42 single-file figure (1,689 s, user CPU, other runner, includes
parsing) lies inside. In a chunk 89 % of the time is kernel; at N = 325 only 43 % is (small N, fixed costs). Growth between the two
measured Join3 sizes: 107 s → ~1.75 ks is N^2.9 here (N^3.4 on the Phase 5.42 numbers); not N^4 at these sizes.

### 3.2 SMJ blocks here against Phase 5.46 (CI, run 2), kernel seconds, same theorem files

| theorem | CI run 2 | here, run a / b | factor here / CI |
|---|---|---|---|
| `sort_1000` | 0.435 | 0.865 / 0.848 | 2.0 |
| `sort_10000` | 9.11 | 15.7 / 12.6 | 1.4–1.7 |
| `merge_10000` | 0.427 | 0.909 / 1.04 | 2.1–2.4 |
| `vP_1078_W845` | 0.457 | 1.49 / 1.47 | 3.2 |
| `range_325_1000` | 0.335 | 1.13 / 1.15 | 3.4 |
| `range_325_9000` | 17.3 | 114 / 126 | **6.6–7.3** |
| `range_845_1000` (1 run) | 0.866 | 2.21 | 2.6 |
| `gen_10000` (1 run) | 0.466 | 0.824 | 1.8 |

The SMJ blocks are 1.4–3.4× slower here (7× for the 9,000-pair list: §4), while Join3 at N = 845 is **not** slower (≈ 1.75 ks vs
1,689 s). This is the hardware sensitivity that decides the sign of the comparison (§6).

### 3.3 New measurements (this machine)

| experiment | result | kernel s | wall s | CPU s | RSS |
|---|---|---|---|---|---|
| sort n = 3·10³ / 3·10⁴ (gen 3·10⁴ = 3.58 s) | 85 µs / **91 µs** per element and level | 3.46 / 44.7 | 3.7 / 44.9 | 3.5 / 43.7 | 0.92 / **6.0 GB** |
| range, 4,000 pairs, one list | base (as 5.46) | 13.9 | 24.1 | 23.4 | 1.07 GB |
| same, table passed as a numeral | `tlit` | 13.1 | 24.7 | 24.4 | 1.05 GB |
| same, 4 lists of 1,000 | `chunk4` | **3.59** | 13.8 | 13.2 | 1.02 GB |
| range, 9,000 pairs, 9 lists of 1,000 | `chunk9` (0.96 ms/pair) | **8.64** | 34.8 | 32.6 | 1.66 GB |
| range, 9,000 pairs, **packed numeral**, 9 slices, decode in the kernel | `pack9` | 6.52 | **10.1** | 10.0 | 1.29 GB |
| validation 1,078 entries: vP / T1 (table payload) / T2 (+ butterfly) | per entry 1.26 / 0.96 / **0.51 ms** | 1.36 / 1.03 / 0.554 | 3.7 / 3.1 / 3.1 | 3.6 / 3.1 / 3.0 | 0.66 / 0.64 / 0.59 GB |
| validation 9,016 entries, T2, literal list | 0.67 ms/entry | 6.04 | **74.2** | 72.6 | 1.43 GB |
| validation 9,016 entries, T2, **packed numeral (decode included)** | **0.48 ms/entry** | 4.35 | **10.6** | 10.2 | 1.71 GB |

(Kernel = cumulative profiler "type checking"; for the validation files it also contains the elaboration-time check of the literal;
vT2 1,078: theorem 0.547 s of 0.554 s.) The 4,000-pair variants that test the pieces: `powonly` 1.39 s, `uonly` 2.37 s, `yonly` 2.13 s,
`tabs` (two table lookups) 1.77 s, `tabslit` 1.54 s, `cheap` 2.98 s, all at 4,000 pairs including the literal.

Counts: operation counts are the Phase 5.45 counts (`bench.json`; at N = 325: F = 57,817, Q = 52,980, E = F + 2Q = 163,777 merge
steps + 81,596 raw pairs, 36,241 range-tested pairs; N = 845: F = 375,135, Q = 357,454, E = 1,090,043, raw 415,372, pairs 174,768; N = 1,371: E = 2,847,396).
Certificate size: the packed range-test certificate is 36 bits per pair (9,000 pairs = 40.5 kB of numeral), the packed validation certificate
46 bits per entry (9,016 entries = 52 kB) against 171 kB (range) and 213 kB (validation, whole file) of Lean text for the literal lists. Certificate generation cost: Join3
`genmods.py` at N = 325: 1.8 s Python, 804 kB of files (N = 845: Phase 5.42 reports minutes); SMJ generation is Phase 5.45's `smj.py`
(N = 845: 3.4 s build + 2.5 s + 5.5 s validation in Python, not measured again).

## 4. Why did the range-test cost grow with n? (Part C; observations vs hypotheses)

**Observations (measured here).**

1. Per-pair kernel cost at N = 325, single literal list: 1,000 pairs 1.1–1.2 ms, 2,000 pairs 2.0 ms, 4,000 pairs 3.5 ms (before subtracting
   ≈ 0.4 ms/pair of literal typechecking), **9,000 pairs 12.7–14 ms**. Cost ∝ n^1.8–2.0 (114 s for 9,000 pairs against 1.13 s for 1,000).
2. **Content is irrelevant:** 1,000 pairs from the head / tail / evenly spaced: 1.32 / 0.81 / 1.22 s (the head has no passing pair, the tail 11).
3. **The table is irrelevant:** passing it as a numeral (`tlit`) changes nothing (13.1 vs 13.9 s at 4,000).
4. **Not the number operations:** the pieces of `rt` alone (`powonly`, `uonly`, `yonly`, table lookups) are cheap at 4,000 pairs (1.4–2.4 s
   each including the literal); only the full `rt` is slow.
5. **It is the length of the single list the kernel recurses over:** the same 4,000 pairs in 4 lists of 1,000 evaluate in **3.59 s instead of
   13.9 s**; 9,000 pairs in 9 lists of 1,000 in **8.64 s instead of 114–126 s** (13–14×), per pair 0.96 ms, i.e. linear. The caches are
   shared across lists in this experiment, so a cache-size effect alone does not explain it.
6. The validation loop (`vloop`) over one 9,016-entry list shows **no** superlinear growth (0.51 → 0.48 ms/entry), so it is not a property of
   every list recursion.
7. In large single-literal files 9–50 s of the wall clock fall in no profiler category (74.2 s wall, 24.2 s profiled for the 9,016-entry
   literal; 8.8 s of 18.2 s for `tabs` at 4,000); in the packed files it is 0.0–0.1 s and in `chunk9` 1.9 s.

**Hypotheses (not tested).** (a) Something in the kernel's evaluation of `rt` under a long `List.rec` unfolding grows with the remaining list
(for example work proportional to the pending continuation or term size in `whnf`/instantiation); the combination of the `let` chain in `rt`
with the long recursion triggers it, none of the parts alone does. (b) The unattributed wall time is deallocation or other work outside the
profiled phases and scales with the size of the single literal. **No claim is made about the cause**; the practical fix (chunk the lists,
or pack the certificate) is measured.

**Consequence for Phase 5.46.** Its range-test constant at 9,000 pairs (1.9 ms/pair without table, CI) contained this artefact: its model
used 0.34–3.5 ms per pair, the upper end of which is mostly the artefact. Per pair, chunked, here: 0.96 ms (N = 325) and ≈ 2.2 ms at N = 845
(1,000-pair list); on the CI hardware these would be ≈ 3× lower.

**Allocation / large numbers / parsing.** Large numbers are not responsible (observation 3, 4). Parsing is not (≤ 0.4 s in the 9,016-entry
files). Elaboration of literal lists is 1.4–2.0 ms per pair and 1.5 ms per entry and is removed by packing (§5).

## 5. Part B: what reduces the overheads (small prototypes, measured)

| idea | prototype | result | verdict |
|---|---|---|---|
| 1. packed numeric certificate, kernel-checked decoding | `R_pack9`, `V_pk2`: 4×9 bits per pair / 3+25+9+9 bits per entry in one numeral, `Nat.rec` decoder (`dec1`, `decL`), slices by shift and mask | 9,000 pairs: 34.8 → **10.1 s** wall (literal chunked → packed), kernel 8.64 → 6.52; 9,016 entries: 74.2 → **10.6 s**, decode included in 4.35 s kernel (0.48 ms/entry) | **adopt**; the biggest single saving; the certificate itself 4–5× smaller than the literal text |
| 2. block-based payload validation | entries are sorted by key, not by K, so blocks of equal K do not exist; replaced by a table lookup (idea 3) | – | **not applicable as stated** |
| 3. no repeated inverse powers | `vT1`: c_K from a packed table built once (`tbl`/`cOf`, the Join3 pattern) instead of `powM` per entry | 1.26 → 0.96 ms/entry (1,078 entries); same payload checksum as `vP` | **adopt** (needs a proof that the table loop equals 3^{-K} mod 2^W) |
| 3b. bit reversal | `vT2`: 5-round butterfly `brev32` + shift instead of a w-round loop | 0.96 → **0.51 ms/entry**; same checksum | **adopt**; limited to w ≤ 32 as written (N = 845 has w up to 34: one more round) |
| 4. range-test evaluation | chunking the pair list | 114–126 → 8.64 s for 9,000 pairs | **adopt**; no change of `rt` itself was needed |
| 5. Lemma R instead of `tOK` in Join3 | not run | Phase 5.45 estimates 1–2 % of Join3 (19,276 `tOK` ≈ 23 s of ≈ 1,750 s at N = 845) | **skip**: bottleneck is the scan, not `tOK` |

Soundness of what was changed (all four rows keep the statement checked by the kernel):

* **Packed decoding.** The kernel evaluates a closed total function `decL m (slice CODE)`; the theorem is about the value of that list.
  For an untrusted certificate the checker's own checks (count, order, entry validity, completeness) apply to the decoded list, whatever
  numeral it came from. Negative controls with one flipped bit evaluate to `false`. Decoder correctness in the sense "decodes what the
  generator encoded" is **not needed for soundness** (only for completeness of the generator).
* **Table payload.** The per-entry test `3^K · c ≡ 1 (mod 2^W)` is replaced by trusting `c = cOf W (tbl N W (I3 W)) K`; this needs a lemma
  `cOf … K = (I3 W)^K mod 2^W` (induction over `tblAux`; the loop is the recurrence) and the global check `3 · I3 W ≡ 1`, which is kept.
  Here this is **evidence, not a proof**: the payload checksums of `vP`, `vT1`, `vT2`, `pk2` are identical at 1,078 and 9,016 entries.
* **Butterfly reversal.** `revB x n = brev32 x >> (32 − n)` equals `rev x n` for x < 2^n, n ≤ 32 (Python mirror for n = 1…32; the kernel also
  accepts the 9,016 real entries with `Nat.beq rv (revB …)`, which equals the accepted `rev` test on that instance). A Lean proof is not written.
* **Domains.** The validation benchmarks use the real field indices for N = 6…114 (w0 = 20, wext = 5) with a W = 845 payload (Phase 5.46's
  design), not the N = 845 domain (w0 = 24, W = 1,802); Phase 5.46 found no W effect beyond noise, but at N = 845 the per-entry cost is
  not measured.

## 6. The cost model (heuristic) and the same-machine comparison

`model.py` takes the measured constants of this machine (`model_out.json`): sort 81–112 µs per element and level; merge 55 µs per iteration
(Nat keys) up to 105 µs (tuple keys, assumption); validation + decode 0.48–0.80 ms per entry; range 0.96–2.2 ms per pair plus 0.2 ms decode;
shared part = Join3's own `Data`/`Y` cost (55 s at N = 845, scaled N³ for 1,371) plus `tOK` at 1.2 ms; counts from Phase 5.45.

| N | E | Join3 CPU s | variant K, s | **C′, s** | Join3 / C′ (mid Join3) | Join3 / C′ (full interval) |
|---|---|---|---|---|---|---|
| 325 | 163,777 | **107 (measured)** | 301–418 (sort alone 240–331) | 142–214 | 0.50–0.75 | 0.50–0.75 |
| 845 | 1.09·10⁶ | ≈ 1,750 (est. 1,210–2,300) | 2,300–3,260 (sort alone 1,870–2,570) | 962–1,520 | **1.15–1.82** | 0.80–2.39 |
| 1,371 | 2.85·10⁶ | 9,297 (Phase 5.42, other runner) | 6,770–10,100 | 3,080–5,290 | 1.76–3.02 | (single Join3 value) |

Reading:

* **K loses at every size where it can be compared** and cannot be run at all (memory 29 GB at N = 325, 190 GB at N = 845).
* **C′ is slower than Join3 at N = 325** (0.5–0.75), around break-even at N = 845 (1.15–1.82 at the middle Join3 value), ≥ 2× only by extrapolation
  to N ≳ 1,000–1,400. The extrapolation in E is ×7 (325 → 845) and ×17 (to 1,371) beyond the measured entry counts (≤ 9 × 10³ in one
  piece); it assumes the per-entry and per-pair constants stay flat, which the sort did (85 → 91 µs from 3·10³ to 3·10⁴) and the validation did
  (0.51 → 0.48 ms), and which the range test did **not** until chunked.
* **Hardware.** On the CI runners of Phase 5.46 the SMJ blocks were 1.4–3.4× faster than here, while Join3 at N = 845 took about the same
  time (1,689 s). Using Phase 5.46's CI constants with the improvements of §5 (a factor ≈ 2.6 on validation, 13× on range, 7× on literals) would
  put C′ at N = 845 at about 0.4–0.7 ks, i.e. Join3 / C′ ≈ 2.5–4. That calculation mixes runners and is **not** evidence, but it shows
  that the 2× question at N = 845 is open on the hardware where the project's builds run.
* **Not included on either side:** Join3's untouched parts (`k1Loop`, `kTail`), the cost of kernel-checking the sort-merge soundness
  lemmas (small), the untrusted generator (Python, minutes at N = 845), and chunk composition (boundary conditions between chunk theorems).
  Memory for C′ is bounded only if the entry list is cut into theorems of ≲ 10⁴ entries (≈ 117 KB of RSS per entry above the 0.65 GB baseline).

## 7. Direct comparison with Phase 5.46

| Phase 5.46 statement | Phase 5.47 |
|---|---|
| "Join3 whole-module CPU times compared with SMJ kernel times" | Removed: Join3 measured here (kernel 89 % at N = 845; N = 325 complete) next to the SMJ blocks. Join3 N = 845 is a 2-of-32-chunks estimate, N = 1,371 still the old figure. |
| "different runners" | One machine. The Phase 5.46 theorems re-run here are 1.4–3.4× slower than on CI, 7× for `range_325_9000` (§3.2). |
| "model contains 1 at both points" (0.51–1.61, 0.96–3.17) | Same-machine model: 0.80–2.39 at N = 845 (mid 1.15–1.82), 1.76–3.02 at N = 1,371 (mixed runner). Still inconclusive; K is now excluded outright. |
| "literal certificate costs 2.4–5.7 ms per entry (rest of wall)" | **Confirmed** (here 8.2 ms/entry wall for 9,016 literal entries, 1.4 ms/entry kernel + elaboration, the rest unattributed) and **removed** by packing (1.17 ms/entry total wall). |
| "the cost of the range test per pair rises with n; not explained, cache hypothesis withdrawn" | Mostly an artefact of one long list: linear after chunking (§4). Mechanism unknown. |
| "per entry validation with payload 0.29–0.82 ms (CI)" | Same design 1.26–1.38 ms here; with table payload + butterfly 0.48–0.51 ms here (2.6×). |
| "Lean did not run in the cloud session (no toolchain)" | **Superseded:** the toolchain and the Mathlib cache install in this container (releases.lean-lang.org, cache.mathlib.org are reachable); Join3 builds in 20 s with the cache. Clean m ≤ 114 builds remain far beyond a session. |
| "merge sort is Θ(E log E)" | Holds locally up to 3·10⁴ (85–91 µs per element and level) but memory is Θ(E log E)-like or worse (176 KB per element). |

Corrections of earlier claims (supported by the above): (i) the Phase 5.46 model's range term at E ~ 10⁶ contains the long-list artefact (§4);
(ii) "Join3 costs N⁴" is asymptotic only: N^2.9–N^3.4 between N = 325 and 845 (§3.1; preprint adjusted); (iii) the "no toolchain" statement above.
No earlier file was changed except the preprint (§10) and the roadmap entry.

## 8. Recommendation and the one follow-up

* **Do not** write `Join5`/`SMJ` as a checker on the basis of this evidence, and do **not** pursue kernel sorting.
* The only configuration with a plausible ≥ 2× is C′ at N ≳ 1,000, whose practical use is m = 115 (N = 3,499; Join3 and its Lean check
  ≈ 335 of the ≈ 470–710 CPU hours of Phase 5.44's heuristic table, so even a large gain on that part is bounded at about 3.5× overall).
* **Single follow-up with high information value (if m = 115 is wanted):** one `lean-dev.yml` job, same runner, that runs (i) Join3 at N = 845
  (chunks `J845.C*`, via the workflow's existing `targets` input) and (ii) the C′ blocks on the real N = 845 index (E = 1.09·10⁶, packed,
  cut into ≈ 120 theorems of ≈ 9·10³ entries: validation, merge, range), summing CPU of both. Expected cost ≈ 1.7 ks (Join3) + 1.0–1.5 ks
  (SMJ blocks here; less on CI) ≈ 1 CPU hour. Success criterion fixed in advance: Join3 / C′ ≥ 2 on kernel + elaboration CPU of the same job.
  If the ratio is < 1.5, close the SMJ line (Outcome C).
* **Plan if the follow-up succeeds** (conservative): (1) Lean proofs of Lemma R, the counting/pigeonhole completeness argument, table payload and
  butterfly lemmas, chunk composition (est. 2–4 weeks of proof work); (2) generator for packed certificates; (3) N = 845 end-to-end at ≥ 2×;
  then N = 1,371 and 2,141 as regression points. Compute for the milestone: about 10–20 CPU hours at the N ≤ 2,141 points.

## 9. Mathematical validity and limits (all of §3–§6)

* No new theorem about Collatz cycles. The Lean files of this phase are **benchmarks**, each a closed statement `f args = true/false` proved by
  `decide +kernel`; none enters `MCycles`, none is imported by a checker, and `lean/` and the workflows are unchanged.
* Expected values (checksums) come from the Phase 5.46 Python mirror (`gen_bench`): an independent computation of the same functions. For some
  list/range experiments the expected checksum is `0` (no passing pair in that slice: the head list, six of the nine chunks): those theorems check the traversal, not the range test's
  positive outcome; the tail/spaced/packed ones contain 5–20 passing pairs per 1,000.
* The cost model is a heuristic, extrapolated far beyond the measured sizes; Join3 at N = 845 is an estimate from 2 of 32 chunks; Join3 at
  N = 1,371 is from another runner; the repetition is two runs for six files and one run otherwise; there is no variance estimate.
* The unattributed wall time (§4, obs. 7) and the mechanism of the range-test effect are open.

## 10. Resource consumption

Experimental CPU (user + sys, from `ledger.jsonl`, 66 runs): **20.7 CPU minutes** (1,243 s) of which Mathlib cache download 2.6 min, Join3 N = 325 1.8 min,
Join3 N = 845 pieces 2.5 min, Join3 base build 0.6 min, Phase 5.46 re-runs 5.3 min, range / sort / validation / packing experiments 7.9 min.
Not in the ledger: failed attempts ≈ 0.3 min; Python verifiers and tests (5.42 verify 1.2 min, 5.44–5.46 ≈ 0.6 min, unit tests ≈ 0.5 min) ≈ 2.5 min.
**Total ≈ 24 CPU minutes against the target of 60 and the ceiling of 120**; no GitHub Actions minutes, no m = 115, no clean rebuild, no CI change.
Peak memory 6.0 GB (sort 3·10⁴).

## 11. Current mathematical contribution and external-review readiness

See `docs/external-review-readiness.md` (one page). Preprint: `docs/preprint/main.tex` was corrected where facts changed (date line; the sentence that a
cloud session cannot install Lean; Join3 growth; one sentence on the SMJ result); author identity, responsibility, affiliation, bibliography TODOs and any
submission decision are untouched and remain the owner's. Nothing was sent or published.

## 12. Reproduction

```
# one-time: toolchain (this container has network access to releases.lean-lang.org and cache.mathlib.org)
curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain leanprover/lean4:v4.35.0-rc3
export PATH=$HOME/.elan/bin:$PATH LEAN_NAT_MAX_SIZE=2147483648
(cd lean && lake exe cache get && lake build MCycles.Join3)          # never a bare `lake build` (default target = all of MCycles)
# Join3 N = 325 (complete) and N = 845 (pieces)
python3 lean/scripts/genmods.py 325 340 50000000 0 4 $GEN
results/phase5.47/join3_run.sh 325 $GEN lean/.lake/build/lib/lean r1
MODS="Data Y0 Y1 Y2 Y3 Y4 Y5 Y6 Y7 Y8 YAll C0 C15" results/phase5.47/join3_run.sh 845 lean lean/.lake/build/lib/lean r1
# Phase 5.46 files and the new experiments (Init only)
results/phase5.47/smj46_run.sh a sort_1000 sort_10000 merge_10000 vP_1078_W845 range_325_1000 range_325_9000 range_845_1000 gen_10000
python3 results/phase5.47/gen_range_exp.py ALL; python3 results/phase5.47/gen_valid_exp.py; python3 results/phase5.47/gen_sort_exp.py
PFX=R results/phase5.47/exp_run.sh a chunk9_spaced_9000 pack9_spaced_9000 pack9_neg_spaced_9000 base_spaced_4000 ...   # also V_ and S_ prefixes
python3 results/phase5.47/collect.py && python3 results/phase5.47/model.py
python3 results/phase5.47/verify.py          # evidence, negative controls, forbidden constructs, byte-identical regeneration, model (about 15 s)
python3 -m unittest tests.test_phase547
```

Checks run in this phase (actual results): `PYTHONPATH=src python -m unittest discover -s tests`: **129 tests OK** (without `PYTHONPATH=src` and
without `pip install -e .`, 11 import errors: environment, not code); verifiers 5.42, 5.43, 5.44, 5.45: all checks passed; 5.46 `--quick`: all checks passed;
5.47 `verify.py`: all checks passed; `lake build MCycles.Join3` succeeded; the Lean files of this phase compile with axioms none/`propext`.
The workflow `lean-dev.yml` was **not** run for this phase (no file under `lean/dev/`, `Join3.lean` or `Join4.lean` changed).

## Files

`results/phase5.47/`: `tm.py` (timing wrapper), `join3_run.sh`, `smj46_run.sh`, `exp_run.sh`, `gen_range_exp.py`, `gen_valid_exp.py`, `gen_sort_exp.py`
(generators), `exp_range/` (29 Lean files, generated), `ledger.jsonl`, `measurements.json`, `environment.json`, `model.py`, `model_out.json`,
`collect.py`, `verify.py`, `logs.tgz`, `logs_tail/`; `tests/test_phase547.py`; `docs/external-review-readiness.md`.
