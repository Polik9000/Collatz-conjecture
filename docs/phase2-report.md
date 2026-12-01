# Phase 2 research report: parity words, remainders and paradoxical sequences

**Date:** 1 December 2026. **Branch:** `ccr-07441dde-c4tc0l`, stacked on PR #1
(`research/initial-setup`).

**Objective:** to decide whether the exact structure of parity words and their
affine remainders can prove that there are only finitely many paradoxical
Collatz sequences. By Rozier–Terracol, Cor. 3.3, that finiteness would imply
the Collatz conjecture.

## 0. Answer in one paragraph

**No, not with the methods of this phase.** We proved two exact, uniform
structural facts:

- every paradoxical sequence has `n < 2^j`, so each parity word has at most
  one paradoxical start;
- a word is paradoxical exactly when its remainder is "nearly divisible" by
  `2^j − 3^q`. This is the near-cycle criterion.

We also built an enumerator that is complete for all `n`. It reproduces the
whole census for `j <= 80` without any excursion or delay records.

The method fails at a precisely identifiable point. The criterion's slice
`d = 0` is the Collatz cycle equation, and the word-to-start map is the 2-adic
conjugacy. The per-length bound is therefore exponential (`n < 2 j^{13.3} 2^{0.3691 j}`),
and no statistical or order-theoretic property of `R` separates paradoxical
words from the exponentially many near-critical words that are not
paradoxical. Statistical bounds are moreover not deterministic proofs.

A uniform finiteness proof must at least solve the nontrivial-cycle problem.
It must also control how far an orbit can climb back from a small minimum
(§6). **This phase contains no proof or disproof of the Collatz conjecture.**

## 1. Results table

| # | Result | Label | Where |
|---|---|---|---|
| 1 | `n < 2^j` for every paradoxical `(n,j)`; `n <= Bmax(j,q) < 2^j` | PROVEN, assuming published R–T Thm 2.4 and Lemma B.1. Implicit in Lagarias 1985, Thm E (non-explicit `k_0`) | enumerator doc §2 |
| 2 | At most one paradoxical start per parity word, namely `n0(v)` | PROVEN (corollary of 1) | §2 |
| 3 | `n < 2(3/2)^q` when `3^q < 2^{j-1}`; `n < 2^{j+1}(3/5.12)^q` when near-critical and `q > 12`; overall `n < 2^{0.513439 j + 1.486562}` | PROVEN (case ii uses Lemma B.1; `q <= 12` uses the `j <= 20` enumeration) | §2.1 |
| 3b | Asymptotically sharper: `n < 2 j^{13.3} (3/2)^q < 2 j^{13.3} 2^{λ j}`, `λ = 0.36907…`; the growth rate `λ` of `Bmax` is attained | PROVEN given Rhin (R–T Prop. 6.3); found by reviewer D | §2.1(iv) |
| 4 | Near-cycle criterion: `v` is paradoxical iff `2^j d(v) <= R(v) − 3D`, with `d(v) = R·3^{-q} mod D` | PROVEN, elementary | §3 |
| 5 | Barrier: finiteness requires the absence of nontrivial cycles (`d = 0` slice) | PROVEN, elementary (already implied by R–T Cor. 3.3) | §3 |
| 6 | No paradoxical word has exactly one run of ones | PROVEN (uses Lemma B.1 and the `j <= 20` enumeration). Re-proves R–T Remark 5.5 | §4 |
| 7 | All paradoxical sequences with `j <= 80`, any `n`: exactly 588, in groups (8,5):5, (27,17):50, (46,29):231, (54,34):2, (65,41):244, (73,46):56 | COMPUTATIONALLY VERIFIED (exact, `j <= 80`). Agrees with R–T Thm 5.3 | `results/phase2/` |
| 8 | Safe pruning rule; explored/eliminated node counts | PROVEN safe; performance measured | §5 |
| 9 | Conditional sum `S(j,q)` and generating function `F_j` | PROVEN. **Already published** (Riche 2025 preprint) | GF doc §1 |
| 10 | Second-moment generating function, `k`-th moment recurrence | PROVEN, routine; no novelty claimed | GF doc §2 |
| 11 | Moment and partial-order pruning of near-critical words | FAILED APPROACH (93% of words at `j=20, q=12` pass; bounds exceed word counts) | GF doc §4 |
| 12 | Harmonic-mean pruning in the enumerator | FAILED APPROACH (removes 1–4 nodes) | §5.3 |
| 13 | Independence heuristic (`n0` uniform and independent of `R`) | HEURISTIC, shown false by data | GF doc §4 |
| 14 | Conditional finiteness from Collatz plus rate bounds on delay and excursion | PROVEN conditional implication; a routine generalization of R–T §6, not progress toward Collatz | §6 below |
| 15 | Minimum number of runs of ones in a paradoxical word is 3, 6, 9, 12, 13, 17 at `j = 8, 27, 46, 54, 65, 73`; every group's `n`-range and `d`-range equals R–T Table 1 | COMPUTATIONALLY VERIFIED (`j <= 80`) | §7 |
| 16 | "Paradoxical words have at least `c·j` runs of ones for some `c > 0`" | CONJECTURE (data only) | §7 |

