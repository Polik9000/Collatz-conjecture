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

1. **Congruences carry no information.** Combining the congruences
   `mod 3^{β_i}` over any number of runs gives exactly the classical
   statement that a parity word fixes `T^j(n) mod 3^q`, and every word is
   realized. So congruences alone cannot exclude any word (Theorem 2.1,
   Corollary 2.3).
2. **Local arithmetic hits a barrier.** Each run transition is a linear form
   in four logarithms, which yields genuine arithmetic restrictions
   (Lemma 3.1, Proposition 3.2). But combined with size, per-run Baker bounds
   give no visible gain over Phase 3's `log_θ j` run bound for
   `k ≤ 10^{12}`, and at most a `6.6·10^{−13}` relative gain in the
   coefficient asymptotically (Proposition 5.6). Even the strongest
   plausible local statement, the "storage" conjecture S2, gives only a
   factor 2: `k ≳ 2 log_θ j` (Theorem 5.3, a proven implication). From size
   plus storage alone, nothing more follows (Proposition 5.5).
3. **Run counts look typical.** The run counts of all 593 known paradoxical
   words are typical for random words with the same `(j, q)`. None lies in
   the lower 12% tail. So run counts are not what distinguishes paradoxical
   words.

**Recommendation:** stop the parity-word/run-count line. Any finiteness proof
must control the simultaneous smallness of the 2-adic and 3-adic residues of
a word, not its run structure.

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
| 2 | Congruence completeness: 3-adic endpoint class, backward construction, realizer progression `y_i(t) = y_i(0) + t·3^{Q_i}2^{J_i}`, `t = 0` on paradoxes | PROVEN | KNOWN in substance (parity-vector bijection; 3-adic backward class) | §2 |
| 3 | Question A: congruences alone exclude no word | PROVEN | consequence of 2 | §2 |
| 4 | Per-run linear form `0 < Γ_i < min((2^α−1)/(3^βy), 2^{1−β'}/y')`; exact valuations; 2- and 3-adic floors | PROVEN | the 3-adic one-sided use is PARTLY KNOWN (rStation 206 Lemma 4.2, unrefereed); the archimedean four-log form was not found | §3 |
| 5 | `β_{i+1} < 1 + 1.73·10^{13}(1+ln B)A_iA_{i+1}` | CONDITIONAL (Matveev, in the form of Bugeaud–Mignotte–Siksek Thm 9.4) | routine application; vacuous for `j ≤ 4·10^{11}` | §3 |
| 6 | Naive storage `β_{i+1} ≤ log2 y_i + C` is false; a `log β` term is needed (explicit 2- and 3-adic families) | PROVEN | — | §3 |
| 7 | S3 ⇒ S2 | PROVEN | — | §4 |
| 8 | Storage S2/S3 with `ε = C log j` | CONJECTURED | data: 77M transitions | §4 |
| 9 | S2 ⇒ `q < 14.01·θ^{k/2}(log2 Z* + ε)`; with Rhin, `k ≥ 2 log_θ j − 2 log_θ log2 j − O(1)` | PROVEN implication; CONDITIONAL on S2 + Rhin | new as a statement; factor 2 over P3.4 | §5.2 |
| 10 | Storage barrier: S2 + S3 + size admit chains with `q ≍ θ^{k/2}` (inference barrier for those inputs only) | PROVEN | — | §5.3 |
| 11 | Baker barrier: per-run linear forms + size admit chains with growth `θ(1 − 3·10^{−13})`; coefficient exactly 1 only sketched | PROVEN for those inputs | — | §5.3 |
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

All arithmetic is exact. Floats appear only in descriptive columns. Command:

    PYTHONPATH=src python -m collatz_research.run_realizers --out-dir results/phase4

Total runtime 56 s on the session container (E1 4.1 s, E2 51.7 s, E3 0.02 s).
`results/phase4/manifest.json` records parameters, Python 3.13.18, the
runtimes and SHA-256 hashes. The manifest records the base commit `b804443`
with a dirty working tree: the Phase 4 files were not yet committed when the
experiments ran.

| # | Scope | Exhaustive? | Outcome |
|---|---|---|---|
| E1 | all 593 known sequences; every window `(n, j)` with `1 ≤ n < 2^j`, `j ≤ 16` (131,054 windows with `q ≥ 1`) | yes, for that scope | Theorems 1.1 and 2.1 hold: decomposition, reconstruction, endpoint formula, 3-adic class, backward start and progression. No mismatch |
| E2 | storage defects: 7,702 transitions of the known sequences; 77,139,794 transitions of all windows `n < 10^6`, `j = 200` | yes, for that scope | table below |
| E3 | least 3-adic floor `f_3(α,β,β')` for `β ≤ 40`, `α ≤ 20`, `β' ≤ bitlength(3^β)+1` | yes | `f_3 ≥ 3^β·2^{−14.42}` throughout |
| E4 | relaxed chains from `L_1 = 20`, 24 runs | exact check | the storage chain satisfies size, S2 (`ε=0`) and S3 (`ε=1`), with `q = 7,652`; the size-only chain has `q = 2,071,751` |
| E5 | exact run-count percentiles of the 593 known words among all words with the same `(j, q)` | exact | table below |

