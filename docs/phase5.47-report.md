# Phase 5.47: controlled benchmark and decision on the sort-merge join (SMJ)

**Outcome C (NO-GO) for the SMJ approach in its current form.** On one machine, with the same toolchain and the same
profiler, the complete Join3 check at N = 845 took **1,360 CPU s (kernel 1,071 s)**. The best SMJ variant that survived the
measurements (an untrusted sorted certificate in a packed numeral, "C′") is modelled at **1,018–1,607 CPU s (kernel 859–1,423 s)**
for the same point, i.e. **Join3 / C′ = 0.85–1.33 (CPU / CPU) and 0.75–1.25 (kernel / kernel)**: no advantage, and below the
1.5 threshold that this phase set for continuing (the target was 2×). The variant in which the Lean kernel sorts the index
("variant K") is excluded outright by measurement. Several of the Phase 5.46 overheads were explained and removed (§4, §5), and those
findings are worth keeping, but they bring the building blocks only to break-even at the representative point.

Everything below was measured **on one cloud container** (Intel Xeon @ 2.1 GHz, 4 cores, 16 GB, Lean 4.35.0-rc3, Mathlib cache), one job at
a time, pinned to one core (`taskset`). This is **not a GitHub Actions run**; no workflow run ID exists for this phase (§2). SMJ numbers are
isolated building blocks plus a model; there is no SMJ checker, so there is no complete-checker comparison on the SMJ side.
**Scope of the conclusion:** it concerns the variants that were measured (K and C′), this toolchain and this machine, and a model whose C′ side is not a built checker. It does not show that a sort-merge join is impossible, and it does not exclude a different implementation, a different certificate design or different hardware outperforming Join3; it says only that the evidence here does not justify building one now.

## 1. Executive summary and decision

| question | answer | label |
|---|---|---|
| Is kernel-side sorting (variant K) viable? | **No, on this evidence.** Measured: a sort of n = 3·10⁴ elements, 44.7 s kernel, 6.0 GB RSS (≈ 176–190 KB per element, linear between 3·10³ and 3·10⁴). **Extrapolated** from that to full size: at N = 325 (E = 163,777) the sort alone ≈ 240–330 s (2.2–3.1× Join3's measured 107 s) and ≈ 29 GB; at N = 845 ≈ 190 GB. No full-size sort was run. | measured to n = 3·10⁴; full-size values extrapolated |
| Does the untrusted-certificate variant C′ reach 2× over Join3 at N = 845 (same machine)? | **No.** Model: Join3 / C′ = 0.85–1.33 CPU, 0.75–1.25 kernel. Join3 N = 845 and its kernel share are measured completely. | measured Join3, model for C′ |
| Does it reach 1.5× (the continue threshold)? | No at N = 845 (upper end 1.33). | model |
| Do the Phase 5.46 overheads shrink? | Yes: literal certificate overhead (72.6 → 5.2 CPU s for 9,016 entries), per-entry validation 1.26–1.38 → 0.48–0.52 ms, range-test cost 114–126 s → 8.64 s (chunked) / 7.0 s (chunked and packed) for 9,000 pairs. | measured |
| Is the Phase 5.46 range-test growth explained? | Only partly: chunking the same pairs into lists of 1,000 removed it (114–126 s → 8.64 s for 9,000 pairs). That is consistent with a cost tied to one long list, but the kernel mechanism is **not identified** and no cause is established (§4). | measured effect; cause unknown |
| Is a gain at larger N plausible? | The model's ratio rises with N (1.4–2.2 at N = 1,371 with a scaled Join3 figure), but that is an extrapolation (≈ 316 certificate chunks against the largest piece measured, see §6) with a Join3 value not measured here. | heuristic, not evidence |

**Decision: C.** Not A: no ≥ 2× on a representative comparable workload, no complete SMJ checker. Not B: the question B would leave open (does the
ratio at the representative point N = 845 reach the range that justifies building?) is answered with Join3 measured completely: the modelled
ratio is 0.85–1.33 even though the model omits Join3's untouched parts that an SMJ checker would also need (`k1Loop`, `kTail`, which are in Join3's 1,360 s and not in the C′ model;
that omission favours SMJ). The remaining zone where C′ could win, N ≳ 1,400, is reached only by extrapolation and, in this repository, matters only
for m ≥ 115 (N = 3,499); a measurement there costs about 2 CPU hours for Join3 alone, and the evidence of this phase gives no reason to spend it.
**Recommendation: close the SMJ research branch in its current form** (§8), preserve the negative results and the reusable findings (packed certificates,
chunking, table payload), and do not write `Join5`.

An earlier draft of this report (commit 3317184 on this branch) said "Outcome B, Join3 / C′ = 1.15–1.82 at N = 845". That draft divided Join3 CPU time by SMJ
kernel time (unlike quantities, the mismatch the task asked to remove) and estimated Join3 N = 845 from 2 of its 32 chunks. Both were corrected in review; this
version supersedes it (the git history keeps the draft).