Section numbers in the "Where" column refer to `docs/parity-word-enumerator.md`
unless they say "GF doc" (`docs/remainder-generating-function.md`) or "below"
(this report).

## 2. Genuine mathematics vs implementation achievement

**Mathematical content that is correct and uniform in `j`:** results 1–6 and
14. Their weight, honestly assessed:

- Results 1–3 are short consequences of published bounds. The inequality is
  implicit in Lagarias's proof of Theorem E (1985). What we add is the
  explicit all-`j` statement, the exact dependence on `q/j`, and its use in the
  enumerator.
- Result 4 is an elementary reformulation that puts paradoxical sequences in
  the same frame as the Böhm–Sontacchi cycle equation. Its main value is
  diagnostic: it locates the barrier (result 5).
- Result 6 independently re-proves a published remark.
- Result 14 is R–T's own §6 argument with general functions. It assumes
  Collatz, so it runs in the converse direction to R–T Cor. 3.3.

**None of these is a significant advance toward Collatz.**

**Implementation achievement:** result 7 together with the enumerator.

- It is an independent check of the published census for `j <= 80`.
- It is complete for all `n`, by Theorem 2.4.
- It uses no Oliveira e Silva or Roosendaal records and does not assume
  convergence.
- Three independent methods and an independent oracle agree.
- It does **not** extend the published range: R–T already exclude all
  `93 <= j <= 301,993`.

## 3. Answers to the Investigation C questions

1. **Can we bound the number of parity words with large remainder?** Yes,
   exactly (`exact_tail_counts`) and by moments. But the count of words with
   `E >= N(1 − 3^q/2^j)` grows like `C(j, q*)`, which is exponential. Such
   bounds only cap the number of candidate words, not of paradoxical starts.
2. **Can conditional moments eliminate broad classes?** Only far from the
   critical ratio, where `1 − ρ` is close to 1. Paradoxes do not occur there
   anyway. Near `q* = floor(j log_3 2)`, the necessary condition
   `E >= 3(1−ρ)` is satisfied by most words (116,950/125,970 at `j=20`).
   **FAILED.**
3. **Can the partial order reduce the search space?**
   - `E` is antitone (R–T Lemma 2.3, and earlier Halbeisen–Hungerbühler
     Lemma 4). So `{E >= x}` is an order ideal, but it is large near-critically.
   - `n0(v)` is not monotone along the order: `0^{j-q}1^q` has the largest `E`
     and also nearly the largest `n0 = 2^j − 2^{j−q}`.
   - The remainder bound in our pruning rule already contains the
     order-theoretic maximum (`R(w) <= R(0^{s−p}1^p)`).
   - **No further gain.**
4. **Can harmonic-mean bounds improve pruning?** No. For a fixed start, the
   identity `1 + E/(Cn) = Π_k(1 + 1/(3m_k))` makes the harmonic-mean
   information equivalent to `R`. For future steps, the bound `(10/9)^p` is
   weaker than the suffix bound. Measured: 1 extra node at every tested
   `J <= 50`. **FAILED.**
5. **Can any resulting bound be made uniform in `j`?** Results 1–4 are
   uniform. Finiteness is not, for the reason stated next.

## 4. Exactly where the method fails

Fix `j` and a near-critical `q`. By Theorem 3.1, the paradoxical words are
those with `2^j d(v) <= R(v) − 3D`, where

- `d(v)` is the residue of `R(v)·3^{-q}` modulo `D = 2^j − 3^q`;
- the number of words is `C(j,q) ≈ 2^{0.95 j}`;
- `D` can be as small as about `2.56^q`;
- `R(v)` ranges up to `2^j (3/2)^q`.

