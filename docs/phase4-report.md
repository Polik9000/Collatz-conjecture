# Phase 4 research report: arithmetic of run realizers

**Date:** 1 December 2026.
**Branch:** `ccr-d25373a3-let5yd`, based on `main` at `b804443` (PR #3 merged).
**Proofs:** `docs/run-realizer-arithmetic.md`.
**Literature:** `docs/phase4-literature-audit.md`.
**Code:** `src/collatz_research/run_realizers.py`; tests in `tests/test_run_realizers.py`.
**Results:** `results/phase4/`.

## 0. Answer in one paragraph

**This phase contains no proof or disproof of the Collatz conjecture and does
not establish finiteness of paradoxical sequences.** The main line of attack,
deriving a linear lower bound on the number of runs from the arithmetic of the
run realizers, **FAILED**. The failure is now precise. Three results explain
it:

1. **Ordinary realization.** Every word has a positive realizer satisfying
   all run congruences. A restriction specific to paradoxical words would
   require an additional hypothesis (Theorem 2.1, Corollary 2.3).
2. **Relaxed chains.** The storage assumptions S2/S3 and the size inequality
   admit geometric growth at rate `√θ` (Proposition 5.5). The two fixed-
   coefficient Baker-shaped inequalities of Proposition 5.6 admit growth
   even closer to the size-only rate. Neither construction verifies the
   exact run recurrence on an integer Collatz orbit.
3. **Finite run-count data.** Among the 593 known paradoxical sequences,
   the smallest inclusive lower-tail probability for run count among words
   with the same `(j,q)` is about 11.56%.

**Recommendation:** close this run-count approach. Simultaneous smallness
of two residues of the same word remains a question in the exact criterion.

## 1. Research question

Phase 3 proved, given Rhin's bound, that a paradoxical window has more than
`log_θ j − log_θ log2 j − 9.45` runs of ones. Data suggest about `0.2–0.4·j`
runs (Phase 2 Conjecture 16). Phase 3 showed that size bounds alone cannot
give more than `log`. The Phase 4 question (plan §3, Q\*):

> Can restrictions using only per-run arithmetic (the realizers `y_i`, exact
> 2- and 3-adic valuations, and linear forms in logarithms across consecutive
> runs) improve the run lower bound beyond `c·log j`? If not, prove it, and
> identify what a linear bound `k ≥ cj − C` would need.

## 2. Results

| # | Result | Label | Novelty (see audit) | Where |
|---|---|---|---|---|
| 1 | Exact run-realizer model: necessary and sufficient conditions, boundary cases, integer paradox test | PROVEN | KNOWN in substance | proofs §1 |
| 2 | Congruence completeness (the paradoxical-start assertion uses the Phase 2 start bound): 3-adic endpoint class, backward construction, realizer progression `y_i(t) = y_i(0) + t·3^{Q_i}2^{J_i}`, `t = 0` on paradoxes | PROVEN | KNOWN in substance (parity-vector bijection; 3-adic backward class) | §2 |
| 3 | Question A: ordinary realization congruences exclude no word | PROVEN | consequence of 2 | §2 |
| 4 | Per-run linear form `0 < Γ_i < min((2^α−1)/(3^βy), 2^{1−β'}/y')`; exact valuations; 2- and 3-adic floors | PROVEN | the 3-adic one-sided use is PARTLY KNOWN (rStation 206 Lemma 4.2, unrefereed); the archimedean four-log form was not found | §3 |
| 5 | `β_{i+1} < 1 + 1.73·10^{13}(1+ln B)A_iA_{i+1}` | PROVEN (uses Matveev's published theorem, in the form of Bugeaud–Mignotte–Siksek Thm 9.4; the statement was checked only in that secondary source) | routine application; vacuous for `j ≤ 4·10^{11}` | §3 |
| 6 | Naive storage `β_{i+1} ≤ log2 y_i + C` is false; a `log β` term is needed (explicit 2- and 3-adic families) | PROVEN | — | §3 |
| 7 | S3 ⇒ S2 | PROVEN | — | §4 |
| 8 | Storage S2/S3 with `ε = C log j` | CONJECTURED | data: 77M transitions | §4 |
| 9 | S2 ⇒ `q < 14.01·θ^{k/2}(log2 Z* + ε)`; with Rhin, `k ≥ 2 log_θ j − 2 log_θ log2 j − O(1)` | PROVEN implication; CONDITIONAL on S2 + Rhin | factor 2 over P3.4 | §5.2 |
| 10 | Storage barrier: S2 + S3 + size admit chains with `q ≍ θ^{k/2}` (inference barrier for those inputs only) | PROVEN | — | §5.3 |
| 11 | Baker barrier: the stated fixed-coefficient inequalities and size admit relaxed chains with growth rate `ρ > θ(1 − 3.1·10^{−13})`; coefficient exactly 1 only sketched | PROVEN for those inputs | — | §5.3 |
| 12 | Run counts of the 593 known words are typical for `(j,q)` | COMPUTATIONALLY VERIFIED (exact percentiles) | — | §4 below |
| 13 | Linear run bound via realizer arithmetic | **FAILED** | — | §5 below |

## 3. Derivations (summary; full proofs in the proofs file)

**The model.** With `z_t = T^t(n) + 1` and run `i` starting at `s_i`, the
realizer is `y_i = z_{s_i}/2^{β_i}`. For every internal gap,

    2^{α_i+β_{i+1}} y_{i+1} = 3^{β_i} y_i + 2^{α_i} − 1,

with `y_i` odd and `α_i = v2(3^{β_i}y_i − 1)` exactly. These conditions, plus
`2^{α_k} | 3^{β_k}y_k − 1` when `α_k ≥ 1`, are necessary and sufficient
(Theorem 1.1). The one boundary subtlety: when the window ends inside a run,
the last realizer may be even. An early exploratory check missed this, and
the tests now pin it (`(n,j) = (7,2)`).

**Realizers form one progression.** All realizer vectors of a word are
`y_i(0) + t·3^{Q_i}2^{J_i}`, `t ≥ 0`. Here `Q_i` counts the ones before run
`i` and `J_i` the steps after it. So `y_i` remembers the past 3-adically and
encodes the future 2-adically. A paradoxical window always has `t = 0`.

**Per-run linear forms.** Dividing the recurrence by `3^{β}y` gives
`Γ_i = (α+β')ln 2 + ln y' − β ln 3 − ln y ∈ (0, 2^{1−β'}/y')`. A long next
run therefore needs `(2, 3, y, y')` to be nearly multiplicatively dependent.
Baker theory says this is impossible when `y, y'` are small, but only once
`β'` exceeds about `10^{13}·ln y·ln y'·ln B`.

**Two-step lemma.** If S2 holds (`β_{i+1} ≤ log2 y_i + ε`), then
`L_{i+2} ≤ θL_i + (θ−1)ε` for `L_i = log2 z_{s_i}`. Bits stored in the
realizer can feed the next run, but they then cost the run after it. Combined
with Phase 3's two-sided split this gives Theorem 5.3.

## 4. Experiments

Orbit and witness integers are exact. E2 ranks candidate defects using floating-point logarithms. Command:

    PYTHONPATH=src python -m collatz_research.run_realizers --out-dir results/phase4

Total runtime 56 s on the session container (E1 4.1 s, E2 51.7 s, E3 0.02 s).
`results/phase4/manifest.json` records parameters, Python 3.13.18, the
runtimes and SHA-256 hashes. The manifest records the base commit `b804443`
with a dirty working tree: the Phase 4 files were not yet committed when the
experiments ran.

| # | Scope | Exhaustive? | Outcome |
|---|---|---|---|
| E1 | all 593 known sequences; every window `(n, j)` with `1 ≤ n < 2^j`, `j ≤ 16` (131,054 windows with `q ≥ 1`) | yes, for that scope | Theorems 1.1 and 2.1 hold: decomposition, reconstruction, endpoint formula, 3-adic class, backward start and progression. No mismatch |
| E2 | storage defects: 7,702 transitions of the known sequences; 77,139,794 transitions into complete runs in windows `n < 10^6`, `j = 200` | yes, for that scope | table below |
| E3 | least 3-adic floor `f_3(α,β,β')` for `β ≤ 40`, `α ≤ 20`, `β' ≤ bitlength(3^β)+1` | yes | `f_3 ≥ 3^β·2^{−14.42}` throughout |
| E4 | relaxed chains from `L_1 = 20`, 24 runs | exact check | the storage chain satisfies size, S2 (`ε=0`) and S3 (`ε=1`), with `q = 7,652`; the size-only chain has `q = 2,071,751` |
| E5 | exact run-count percentiles of the 593 known words among all words with the same `(j, q)` | exact | table below |

**E2: storage defects.** The orbit scan omits transitions into a final run
extending past the window end. Values below are floating-point maxima
rounded to two decimals. The JSON gives exact witness integers.

| sample | `β'−log2 y` | `β'−log2 y−log2 β` | `θβ−log2 y'` | `θβ−log2 y'−log2(α+β')` |
|---|---|---|---|---|
| known paradoxical | 2.19 (`n=432, j=27`) | 1.19 | 6.34 (`n=1566, j=46`) | 2.76 |
| complete runs in windows `n<10^6`, `j=200` | 6.00 (`n=4095`) | 2.42 | 10.00 (`n=4095`) | 6.68 |

The extreme orbit witness is `n = 2^{12} − 1`: a run of 12 ones with `y = 1`,
then `α = 4` and `y' = 519 < 3^{12}`.

**The log term is necessary** (Proposition 3.4(a); `y = 5`, `α = 1`):

| `m` | 4 | 8 | 11 | 16 | 20 |
|---|---|---|---|---|---|
| `β` | 5 | 117 | 757 | 17141 | 508661 |
| `β'` | 5 | 8 | 15 | 16 | 21 |
| `β' − log2 y` | 2.68 | 5.68 | 12.68 | 13.68 | 18.68 |
| `log2 β` | 2.32 | 6.87 | 9.56 | 14.07 | 18.96 |

**E5: run counts are typical.** For each word, `P(K < k)` and `P(K ≤ k)`,
where `K` is the number of runs of ones of a uniformly random word with the
same `(j, q)`. Exact formula: `#{K = k} = C(q−1,k−1)·C(j−q+1,k)`.

| `(j,q)` | sequences | `k` range | `E[K]` | min `P(K ≤ k)` | max `P(K < k)` |
|---|---|---|---|---|---|
| (8,5) | 5 | 3 | 2.50 | 0.929 | 0.500 |
| (27,17) | 50 | 6–10 | 6.93 | 0.363 | 0.984 |
| (46,29) | 231 | 9–15 | 11.35 | 0.124 | 0.978 |
| (54,34) | 2 | 12 | 13.22 | 0.337 | 0.160 |
| (65,41) | 244 | 13–21 | 15.77 | 0.116 | 0.995 |
| (73,46) | 56 | 17–22 | 17.64 | 0.469 | 0.974 |
| (92,58) | 5 | 22–25 | 22.07 | 0.575 | 0.861 |

- The smallest inclusive lower-tail probability is exactly
  `15338536/132713007` (about 11.56%).
- 286 of 593 lie above the median.
- The mean of `k/E[K]` is 1.04 (range 0.79–1.44).

The minimum run counts that look "linear in `j`" (Phase 2 Conj. 16) are
exactly what random words with `q ≈ j/θ` have: `E[K] ≈ q(j−q)/j ≈ 0.23j`.

## 5. Failed approaches and why

1. **Combining congruences across runs (Question A).** FAILED for ordinary
   realization: every word has a positive realizer (Corollary 2.3).
2. **Baker constraints (Question B).** Proposition 3.2 is vacuous for
   `j ≤ 4·10^{11}`. For the two fixed-coefficient inequalities and size,
   the relaxed witness in Proposition 5.6 limits the possible relative
   coefficient improvement to less than `6.7·10^{−13}` for the stated `K`.
3. **Linear run lower bound (Question C).** FAILED using the size and
   storage inequalities. A relaxed chain with geometric run growth at rate
   `√θ` satisfies all three inequalities (Proposition 5.5).
4. **Uniform-in-`k` obstruction (Question D).** The two-step lemma is
   uniform in `k`. Its leading exponent is attained in the relaxed model.

**Prediction check.** The plan predicted, before any computation, that the
main line would end as "a barrier theorem plus a modest conditional local
lemma". That is what happened. We tried to falsify it with E3 and E4: E3
found no small 3-adic floors in the size-extremal regime (consistent with S3),
and E4 found no local obstruction to `√θ` growth.

## 6. What a linear run bound would need, and why even that is not enough

- A bound on the density of runs in orbit segments that start at a small
  term and return above the initial value would use information absent from
  the relaxed chains. The exact transition recurrence is another potential
  source of constraints.
- In the Phase 3 gain estimate `Λ < Σ_r 1/x_{ε_r} ≤ (k+1)/x_min`, a lower
  bound on `k` alone yields no contradiction. An incompatible upper bound
  on `k` would be one way to make progress.

## 7. Limitations

- The storage conjectures S2/S3 are supported by data on finite ranges only.
  Theorem 5.3 proves an implication from the stated transition inequalities.
  Corollary 5.4 also uses Rhin’s estimate as quoted in R–T Prop. 6.3.
- Proposition 3.2 depends on Matveev's theorem as stated in the secondary
  literature. Access is recorded in the audit. The Yu-based 3-adic analogue
  is stated only qualitatively.
- The barriers (Propositions 5.5, 5.6) concern inference from stated
  inequalities. Their witnesses need not satisfy the exact run recurrence
  or the realizer floors.
- E2 covers windows of length 200 from `n < 10^6`; E3 covers `β ≤ 40`.
- The manifest records an uncommitted working tree (§4).

## 8. Review log

| Reviewer | Scope | Outcome |
|---|---|---|
| Literature subagent | S1–S5 (model, 3-adic class, per-run linear forms, barriers, Matveev/Yu constants); 265 rStation preprints searched | Model and congruence results KNOWN (Terras 1976; Simons–de Weger §2.1; Hercher Lemma 8). One-sided 3-adic per-run bound PARTLY KNOWN (rStation 206 Lemma 4.2, unrefereed). No barrier theorem found. Matveev constant confirmed via Bugeaud–Mignotte–Siksek Thm 9.4. Labels corrected |
| Adversarial proof reviewer (blind re-derivation plus exact tests: about 4.9M model cases, 20,397 backward constructions, 483,782 aligned intervals, all 7,702 known transitions) | all statements of the proofs file | **No critical errors.** MAJOR: Cor. 5.4 had a reversed inequality (`2^j/D < 1/Λ`), corrected, conclusion unchanged; Prop. 5.6 overclaimed "coefficient cannot improve", now restricted to what is proved; Remark 5.7 overclaimed "local arithmetic", now restricted to the stated inequalities. MINOR: `ε ≥ 0` added to Thm 5.3; dependency of Thm 2.1(d) on the start bound stated; redundancy of condition 2(a) noted; "valid" added to Cor. 2.3; unused `K > θ` removed; barrier witness wording; `linear_form_holds` now checks the exact identity. Theorem 5.3 holds on all 593 sequences and is loose by a factor of about 28 |

## 9. Recommended next step

1. **Stop** the parity-word/run-count line: Phase 2 Conj. 16, run-bounded
   classifications, `K = 8`, sharper irrationality measures. Its remaining
   possible output is a factor-2 improvement conditional on S2.
2. The arithmetic that does distinguish paradoxical words is the
   **simultaneous smallness** of `n_0(v)` (mod `2^j`) and `x_j` (mod `3^q`)
   for the same word (Theorem 2.1 and the remark after Corollary 2.3). Any
   new attempt should start from that formulation. It is a problem about the
   joint distribution of the 2-adic and 3-adic residues of words. The cycle
   problem is its `d = 0` slice, so it includes the cycle problem and cannot
   be easier. We do not see a tractable entry point and do not recommend
   starting a Phase 5 on it without a concrete new idea.
3. If work continues on this repository, the most useful low-cost items are
   independent verifications: the R–T journal version, Rhin's original
   statement, and Matveev's constant.