## 2. Experimental methodology

* **Where.** One cloud container, 4 cores (`lscpu` in `results/phase5.47/environment.json`), 16 GB RAM, Lean 4.35.0-rc3 installed with `elan`, Mathlib
  cache from `lake exe cache get` (counted in the ledger). The task preferred a GitHub Actions job. Starting one needs either a push to `lean/dev/**`
  (which re-runs all 36 Phase 5.46 files and the Join3 build, unbudgeted) or a manual dispatch, and CI changes are forbidden. So **no Actions run ID or
  runner hardware is recorded**; commit, toolchain and commands are (§12). Comparisons with Phase 5.46's CI numbers are shown (§3.2) but not
  used for the decision: single-core pinning here versus a multi-threaded Lean process on CI confounds them.
* **Same-machine comparison.** Join3 and all SMJ blocks run here, sequentially, `taskset -c 1` (Join3) or `-c 2` (the rest),
  `LEAN_NAT_MAX_SIZE=2147483648` as in `lean-dev.yml`, `-Dprofiler=true`. `tm.py` records wall, user, sys CPU and maximum RSS (`ledger.jsonl`);
  `collect.py` adds the profiler categories (**kernel = cumulative "type checking"**) and the axioms line (`measurements.json`, 101 records). Raw logs
  `logs.tgz` (1.8 MB), the last 40 lines of each in `logs_tail/`.
* **Like for like.** The model (`model.py`) reports two separate comparisons: **CPU / CPU** (Join3 user + sys of the whole process against SMJ user + sys
  minus a 0.45 s per-file start-up, plus 0.7 s per certificate file) and **kernel / kernel** (Join3 profiler kernel time against SMJ profiler kernel time).
  Join3's `Data`/`Y*` modules are counted on the Join3 side only (SMJ replaces them by the pigeonhole validation).
* **Which comparisons are complete.** *Join3:* complete at N = 325 (8 modules, 107.5 CPU s) and at N = 845 (`Data`, `Y0`–`Y8`, `YAll`, `C0`–`C31`, `All`;
  44 modules, **1,360 CPU s**, wall 1,430 s, kernel 1,071 s, elaboration 149 s, max RSS 3.4 GB). *SMJ:* **building blocks only** (sort, merge step,
  pigeonhole validation of real field indices for N = 6…114 with a W = 845 payload, range test on real pairs of N = 325 and 1,000 pairs of N = 845),
  composed by the model with the Phase 5.45 operation counts.
* **Repetition.** Phase 5.46 files: two runs (a, b) of six files. Join3: one run each at N = 325 and N = 845 (no repetition; the 32 chunk-module CPU times
  of N = 845 have min / median / max 34.8 / 36.9 / 88.9 s). Everything else once. The a / b spread is 0.1–15 %. No confidence intervals are claimed.
  Failed attempts that are not in the ledger (wrong `LEAN_PATH`, aborted runs, one failed generator call) cost about 0.3 CPU min.
* **Negative controls** (all compile and evaluate to `false`): a flipped bit in a passing pair of the packed range-test certificate (two encodings:
  single numeral and 16 kbit pieces), checksum + 1 for the validation (1,078 and 9,016 entries), a flipped bit in entry 4,000 of the packed validation
  certificate (two encodings). Python asserts that each corruption changes the expected value.
* **Hygiene.** The new Lean files are in `results/phase5.47/exp_range/` (not `lean/dev/`: no workflow runs). The workflow's forbidden-construct `grep`
  (`sorry`, `native_decide`, `implemented_by`, `axiom`, `unsafe`, `extern`, …) is applied to all 31 files by `verify.py`; axioms printed: none or `propext`.

## 3. Measurements

### 3.1 Join3 on this machine

| item | wall s | CPU s | kernel s | elaboration s | max RSS |
|---|---|---|---|---|---|
| `lake build MCycles.Join3` (shared base, not counted below) | 20.6 | 34.9 | – | – | 2.1 GB |
| **N = 325, 8 modules** | 113 | **107.5** | 46.2 (43 %) | 28.7 (+ 13.4 typeclass inference, 8.5 interpretation, 7.1 import) | 2.3 GB |
| N = 845 `Data` + `Y0`–`Y8` + `YAll` | 46 | 55.3 | – | – | 2.4 GB |
| N = 845 chunks `C0`–`C31` (32) | ≈ 1,362 | ≈ 1,284 | – | – | 3.4 GB |
| N = 845 `All` (assembly) | 22 | 21.0 | – | – | – |
| **N = 845 total (44 modules)** | **1,430** | **1,360** | **1,071 (79 %)** | 149 | 3.4 GB |

Growth of Join3 between the two complete points: 107.5 → 1,360 CPU s, ×12.7 for ×2.6 in N, i.e. N^2.7 here (the Phase 5.42 figures 65 → 1,689 s give
N^3.4; N⁴ is the asymptotic operation count of Phase 5.45 §1, not what is seen at these sizes). The Phase 5.42 single-file figure for N = 845 was 1,689 s
(other runner, user CPU, includes parsing); this machine is 1.24× faster for Join3.

