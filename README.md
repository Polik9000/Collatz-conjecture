# Collatz: binary structure and coefficient stopping time

**Status:** exploratory computational mathematics  
**Current focus:** Syracuse valuations and Terras's coefficient stopping time conjecture  
**Language:** Python 3.10+  
**Research audit:** 1 December 2026

This repository is a small, reproducible computational project about the Collatz map. It began with questions about binary endings, powers of two, and the number of steps needed to reach 1. A literature review showed that the core exponent/valuation structure is already classical. The current project therefore focuses on transparent implementation, exact identities, reproducible tests, and finite exploration of a more specific known question.

> **No claim of a new proof or counterexample.** Finite verification, negative average drift in a 2-adic model, and exact residue-class identities do not by themselves prove the Collatz conjecture.

## 1. The maps

The ordinary Collatz map is

    C(n) = 3n + 1, if n is odd;
           n / 2,   if n is even.

For odd positive x, define the accelerated odd-to-odd Syracuse map

    a = v2(3x + 1)
    S(x) = (3x + 1) / 2^a,

where v2(m) is the exponent of the largest power of 2 dividing m.

The integer a records how many consecutive divisions by two follow the 3x+1 step before the next odd value appears.

## 2. Finite exponent patterns

For a fixed finite pattern (a_1, ..., a_r), let

    A_j = a_1 + ... + a_j
    A   = A_r
    A_0 = 0

Repeated substitution gives the exact affine identity

    S^r(n) = (3^r * n + K) / 2^A

with

    K = sum from j=1 to r of 3^(r-j) * 2^A_(j-1).

The condition that the r-th accelerated value is odd gives

    3^r * n + K = 2^A  (mod 2^(A+1)).

Because 3^r is invertible modulo 2^(A+1), this picks out one odd residue class modulo 2^(A+1). Its density among odd residue classes is 2^(-A).

This is an exact and useful coding of finite Syracuse-valuation patterns. It is **not a new theorem**: it is a reformulation of classical parity-vector/residue-class results and the established affine Syracuse iterate formula. See [Prior work and novelty audit](docs/prior-work.md).

## 3. The 2-adic model

In the Haar-measure model on odd 2-adic integers, the Syracuse valuation variables are independent Geometric(1/2) random variables:

    P(a_j = k) = 2^(-k), for k >= 1
    E[a_j] = 2

So the mean logarithmic change of the linear coefficient per accelerated step is

    log2(3) - 2 < 0.

This is a standard 2-adic model calculation. It describes typical 2-adic inputs, not every positive integer. Positive integers are a countable measure-zero subset of the 2-adic integers, so the model does not eliminate exceptional integer trajectories.

## 4. Direct Collatz research track: paradoxical prefixes

For the shortcut map

    T(n) = (3n + 1) / 2, if n is odd;
           n / 2,         if n is even,

a prefix of j steps from n>2 has the exact form

    T^j(n) = (3^q / 2^j) * n + E_j(n),  E_j(n) >= 0,

where q is the number of odd inputs among the first j steps.

Following Rozier and Terracol, call the prefix paradoxical when

    3^q / 2^j < 1
    T^j(n) >= n.

The coefficient predicts contraction, yet the actual value has not descended below its start. The positive affine remainder explains the discrepancy.

**This is directly connected to the full Collatz conjecture.** Rozier and Terracol prove that if there are only finitely many paradoxical prefixes with starting value greater than 2, then the Collatz conjecture follows. Thus a proof that the paradoxical set is finite would prove Collatz; a counterexample to Collatz would force infinitely many paradoxical prefixes.

### Published census and our independent reproduction

The peer-reviewed 2026 paper by Rozier and Terracol reports exactly 593 paradoxical prefixes starting at n <= 4,614, initiated by 550 distinct values. It reports no additional prefixes for 4,615 <= n <= 2.8 x 10^19 using the computations described in the paper. The conjecture that no prefix exists above 4,614 is not proved.