Proving finiteness means showing that, for all large `j`, **no** word has its
twisted residue `d(v)` below `E(v) − 3(1−ρ)`. Three facts block every
word-level approach we tried:

- **(a) Cycles are a special case.** The case `d(v) = 0` is the open cycle
  problem. Present methods exclude cycles only with a bounded number of odd
  runs (Simons–de Weger; Hercher).
- **(b) Words carry no size information about the start.** By Corollary 2.3,
  the paradoxical words of length `j` are exactly the parity words of the
  integers `3 <= n <= Bmax`. So any property of words that singles them out is
  a property of the orbits of specific integers below `2^{0.51 j}`. The 2-adic
  conjugacy `v -> n0(v)` (Bernstein–Lagarias) mixes sizes, and we found no
  structure of `R` that predicts when `n0(v)` is small. The data shows only a
  mild correlation (large `R` tends to mean large `n0`).
- **(c) Size statistics cannot work.** Moments, tails and the partial order
  measure the *size* of `R`. The criterion depends on `R` *modulo D*. Size
  statistics are blind to this arithmetic.

**Conclusion.** The parity-word method reduces finiteness to an
approximate-cycle problem of the same type as, and at least as hard as, the
cycle problem. That is the precise point of failure.

## 5. Review log: independent checks and disagreements

| Reviewer | Task | Outcome |
|---|---|---|
| A: derivation | Re-derive C1–C8 without seeing the repository | C1, C2, C3, C4, C6, C7 verified; C8 logic verified. **Errors found** (see below) |
| B: literature | Novelty audit | GF identity already in Riche 2025. `n < 2^j` implicit in Lagarias 1985, Thm E. Ellison's statement verified. Roosendaal records extended |
| C: implementation | Brute-force oracle from the specification only | Agrees on all words `j <= 10`, all paradoxical pairs `j <= 16`, and sums `j <= 12`. Added as `tests/test_independent_oracle.py` |
| D: adversarial | Attack proofs, code and labels | see §5.1 |

**Disagreements and how they were resolved**

1. **Exponent constants (reviewer A vs primary).**
   - The primary used `0.36907` and `0.486565`. Reviewer A showed that the
     true values are `λ = 0.3690702464…` and `κ = 0.4865612336…`, so
     `0.36907` was rounded the wrong way (explicit failures at
     `(q, j) = (1636, 2594)`, among others).
   - Reviewer A proposed `n < 2^{0.513439 j + 1.486561}`. The primary
     objected that `1 + κ = 1.48656123…`, so `1.486561` is itself rounded
     down.
   - **Resolution:** the constants are now computed with 60-digit Decimal
     logarithms and `ROUND_CEILING`, giving `0.369071`, `0.513439` and
     `1.486562`. The exact forms (`2(3/2)^q` and `2^{j+1}(3/5.12)^q`) are the
     stated theorems.
2. **The `q <= 12` near-critical cases (reviewer A).** `Bmax(8,5) = 129`
   violates the case (ii) formula. **Resolution:** the exponent statement for
   `q <= 12` is now derived from the complete `j <= 20` enumeration, not from
   `Bmax`.
3. **Hypotheses of the conditional theorem (reviewer A).** As first drafted,
   `M_T(m) <= m^β` fails at `m = 1` and `d_T(n) <= (log n)^A` fails at `n = 2`.
   **Resolution:** the hypotheses are restricted to odd `m >= 3` and to
   `n > N1`; Lemma 1.3 justifies `m >= 3`. The condition `14.3 δ β <= 1`
   suffices.
4. **Plan claim withdrawn.** The plan's statement "`n < 2^{0.514 j}` from
   Ellison alone" was too strong (the user flagged this). It is replaced by
   the case analysis of §2.1.
5. **Novelty of Investigation A (reviewer B).** The plan said a literature
   audit was required before any claim. The identity turned out to be
   published, and no novelty is claimed.

### 5.1 Adversarial review (reviewer D)

Reviewer D tried to break the work and failed on the core results:

- Theorem 2.1, Corollary 2.2 and Theorem 3.1 (including the edge case
  `D = 1`).
- Pruning safety: monotonicity checked on 6,448,500 parameter cases with
  `J <= 120`; an independent numpy scan agrees at `J = 30, 44, 56, 64`.
- The harmonic rule and the exponent rounding.
- Prop. 4.1 and the barrier remark.
- Every inequality of Lemma 6.1 on all 288 sequences with `j <= 64`.