### 3.2 SMJ blocks here against Phase 5.46 (CI run 2), kernel seconds, same theorem files

| theorem | CI run 2 | here, run a / b | factor here / CI |
|---|---|---|---|
| `sort_1000` | 0.435 | 0.865 / 0.848 | 2.0 |
| `sort_10000` | 9.11 | 15.7 / 12.6 | 1.4–1.7 |
| `merge_10000` | 0.427 | 0.909 / 1.04 | 2.1–2.4 |
| `vP_1078_W845` | 0.457 | 1.49 / 1.47 | 3.2 |
| `range_325_1000` | 0.335 | 1.13 / 1.15 | 3.4 |
| `range_325_9000` | 17.3 | 114 / 126 | 6.6–7.3 |
| `range_845_1000` (1 run) | 0.866 | 2.21 | 2.6 |
| `gen_10000` (1 run) | 0.466 | 0.824 | 1.8 |

The SMJ blocks are slower here than in the CI runs, Join3 is faster (1.24×). Because of the pinning confound this is **not** used to adjust the model, and no
conclusion is drawn about what a CI runner would show. The decision rests on the same-machine numbers.

### 3.3 New measurements (this machine; kernel = profiler "type checking")

| experiment | result | kernel s | wall s | CPU s | RSS |
|---|---|---|---|---|---|
| sort n = 3·10³ / 3·10⁴ (gen 3·10⁴: 3.58 s) | 85 / **91 µs** per element and level | 3.46 / 44.7 | 3.7 / 44.9 | 3.5 / 43.7 | 0.92 / **6.0 GB** |
| range, 4,000 pairs, one list | `base` (as 5.46) | 13.9 | 24.1 | 23.4 | 1.07 GB |
| same, table passed as a numeral | `tlit` | 13.1 | 24.7 | 24.4 | 1.05 GB |
| same, 4 lists of 1,000 | `chunk4` | **3.59** | 13.8 | 13.2 | 1.02 GB |
| range, 9,000 pairs, 9 lists of 1,000 (literals) | `chunk9` (0.96 ms/pair) | **8.64** | 34.8 | 32.6 | 1.66 GB |
| range, 9,000 pairs, packed, one numeral | `pack9` | 6.52 | 10.1 | 10.0 | 1.29 GB |
| range, 9,000 pairs, packed, **16 kbit pieces** | `pack9p` (0.78 ms/pair) | 7.0 | 7.5 | **7.3** | 1.27 GB |
| validation 1,078 entries: vP / T1 (table payload) / T2 (+ butterfly) | 1.26 / 0.96 / **0.51 ms** per entry | 1.36 / 1.03 / 0.554 | 3.7 / 3.1 / 3.1 | 3.6 / 3.1 / 3.0 | 0.66 / 0.64 / 0.59 GB |
| validation 9,016 entries, T2, literal list | 0.67 ms/entry | 6.04 | **74.2** | **72.6** | 1.43 GB |
| validation 9,016 entries, T2, packed, one numeral | 0.48 ms/entry | 4.35 | 10.6 | 10.2 | 1.71 GB |
| validation 9,016 entries, T2, packed, **16 kbit pieces** | 0.48 ms/entry | 4.34 | 10.8 | **5.2** | 1.68 GB |

Pieces of the range test at 4,000 pairs (kernel, including the literal): `powonly` 1.39 s, `uonly` 2.37 s, `yonly` 2.13 s, `tabs` (two table lookups)
1.77 s, `tabslit` 1.54 s, `cheap` 2.98 s. The wall time of the 9,016-entry packed-pieces file (10.8 s) exceeds its CPU time (5.2 s) by 5.6 s: not explained
(the single-numeral file has wall ≈ CPU).

Counts (Phase 5.45 `bench.json`): N = 325: F = 57,817, Q = 52,980, E = F + 2Q = 163,777, merge steps + raw pairs 245,373, 36,241 range-tested pairs;
N = 845: E = 1,090,043, merge + raw 1,505,415, 174,768 pairs; N = 1,371: E = 2,847,396. Certificate size: packed 36 bits per pair (9,000 pairs: 40.5 kB) and
46 bits per entry (9,016 entries: 52 kB) against Lean text of 171 kB (range, whole file) and 213 kB (validation, whole file) for the literal lists. Certificate
generation: Join3 `genmods.py` at N = 325: 1.8 s Python, 804 kB; SMJ generation is Phase 5.45's `smj.py` (N = 845: 3.4 s build + 8 s validation in Python, not re-measured).

## 4. Why did the range-test cost grow with n? (Part C; observations vs hypotheses)

**Observations (measured here).**

1. Per pair at N = 325, single literal list: 1,000 pairs 1.1–1.2 ms, 2,000 pairs 2.0 ms, 4,000 pairs 3.5 ms (these include ≈ 0.4 ms/pair of literal type checking),
   **9,000 pairs 12.7–14 ms** (114–126 s against 1.13 s for 1,000): ∝ n^1.8–2.0.