**E2: storage defects** (maxima, in bits; floats descriptive; witnesses in
the JSON):

| sample | `β'−log2 y` | `β'−log2 y−log2 β` | `θβ−log2 y'` | `θβ−log2 y'−log2(α+β')` |
|---|---|---|---|---|
| known paradoxical | 2.19 (`n=432, j=27`) | 1.19 | 6.34 (`n=1566, j=46`) | 2.76 |
| all windows `n<10^6`, `j=200` | 6.00 (`n=4095`) | 2.42 | 10.00 (`n=4095`) | 6.68 |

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

- No known paradoxical word lies below the 11.6th percentile of its run-count
  distribution.
- 286 of 593 lie above the median.
- The mean of `k/E[K]` is 1.04 (range 0.79–1.44).

The minimum run counts that look "linear in `j`" (Phase 2 Conj. 16) are
exactly what random words with `q ≈ j/θ` have: `E[K] ≈ q(j−q)/j ≈ 0.23j`.

## 5. Failed approaches and why

1. **Combining congruences across runs (Question A).** FAILED, by theorem:
   the congruences are equivalent to one residue class modulo `3^q`, or
   modulo `2^j` forward, and every class is realized (Corollary 2.3).
2. **Lower bounds on realizers from Baker theory (Question B).** The bound
   exists (Proposition 3.2) but is vacuous for `j ≤ 4·10^{11}`. Combined
   with size it changes the `log_θ` coefficient by at most a relative
   `6.6·10^{−13}` (Proposition 5.6). FAILED as a route to anything beyond
   `log`.
3. **Linear run lower bound (Question C).** FAILED. Every local mechanism we
   could formulate, including the conjectural optimum S2/S3, permits
   geometric run growth at rate at least `√θ` (Proposition 5.5). A linear
   bound would need a global statement about orbits that pass through a
   small value `x_s ≤ Z*` and climb back. That is a statement about
   pseudo-randomness of parities along a specific orbit, which is
   Collatz-hard.
4. **Uniform-in-`k` obstruction (Question D).** The two-step lemma is
   uniform in `k`, and so are the barriers. No uniform obstruction stronger
   than `θ^{k/2}` growth was found, and the barriers show none exists among
   local constraints.

**Prediction check.** The plan predicted, before any computation, that the
main line would end as "a barrier theorem plus a modest conditional local
lemma". That is what happened. We tried to falsify it with E3 and E4: E3
found no small 3-adic floors in the size-extremal regime (consistent with S3),
and E4 found no local obstruction to `√θ` growth.

## 6. What a linear run bound would need, and why even that is not enough

- **Needed for `k ≥ cj − C`.** A theorem that orbit segments starting below
  `Z* ≤ poly(j)` have parity words with a positive density of runs. Every
  argument based on sizes, congruences or local linear forms is blocked
  (§§2, 5 of the proofs).
- **Why it would not give finiteness.** In every exact criterion for paradox
  (the gain identity, Phase 3 P3.1 `Λ < Σ_r 1/x_{ε_r} ≤ (k+1)/x_min`, and
  the Phase 2 near-cycle criterion), the run count enters only as an upper
  bound on the available gain. More runs never contradicts paradox. A linear
  lower bound becomes useful only together with an **upper** bound
  `k ≤ c'j`, `c' < c`, on paradoxical windows. E5 shows that known
  paradoxical words have typical run counts, so no such upper bound is
  plausible.
- **Conclusion.** The run count is not the invariant that separates
  paradoxical words from the rest.

## 7. Limitations

- The storage conjectures S2/S3 are supported by data on finite ranges only.
  Theorem 5.3 is conditional on S2 and on Rhin's bound (used as quoted in
  R–T Prop. 6.3; not read in the original).
- Proposition 3.2 depends on Matveev's theorem as stated in the secondary
  literature. Access is recorded in the audit. The Yu-based 3-adic analogue
  is stated only qualitatively.
- The barriers (Propositions 5.5, 5.6) concern inference from stated
  inequalities. They do not exclude a cleverer global argument; they show
  that such an argument must be global.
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