Issues found, and their resolution (all accepted):

| # | Severity | Issue | Resolution |
|---|---|---|---|
| D1 | major | §2.1 called the exponent 0.5134 "sharp for this method" and §5.4 said `N_J ~ 2^{0.51 J}`. False: Rhin gives `n < 2 j^{13.3} 2^{λ j}`, and `log2 N_J / J` tends to about 0.369 | Added §2.1(iv) with exact checks (`j < 1500`) and data (`j <= 3000`). Sharpness claim withdrawn. Complexity statement corrected |
| D2 | major | Corollary 2.3 omitted `3^q < 2^j` (counterexample `(7,5)`) | Condition added; computations were unaffected |
| D3 | minor | Dependencies missing from PROVEN labels (Thm 2.4 in Thm 2.1; Lemma B.1 in Thm 3.1 ⇒; enumeration in Prop. 4.1) | Labels now name every dependency |
| D4 | minor | "Explored nodes stay below `N_J`" is false for small `J` | Restricted to `J >= 44`; docstring aligned |
| D5 | minor | "418 of 666" mixed entries with no admissible extension | Corrected to 327 of 575 (91 have no extension) |
| D6 | minor | Prop. 4.1 needs attribution (Steiner 1977 one-cycle method; R–T Remark 5.5) | Attribution added; no novelty claimed |
| D7 | major (framing) | §6 is R–T §6 with general functions; H2 is redundant in the polylog example; H1 contains Collatz | §6 rewritten accordingly |
| D8 | minor | "What is new" overstated: a direct scan of `n <= N_J` is already complete using only Thm 2.4 | Reworded: an independent record-free reproduction with a constant-factor saving, not an extension |

## 6. Conditional finiteness (assumes Collatz plus rate bounds)

**Lemma 6.1 (PROVEN; uses R–T Cor. 4.3 and Rhin via R–T Prop. 6.3).** Let
`(n,j)` be paradoxical and let `m` be the smallest odd term among
`n, …, T^{j−1}(n)`. Then:

1. `m >= 3`;
2. `2^j m^q <= (3m+1)^q`;
3. `m < q/(3 ln(2^j/3^q)) < (q/3) j^{13.3} < j^{14.3}/3`;
4. `n <= T^j(n) <= M_T(m)`, where `M_T(m)` is the maximum of the forward
   orbit of `m`;
5. if the orbit of `n` reaches 1, then `j < d_T(n)`.

*Proof.*

1. `q >= 1`, so an odd term exists. It is not 1, by Lemma 1.3.
2. The harmonic mean `h` of the odd terms is at least `m`, so
   `(3 + 1/m)^q >= (3 + 1/h)^q >= 2^j` (R–T Cor. 4.3).
3. From step 2, `j ln 2 − q ln 3 <= q ln(1 + 1/(3m)) < q/(3m)`.
   - Rhin gives `j ln 2 − q ln 3 >= j^{−13.3}`, with `u0 = 0` and
     `H = j >= 2`.
   - Then use `q < j`.
4. `m = T^i(n)` for some `i < j`, so `T^j(n)` lies on the forward orbit of
   `m`.
5. If `d_T(n) <= j`, then `T^j(n)` is 1 or 2, which is less than `n`. ∎

**Proposition 6.2 (PROVEN conditional implication; a routine generalization
of R–T §6).** Assume:

- **(H1)** every orbit reaches 1 (the Collatz conjecture), and
  `d_T(n) <= Δ(n)` for all `n > N1`;
- **(H2)** `M_T(m) <= X(m)` for all integers `m >= 3`, with `X`
  nondecreasing.

Then every paradoxical start `n > N1` satisfies
`n <= X(floor(Δ(n)^{14.3}/3))`. So if `X(floor(Δ(n)^{14.3}/3)) < n` for
all `n > N0 >= N1`, there are only finitely many paradoxical sequences.

*Proof.* By Lemma 6.1, `m < j^{14.3}/3 < Δ(n)^{14.3}/3`, so
`n <= X(m) <= X(floor(Δ(n)^{14.3}/3))`. Each start `n <= N0` has only
finitely many paradoxical lengths, by (H1) and Lemma 6.1(5). ∎

**How to read this.**

- **It is R–T's own §6 argument** (`m <= n <= M_T(m) <= m^β`,
  `j < α log n`, Cor. 4.3 with Rhin), with general functions in place of
  `α log n` and `m^β`.