2. **Content is not the main factor:** 1,000 pairs from the head / tail / evenly spaced: 1.32 / 0.81 / 1.22 s (a 35 % spread, with 0 / 11 / 5 passing pairs).
3. **The table is not the cause:** passing it as a numeral (`tlit`) changes nothing (13.1 vs 13.9 s at 4,000 pairs).
4. **No single number operation is the cause:** the pieces of `rt` alone are cheap at 4,000 pairs (1.4–2.4 s each including the literal); only the full `rt` is slow.
5. **Chunking reduces it (the growth was not observed when the same pairs were evaluated in shorter lists):** the same 4,000 pairs in 4 lists of 1,000 take **3.59 s instead of 13.9 s**; 9,000
   pairs in 9 lists of 1,000 take **8.64 s instead of 114–126 s** (13–14×), 0.96 ms per pair, linear. The caches are shared across the lists in that
   experiment, so a cache-size effect alone does not explain it.
6. The validation loop over one 9,016-entry list does **not** show it (0.51 → 0.48 ms per entry from 1,078 to 9,016), so it is not a property of every list recursion.
7. In large single-literal files much of the wall clock is in no profiler category (74.2 s wall against 24.2 s profiled for the 9,016-entry literal file; 8.8 of
   18.2 s for `tabs` at 4,000 pairs); it is absent in packed files (0.0–0.1 s) and small in `chunk9` (1.9 s).
8. **Elaboration of a packed certificate is superlinear in the size of the numeral:** one 104 k-hex-digit numeral takes 5.87 s to elaborate, one 81 k-digit
   numeral 3.32 s (ratio 1.77 against a squared-length ratio of 1.65); the same numbers written as 16,384-bit pieces (the `pk845` pattern of Join3's `Data` modules)
   take **0.42 s and 0.27 s**. The kernel time is unchanged (4.35 → 4.34 s; 6.5 → 7.0 s). CPU for the 9,016-entry packed file falls from 10.2 to 5.2 s.

**Hypotheses (not tested; the experiments do not discriminate between them).** (a) The kernel's evaluation of the full `rt` under a long `List.rec` has a cost that grows with the remaining list (pending
continuation, term size or an instantiation step), triggered only by the combination of the `let` chain of `rt` with the long recursion. (b) The
unattributed wall time is work outside the profiled phases (for example deallocation) proportional to the size of the single literal. (c) Numeral elaboration
(observation 8) uses a quadratic algorithm for long hexadecimal literals. **No claim is made about any cause**; what is supported is only that chunking lowered the cost in these experiments, on this machine, for this `rt` function.

**Consequences for Phase 5.46.** Its range-test constants at 9,000 pairs were taken on one long list, where the cost was 13–14× higher than for the same pairs in chunks: its model used 0.34–3.5 ms per pair, whose upper
end corresponds to the unchunked measurement. Allocation, large-number operations and parsing are not responsible (observations 3, 4; parsing ≤ 0.4 s in the 9,016-entry files);
literal elaboration (1.5–2.0 ms per entry/pair) and, for single numerals, numeral elaboration are, and both are removed by §5.

## 5. Part B: what reduces the overheads (small prototypes, measured)

| idea | prototype | result | verdict |
|---|---|---|---|
| 1. packed numeric certificate, kernel-checked decoding | 4×9 bits per pair / 3+25+9+9 bits per entry in a numeral, `Nat.rec` decoder (`dec1`, `decL`), slices by shift and mask; **numeral emitted as 16 kbit pieces** | 9,016 entries: 72.6 → **5.2 CPU s** (decode included in the 4.34 s kernel, 0.48 ms/entry); 9,000 pairs: literal chunked 32.6 → **7.3 CPU s** | **adopt**: biggest single saving |
| 2. block-based payload validation | entries are sorted by key, not by K, so blocks of equal K do not exist; replaced by a table lookup (idea 3) | – | not applicable as stated |
| 3. no repeated inverse powers | `vT1`: c_K from a packed table built once (`tbl`/`cOf`, the Join3 pattern) instead of `powM` per entry | 1.26 → 0.96 ms/entry (1,078 entries); same payload checksum as `vP` | adopt (needs a proof that the table loop equals 3⁻ᴷ mod 2^W) |
| 3b. bit reversal | `vT2`: five-round butterfly `brev32` + shift instead of a w-round loop | 0.96 → **0.51 ms/entry**; same checksum | adopt; limited to w ≤ 32 as written (N = 845 has w up to 34: one more round) |
| 4. range-test evaluation | chunking the pair list | 114–126 → 8.64 s for 9,000 pairs (literals), 7.0 s packed | adopt; no change of `rt` itself |
| 5. Lemma R instead of `tOK` in Join3 | not run | Phase 5.45 estimates 1–2 % of Join3 (19,276 `tOK` ≈ 23 s of 1,360 s here) | skip: the bottleneck is the scan, not `tOK` |