Our independent Python implementation reproduces all 593 prefixes for 3 <= n <= 5,000, including the seven reported (j,q) groups. A direct scan through 1,000,000 starting values finds no additional prefixes. This is a reproducibility check only; it does not extend the published verified range.

Run the independent census:

    python -m collatz_research.paradoxical --max-n 5000 --out-dir results/generated/paradoxical

The program uses exact integer comparisons, records the affine remainder as an exact rational, and stops each tested orbit at 1. It raises an explicit timeout or repeated-state error rather than silently treating an unfinished orbit as convergent.

### Related but distinct: Terras's coefficient stopping time

Terras's conjecture asks whether the first time the coefficient 3^d/2^k drops below 1 is exactly the first time the orbit falls below its start. This is related to, but not identical with, finiteness of all paradoxical prefixes: a later paradoxical prefix can occur after an earlier descent.

A November 2026 preprint by Elias De Jesús reports that a counterexample to Terras's coefficient stopping time conjecture would require at least 82 maximal odd runs in its first-crossing word. This is a preprint, not a peer-reviewed journal article or a formal Lean verification. It does not settle the full Collatz conjecture.

### Phase 2: parity words, remainders, and the infinite tail

Phase 2 works with parity words rather than starting integers. Summary (details and status labels in [`docs/phase2-report.md`](docs/phase2-report.md)):

- **PROVEN (using the published R–T Theorem 2.4 and Lemma B.1):** every paradoxical sequence satisfies n < 2^j. Hence each parity word has at most one paradoxical start, its canonical residue n0. No source we checked states this explicitly for all j; it is implicit in Lagarias (1985), Theorem E.
- **PROVEN:** an exact near-cycle criterion. A word is paradoxical iff 2^j d(v) <= R(v) - 3(2^j - 3^q), where d(v) = R(v)·3^(-q) mod (2^j - 3^q). The case d = 0 is the classical cycle equation, so any finiteness proof must also exclude nontrivial cycles.
- **COMPUTATIONALLY VERIFIED:** a word-based enumerator that is complete for all n finds exactly 588 paradoxical sequences with j <= 80. This matches the published census and uses no excursion or delay records.
- **Known, not new:** the conditional remainder generating function (already in a 2025 preprint by S. Riche).
- **FAILED APPROACHES:** conditional moments, partial-order ideals and harmonic-mean pruning cannot exclude the near-critical words where paradoxes occur.
- **No proof of finiteness or of Collatz is claimed.**

    python -m collatz_research.investigation_c --max-length 64 --out-dir results/phase2
    python -m collatz_research.parity_words --max-length 80 --method pruned --out-dir results/phase2

### Phase 3: runs of ones in paradoxical sequences

Summary (details, labels and the review log in [`docs/phase3-report.md`](docs/phase3-report.md)):

- **PROVEN (elementary):** a paradoxical sequence with `k` runs of ones satisfies `q <= G_k log2(1 + (k+1)/Λ)`, where `Λ = j ln2 − q ln3` and `G_k = (θ^k − 1)/(θ − 1)`, `θ = log2 3`.
- **PROVEN given Rhin's bound:** finitely many paradoxical sequences have at most `k` runs (certified thresholds), and every one of length `j >= 32` has more than `log_θ j − log_θ log2 j − 9.4454` runs.
- **Known method:** these results transfer the Simons–de Weger / Brox cycle theory to paradoxical windows, as Rozier–Terracol Remark 5.5 proposes. Only the step replacing cyclicity is new. No improvement of the cycle results is claimed.
- **COMPUTATIONALLY VERIFIED (record-free, budgeted, complete):** exactly 38 paradoxical sequences have at most 7 runs of ones. The cell `(j,q) = (92,58)` contains exactly the five published starts.
- **No proof of finiteness or of Collatz is claimed.** Observed run counts grow roughly linearly; the method gives only a logarithmic bound.

    python -m collatz_research.run_bounds --max-runs 7 --out-dir results/phase3

### Closed Phase 5 investigations