- **(H1) contains the Collatz conjecture.** The statement is therefore
  "Collatz plus a rate bound implies finitely many paradoxical sequences".
  That is the converse direction of R–T Cor. 3.3. **It gives no progress
  toward proving Collatz.**
- **Examples.**
  - With `Δ(n) = C (log n)^A`, (H2) is redundant. For `m > N1`,
    `M_T(m) <= m 2^{d_T(m)} <= m 2^{C (log m)^A}`, because
    `(3x+1)/2 <= 2x`; for `m <= N1`, `M_T(m)` is bounded by a constant. Since `m <= (C log n)^{14.3 A}/3`, this gives
    `n <= 2^{O((log log n)^A)}`, which is eventually less than `n`.
  - With `Δ(n) = n^δ`, (H2) is needed. `X(m) = m^β` with `14.3 δ β <= 1`
    suffices.
- **"Weaker than R–T" holds only as an implication.** R–T's Conjecture 6.2
  assumes the delay bound and derives the excursion bound from it. Our
  examples instead assume excursion bounds separately.
- **A cruder route.** Without `m`, §2.1(iv) gives
  `j > (log2 n − 13.3 log2 j − 1)/λ`. So delays `d_T(n) <= α log2 n` with
  `α < 1/λ ≈ 2.71` would already imply finiteness. Observed delays are much
  larger, so this has no practical use.

**What finiteness needs beyond Collatz.** For large `n`, no odd value
`m <= d_T(n)^{14.3}/3` on the orbit of `n` may climb back to at least `n`.

## 7. Alternative route: run-bounded finiteness (open)

The m-cycle literature excludes cycles whose parity word has at most `m` runs.
The analogous program for paradoxical sequences:

- **One run (PROVEN, Prop. 4.1).** No paradoxical sequence has a one-run word.
- **Two runs (OPEN; derivation started).** For
  `v = 0^a 1^{b1} 0^{c1} 1^{b2} 0^{c2}`, write the start as
  `n = 2^a(2^{b1} y − 1)` and the second odd block as `2^{b2} u − 1`. Paradox
  is equivalent to

      u D <= 2^{a+c2}(2^{b1+c1} − 2^{b1} + 3^{b1}) − 3^{b1},
      3^{b1} | 2^{c1}(2^{b2} u − 1) + 1    (u >= 1).

  - From the divisibility, `u >= 3^{b1}/2^{c1+b2}`.
  - With Lemma B.1, an exponent count in each regime of `(b1, c1, b2)/q`
    suggests a contradiction once `q` is large.
  - A rigorous case analysis is **not done**.
  - COMPUTATIONALLY VERIFIED: no two-run paradoxical word with `j <= 80`
    (the minimum observed run count is 3).
- **Data.** In the `j <= 80` enumeration, the minimum run counts per group are
  3, 6, 9, 12, 13, 17 for `j = 8, 27, 46, 54, 65, 73`. The ratio of runs to `j`
  stays between 0.19 and 0.38. The smallest odd term in a paradoxical sequence
  is at least 23 for every `j >= 27`. This suggests
  CONJECTURE 16 (run count grows linearly with `j`).
- **Limit of this route.** Even a theorem "at most `m` runs implies finitely
  many" for every fixed `m` would not give finiteness unless combined with a
  lower bound on the run count that tends to infinity. That lower bound is the
  analogue of Hercher's cycle-length bounds.

**Other routes**
- **Excursion route (§6).** The precise target is: for large `n`, no odd
  `m <= d_T(n)^{14.3}/3` on the orbit of `n` satisfies `M_T(m) >= n`.
- **Extending R–T's verified range.** The extended Roosendaal delay records
  (literature audit §4) would move R–T's bound from 2.8e19 to about 4.66e19.
  This is conditional on that external record table, which we have not
  verified.
- **Compiled enumerator.** A compiled sieve could reach `j = 92`
  (`N_92 ≈ 3.3e11`) and independently close the last published group.

## 8. Reproduction

    python -m pip install -e .
    python -m unittest discover -s tests -v
    python -m collatz_research.investigation_c --max-length 64 --out-dir results/phase2
    python -m collatz_research.parity_words --max-length 80 --method pruned --out-dir results/phase2

- `results/phase2/manifest.json` records the command, git commit, Python
  version and exact scopes.
- Timings depend on the machine. The `J = 80` run took 395 s
  (316,394,405 explored nodes, 158,197,203 eliminated) on the session
  container.