Soundness of what was changed (the statement checked by the kernel is the same in each case):

* **Packed decoding.** The kernel evaluates a closed total function `decL m (slice CODE)`; the theorem is about the value of that list. For an untrusted
  certificate the checker's own checks (count, order, entry validity, completeness) apply to the decoded list whatever numeral it came from. Negative
  controls evaluate to `false`. That the decoder reads back what the generator wrote matters for completeness of the generator, not for soundness.
* **Table payload.** The per-entry test `3^K · c ≡ 1 (mod 2^W)` is replaced by `c = cOf W (tbl N W (I3 W)) K`; this needs the lemma `cOf … K = (I3 W)^K mod 2^W`
  (induction over `tblAux`) and keeps the global check `3 · I3 W ≡ 1`. **Evidence here, not a proof**: the payload checksums of `vP`, `vT1`, `vT2`, `pk2` are identical
  at 1,078 and 9,016 entries.
* **Butterfly reversal.** `revB x n = brev32 x >> (32 − n)` equals `rev x n` for x < 2ⁿ, n ≤ 32 (Python mirror for n = 1…32; the kernel also accepts all 9,016
  real entries with the `revB` test, which equals the accepted `rev` test on that instance). No Lean proof was written.
* **Domains.** The validation benchmarks use the real field indices of N = 6…114 (w0 = 20, wext = 5) with a W = 845 payload (the Phase 5.46 design), not the N = 845
  domain (w0 = 24, W = 1,802). Phase 5.46 found no W effect beyond noise; at N = 845 the per-entry cost is **not measured**. The range test at N = 845 is
  measured on one 1,000-pair literal list only (scaled in the model by 1.96 from N = 325).

## 6. The cost model (heuristic) and the same-machine comparison

`model.py` (output `model_out.json`) takes the constants measured here: sort 81–112 µs per element and level (K); merge **46 µs per consumed element** (Nat keys; 0.92 s for the 20,000 elements consumed at n = 10⁴, which is 16,666 loop iterations and 3,334 equal pairs; the earlier per-iteration 55 µs figure under-counted consumed elements and is kept only as a cross-check) up to
105 µs (tuple keys, assumption); emitted pairs are charged at the same per-element constant (assumption); **C′: validation with decode 0.48 ms (kernel) or 0.53 ms (CPU) per entry, range 0.78 / 0.76 ms per pair at N = 325, × 1.96 at
N = 845**, the upper end with a ×1.6 allowance for growth beyond the measured sizes; 0.7 CPU s per certificate file of ≤ 9,000 entries (memory: ≈ 117 KB RSS
per entry above a 0.65 GB baseline); counts from Phase 5.45.

| N | E | Join3 CPU s | Join3 kernel s | C′ CPU s | C′ kernel s | **Join3 / C′ CPU** | **Join3 / C′ kernel** | variant K s (CPU basis) |
|---|---|---|---|---|---|---|---|---|
| 325 | 163,777 | 107.5 (measured) | 46.2 (measured) | 144–227 | 118–197 | 0.47–0.74 | 0.23–0.39 | 279–400 (sort alone 240–331) |
| **845** | 1.09·10⁶ | **1,360 (measured)** | **1,071 (measured)** | 1,018–1,607 | 859–1,423 | **0.85–1.33** | **0.75–1.25** | 2,194–3,141 (sort alone 1,865–2,567) |
| 1,371 | 2.85·10⁶ | 7,490 (Phase 5.42 figure 9,297 × 0.805, **not measured here**) | – | 3,399–5,376 | – | 1.39–2.20 | – | 6,671–9,672 |

**Correction of the merge term (review of Phase 5.46).** Three counts must not be mixed: loop *iterations* (16,666 at n = 10⁴), *consumed elements* (20,000; each iteration consumes one or two) and *emitted pairs* (3,334 equal pairs at n = 10⁴; N = 325: 245,373 = merge steps + raw pairs from Phase 5.45, whose `merge_steps` counts consumed elements). The first version of this model multiplied a per-iteration constant (55 µs) by Phase 5.45's consumed-element count, which over-charged the merge by ≈ 20 %; the constant is now per consumed element (46 µs), raw pairs are charged at the same constant, and the model was recomputed. Effect: C′ at N = 845 changes from 1,032–1,607 to 1,018–1,607 CPU s (kernel 873–1,423 → 859–1,423 s), the ratio from 0.85–1.32 to 0.85–1.33; at N = 1,371 from 1.39–2.18 to 1.39–2.20. At N = 845 the merge term is ≈ 68 s (lower constant) to ≈ 158 s (upper constant, unchanged) of 1,018–1,607 s, i.e. 5–10 %; the correction lowers only the lower end, by ≈ 14 s (≈ 1 %). **Outcome C is unaffected.**

Reading:

* **K is not viable in the variant measured:** the largest measured sort is n = 3·10⁴ (44.7 s kernel, 6.0 GB). All K times in the table and the memory figures of ≈ 29 GB (N = 325) and ≈ 190 GB (N = 845) are **extrapolations** of the time per element and level (81–112 µs, flat between 10³ and 3·10⁴) and of the memory per element (176–190 KB), i.e. 5.5× (N = 325) and 36× (N = 845) beyond the largest measured n. The conclusion does not rest on the exact values: even the lowest time constant puts the sort alone above Join3's measured time at N = 325.
* **C′ is slower than Join3 at N = 325 and at best 1.3× faster at N = 845.** The ratio rises with N in the model because Join3 grows like N^2.7 here (measured
  between the two complete points) and C′ like E ∝ N² (model). At N = 1,371 the model reaches 1.4–2.2, but there Join3 is not measured here (a scaled figure
  from another runner), the entry count 2.85·10⁶ is ×17 the count at N = 325 (163,777) but **≈ 316 times the largest single certificate piece measured** (9,016 entries); the model treats
  it as ≈ 316 independent validation-entry chunks (N = 845: ≈ 121; N = 325: ≈ 18). That is a different count from the **482 files** in the CPU model at N = 1,371: the model charges its 0.7 s per-file cost on `ceil((E + raw pairs) / 9,000)` files, i.e. it packs the 2.85·10⁶ validation entries **and** the range-test raw pairs (about 1.5 × 10⁶ more at this size) into ≈ 9,000-item files, so 482 ≈ 316 validation files + ≈ 166 range-test files; 482 × 0.7 s ≈ 337 s of the 3,399–5,376 s. Chunked scaling assumes (i) chunks of ≲ 9,000 entries with a constant per-entry cost, (ii) bounded memory per chunk (≈ 117 KB per entry above a 0.65 GB baseline, not accumulated across files), (iii) 0.7 CPU s fixed cost per file, and (iv) that composing the chunks (counts and the `prev` order across chunk boundaries) is free and provable. None of (i)–(iv) was measured at N = 1,371. This is a **hypothesis**, not a finding.
* **Omissions in favour of SMJ that the model contains:** Join3's untouched parts (`k1Loop`, `kTail`) are in its 1,360 s and not in the C′ model; the generator, the
  soundness lemmas and chunk-composition checks of a real C′ checker are not in it; at N = 845 the per-entry validation cost with W = 1,802 is not measured.
  **Allowances against SMJ:** the ×1.6 growth allowance at the upper end; tuple-key merge steps at 105 µs.
* Phase 5.44's table puts Join3 plus its Lean check at ≈ 335 of 470–710 CPU hours for m = 115 (N = 3,499); even a large gain on that part is bounded at about 3.5×
  overall (heuristic).

## 7. Direct comparison with Phase 5.46

| Phase 5.46 statement | Phase 5.47 |
|---|---|
| "Join3 whole-module CPU times compared with SMJ kernel times" | Removed: Join3 measured here (N = 325 and N = 845 complete, kernel and CPU separately) and compared like for like (§6). |
| "different runners" | One machine, pinned, sequential. The Phase 5.46 theorems re-run here are 1.4–3.4× slower than on CI, `range_325_9000` 6.6–7.3× (§3.2). |
| "the model interval contains 1 at N = 845 and N = 1,371" (0.51–1.61, 0.96–3.17) | Same machine: 0.85–1.33 (CPU) / 0.75–1.25 (kernel) at N = 845, with Join3 measured. Kernel sorting excluded outright. |
| "a literal certificate costs 2.4–5.7 ms per entry (rest of wall)" | **Confirmed** (8.2 ms/entry wall, 8.1 ms/entry CPU for 9,016 literal entries) and **removed**: 0.57 ms/entry CPU with a packed certificate in 16 kbit pieces. |
| "the range-test cost per pair rises with n; not explained" | Chunking reduced the cost 13–14× (about linear afterwards); the kernel mechanism is unidentified (§4). |
| "validation with payload 0.29–0.82 ms per entry (CI)" | The same design costs 1.26–1.38 ms here; with table payload + butterfly 0.48–0.51 ms here (2.6×). |
| "Lean did not run in the cloud session (no toolchain)" | **Superseded**: the toolchain and Mathlib cache install in this container; Join3 builds in 20 s with the cache. Clean m ≤ 114 builds remain far beyond a session. |
| "Join3 N = 845: 1,689 s" (Phase 5.42, other runner) | 1,360 CPU s here (complete); "about N⁴" growth is not seen at these sizes (N^2.7 between 325 and 845 here, N^3.4 on the Phase 5.42 numbers). |
| "merge sort is Θ(E log E)" | Holds in time up to 3·10⁴ (85–91 µs per element and level); memory is ≈ 176 KB per element. |

Corrections of earlier claims (each supported by the above): (i) Phase 5.46's range-test constants at 9,000 pairs were taken on one unchunked list and are 13–14× higher than the chunked cost (§4);
(ii) "Join3 costs about N⁴" is asymptotic only (preprint adjusted); (iii) "no toolchain in the cloud session"; (iv) the first draft of this phase's own report (Outcome B, 1.15–1.82).
No earlier file was changed except the preprint (§11) and the roadmap.