[Phase 5.1](docs/phase5.1-report.md) records the continued-fraction pattern in the finite census. [Phase 5.3](docs/phase5.3-report.md) proves that the midpoint CRT comparison has exactly the rejection power of the canonical-start test. Both investigations closed with NO-GO.

## 5. Reproduce the original experiments

Install and run tests:

    python -m pip install -e .
    python -m unittest discover -s tests -v

Run the Syracuse exponent and contraction experiment:

    python -m collatz_research.experiment --max-n 100000 --max-r 15 --pattern-length 3 --out-dir results/generated

The experiment writes:
- a JSON summary of total stopping times and block statistics;
- a CSV of observed finite exponent prefixes and their 2-adic model probabilities;
- a CSV comparing coefficient contraction, the model probability, and actual descent;
- a plain-text report.

All arithmetic uses Python arbitrary-precision integers. Result files can be regenerated with the commands above.

## 6. Repository structure

- `src/collatz_research/core.py` — exact Collatz/Syracuse arithmetic and finite-pattern residue classes.
- `src/collatz_research/experiment.py` — exponent-pattern and coefficient-contraction experiments.
- `src/collatz_research/terras.py` — coefficient stopping time versus first descent.
- `src/collatz_research/paradoxical.py` — exact enumeration of paradoxical prefixes.
- `src/collatz_research/paradoxical_bounds.py` — exact parity-word remainder and coefficient calculations.
- `src/collatz_research/parity_words.py` — Phase 2 parity-word enumerator, start bound and near-cycle criterion.
- `src/collatz_research/remainder_stats.py` — conditional remainder sums, generating functions and moments.
- `src/collatz_research/investigation_c.py` — reproducible Phase 2 experiment driver.
- `src/collatz_research/run_bounds.py` — Phase 3 run-growth bounds, certified thresholds and budgeted classification.
- `tests/` — arithmetic, residue-class, and stopping-time tests.
- `docs/mathematics.md` — derivations and proof boundaries.
- `docs/methodology.md` — original experiment design and interpretation.
- `docs/prior-work.md` — literature review and novelty audit.
- `docs/research-roadmap.md` — next questions and reproducibility plan.
- `docs/phase2-report.md` — Phase 2 research report (results, failures, open problems, review log).
- `docs/parity-word-enumerator.md`, `docs/remainder-generating-function.md` — Phase 2 derivations.
- `docs/literature-audit-phase2.md` — Phase 2 literature and novelty audit.
- `docs/phase3-report.md`, `docs/run-growth-bounds.md`, `docs/literature-audit-phase3.md` — Phase 3 report, proofs and audit.
- `docs/notes-cs.md` — Czech project summary.
- `results/` — finite baseline outputs.

## 7. Background reading

- Riho Terras, [A stopping time problem on the positive integers](https://doi.org/10.4064/aa-30-3-241-252), *Acta Arithmetica* 30 (1976), 241–252.
- Jeffrey C. Lagarias, [The 3x+1 problem and its generalizations](https://doi.org/10.1080/00029890.1985.11971528), *American Mathematical Monthly* 92 (1985), 3–23.
- Daniel J. Bernstein and Jeffrey C. Lagarias, [The 3x+1 conjugacy map](https://doi.org/10.4153/CJM-1996-060-x), *Canadian Journal of Mathematics* 48 (1996), 1154–1169.
- Terence Tao, [Almost all orbits of the Collatz map attain almost bounded values](https://arxiv.org/abs/1909.03562), *Forum of Mathematics, Pi* 10 (2022), e12.
- Elias De Jesús, [Realizer Bounds and Repetition Constraints at the First Coefficient Crossing in the 3x+1 Problem](https://hexagonmath.org/2611.00459v4), v4 preprint (November 2026).

See [docs/prior-work.md](docs/prior-work.md) for what each reference establishes and the status of the 2026 preprint.

## Citation and licensing

See [CITATION.cff](CITATION.cff). No software license has been selected yet; until a license is added, reuse is subject to the default copyright rules.