## 8. Recommendation

* **Close the SMJ branch in its current form.** Do not write `Join5`, and do not pursue kernel sorting.
* **Keep (reusable, measured):** (1) packed numeric certificates decoded by a small `Nat.rec` function, numerals emitted as 16 kbit pieces (a 14× CPU cut for
  certificate-heavy checks); (2) chunk long lists into theorems of ≲ 10³–10⁴ items (13–14× for the range test in these experiments; also bounds memory; the kernel reason is unknown); (3) payload from a packed table
  and butterfly bit reversal (2.6× per entry); (4) the finding that elaboration, not the kernel, dominated the literal certificates. These apply to any future
  list-heavy kernel checker, including Join3's own certificates, whose `Data` modules already use the piece pattern.
* **Not recommended:** a measurement at N ≥ 1,371. It costs about 2 CPU hours for Join3 alone and the only reason to run it is the extrapolated ratio of 1.4–2.2 (over ≈ 316 chunks, §6).
  If the owner chooses to pursue m = 115 (N = 3,499), the first question is whether Join3's own cost, ≈ 335 of 470–710 CPU hours, is the part worth attacking.

## 9. Mathematical validity and limits

* No new theorem about Collatz cycles. The Lean files of this phase are **benchmarks**: closed statements `f args = true/false` proved by `decide +kernel`; none enters
  `MCycles`, none is imported by a checker; `lean/` and the workflows are unchanged.
* Expected values (checksums) come from the Phase 5.46 Python mirror (`gen_bench`), an independent computation of the same functions. For some experiments the
  expected checksum is `0` (no passing pair in that slice: the head list, six of the nine chunks); those check the traversal, not the positive outcome of the range test.
  The tail, spaced and packed experiments contain 5–20 passing pairs per 1,000.
* The model is heuristic; C′ is not a checker. Join3 at N = 845 is one run; the repetition elsewhere is two runs for six files and one run otherwise; there is no variance
  estimate. The mechanisms in §4 are open, as is the wall time > CPU time of the packed-pieces file (§3.3).

## 10. Resource consumption

Experimental CPU (user + sys, `ledger.jsonl`, 101 runs): **41.2 CPU minutes**, of which: Mathlib cache download 2.6, Join3 N = 325 with its generation 1.8, Join3 N = 845
(44 modules) 22.7, Join3 base build 0.6, Phase 5.46 re-runs 5.4, range, sort, validation and packing experiments 8.1. Not in the ledger: failed attempts ≈ 0.3 min;
Python verifiers and tests ≈ 3 min (5.42 verify 1.2 min, 5.43–5.47 and the unit tests ≈ 1.8 min). **Total ≈ 45 CPU minutes against the target of 60 and the ceiling of
120.** No GitHub Actions minutes, no m = 115, no clean rebuild, no CI change. Peak memory 6.0 GB (sort, 3·10⁴).

## 11. Current mathematical contribution and external-review readiness

See `docs/external-review-readiness.md`. Preprint: `docs/preprint/main.tex` was corrected where facts changed (date line; the sentence that a cloud session cannot install
Lean; Join3's growth; one sentence recording that a sort-merge join was benchmarked and gave no practical speed-up); author identity, responsibility, affiliation,
bibliography `TODO`s and any submission decision are untouched and remain the owner's. Nothing was sent or published.

## 12. Reproduction

**A. Re-derive every table from the saved evidence (no Lean, about 15 s).** From a clean checkout:

```
cd <repository root>
results/phase5.47/reproduce.sh      # = tar xzf results/phase5.47/logs.tgz -C results/phase5.47 (raw logs, 100 files), then collect.py, model.py, verify.py
PYTHONPATH=src python3 -m unittest tests.test_phase547
```

`collect.py` exits with status 1 and lists the problems if a log is missing, a return code is missing or non-zero, a Lean benchmark has no profiler output or no
kernel time, a label is duplicated, an expected module or experiment is absent, or a theorem benchmark has no (or a forbidden) `#print axioms` line. Setup records
(cache download, `lake build`, generator runs) are checked for the return code only.

**B. Re-run the measurements (about 45 CPU minutes, one core).** Needs the toolchain; this container reaches releases.lean-lang.org and cache.mathlib.org.
Do **not** run the scripts inside `results/phase5.47/`: `tm.py` appends to that directory's `ledger.jsonl` and overwrites its `logs/*.log`, which would mix new runs into the
original evidence (and `collect.py` would then flag duplicate labels). Instead copy only the scripts into a sibling directory; the runners find `lean/` relative to their own
location (`../../lean`), so a sibling of `results/phase5.47` works, and the original ledger, logs, measurements and `model_out.json` stay untouched:

```
cd <repository root>; ROOT=$PWD
P=$ROOT/results/phase5.47_rerun; mkdir $P            # must not exist yet
cp results/phase5.47/{tm.py,join3_run.sh,smj46_run.sh,exp_run.sh,gen_range_exp.py,gen_valid_exp.py,gen_sort_exp.py,collect.py,evidence.py,model.py,verify.py,ledger_show.py} $P/
cp -r results/phase5.47/exp_range $P/                # generators rewrite these files; verify.py compares them with the generators
# (the ledger and logs are deliberately NOT copied: $P/ledger.jsonl and $P/logs/ start empty)
GEN=$(mktemp -d)                                  # generated Join3 N = 325 modules
OUT=$ROOT/lean/.lake/build/lib/lean               # absolute: the scripts cd into lean/
curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | sh -s -- -y --default-toolchain leanprover/lean4:v4.35.0-rc3
export PATH=$HOME/.elan/bin:$PATH LEAN_NAT_MAX_SIZE=2147483648
(cd lean && lake exe cache get && lake build MCycles.Join3)      # never a bare `lake build` (default target = all of MCycles)
python3 lean/scripts/genmods.py 325 340 50000000 0 4 $GEN
$P/join3_run.sh 325 $GEN $OUT r1                  # modules Data Y0 YAll C0 C1 C2 C3 All
# N = 845 uses the committed modules lean/MCycles/J845 (Data Y0..Y8 YAll C0..C31 All), in two steps:
MODS="Data Y0 Y1 Y2 Y3 Y4 Y5 Y6 Y7 Y8 YAll C0 C15" $P/join3_run.sh 845 $ROOT/lean $OUT r1
MODS="$(for i in $(seq 1 14) $(seq 16 31); do printf 'C%d ' $i; done) All" $P/join3_run.sh 845 $ROOT/lean $OUT r1     # about 22 CPU min
$P/smj46_run.sh a sort_1000 sort_10000 merge_10000 vP_1078_W845 range_325_1000 range_325_9000 range_845_1000 gen_10000 imp_base
$P/smj46_run.sh b sort_1000 sort_10000 merge_10000 vP_1078_W845 range_325_1000 range_325_9000
python3 $P/gen_range_exp.py ALL; python3 $P/gen_valid_exp.py; python3 $P/gen_sort_exp.py
PFX=R $P/exp_run.sh a base_head_1000 base_tail_1000 base_spaced_1000 base_spaced_2000 base_spaced_4000 tlit_spaced_4000 cheap_spaced_4000 tabs_spaced_4000 \
   tabslit_spaced_4000 chunk4_spaced_4000 powonly_spaced_4000 uonly_spaced_4000 yonly_spaced_4000 chunk9_spaced_9000 pack9_spaced_9000 pack9_neg_spaced_9000 \
   pack9p_spaced_9000 pack9pneg_spaced_9000
PFX=V $P/exp_run.sh a vP_1078 vT1_1078 vT2_1078 vT2neg_1078 vT2_9016 vT2neg_9016 pk2_9016 pk2neg_9016 pk2p_9016 pk2pneg_9016
PFX=S $P/exp_run.sh a gen_30000 sort_3000 sort_30000
python3 $P/collect.py && python3 $P/model.py && python3 $P/verify.py
```

The new ledger and logs live only in `results/phase5.47_rerun/` (do not commit that directory); compare its `model_out.json` and `measurements.json` with the preserved ones in `results/phase5.47/`. If the original directory is re-run by mistake, `collect.py` reports duplicate labels and exits 1; restore it with `git checkout results/phase5.47` and `tar xzf results/phase5.47/logs.tgz -C results/phase5.47`. The wall-clock figures depend on the machine
(§3.2); the checks assert structure and evidence completeness, not equal timings.

Checks run in this phase (actual results): `PYTHONPATH=src python -m unittest discover -s tests`: **129 tests OK** at the first run of this phase (11 import errors without
`PYTHONPATH=src` and without `pip install -e .`: environment, not code); after the review-fix pass the suite has **141 tests, all passing in CI (run 49778463316)** (the 12 added tests are the evidence-regression tests of `tests/test_phase547.py`, now 17); verifiers 5.42, 5.43, 5.44, 5.45: all checks passed; 5.46 `--quick`: all checks
passed; 5.47 `verify.py`: all checks passed; `lake build MCycles.Join3` succeeded; all Lean files of this phase compile, axioms none / `propext`. The workflow `lean-dev.yml` was
**not** run for this phase (nothing under `lean/dev/`, `Join3.lean` or `Join4.lean` changed).

## Files

`results/phase5.47/`: `tm.py`, `join3_run.sh`, `smj46_run.sh`, `exp_run.sh` (runners), `gen_range_exp.py`, `gen_valid_exp.py`, `gen_sort_exp.py` (generators), `exp_range/` (31 Lean files),
`ledger.jsonl`, `measurements.json`, `environment.json`, `model.py`, `model_out.json`, `evidence.py` (completeness rules used by `collect.py` and `verify.py`), `collect.py`, `reproduce.sh`, `verify.py`, `logs.tgz`, `logs_tail/`; `tests/test_phase547.py` (17 tests, including regression tests for missing or corrupted evidence);
`docs/external-review-readiness.md`.
