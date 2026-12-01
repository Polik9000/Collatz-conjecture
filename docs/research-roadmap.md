# Research roadmap

## Goal

The goal is to prove or disprove the Collatz conjecture. We must not confuse progress on a related conjecture, finite computation, or a statistical model with a solution of Collatz.

The most promising direct route identified so far is the finiteness of **paradoxical prefixes** introduced by Olivier Rozier and Claude Terracol.

## Track A — paradoxical prefixes (direct Collatz route)

Use the shortcut map:

    T(n) = (3n + 1)/2, if n is odd;
           n/2,       if n is even.

For a prefix of j steps starting at n>2, let q be the number of odd inputs. Write

    T^j(n) = (3^q / 2^j) * n + E_j(n),    E_j(n) >= 0.

A prefix is paradoxical when

    3^q < 2^j   and   T^j(n) >= n.

Rozier and Terracol prove:

    finitely many paradoxical prefixes with starts > 2
        => the Collatz conjecture.

Equivalently, if Collatz is false, there must be infinitely many paradoxical prefixes. This is a proved bridge to the actual Collatz conjecture.

### What is already known

Their peer-reviewed 2026 paper proves that there are exactly 593 paradoxical prefixes starting at n <= 4,614, initiated by 550 distinct values. It reports no additional prefixes for 4,615 <= n <= 2.8 x 10^19 using the computations described in the paper. Their conjecture that no prefix starts above 4,614 is not proved.

Our independent implementation in `src/collatz_research/paradoxical.py` reproduces the 593 records for 3 <= n <= 5,000 and the same seven (j,q) groups. A direct scan to 1,000,000 finds no additional records. This is an independent reproducibility check only; it does not extend the published verified range.

### Next tasks

1. **Audit the paper's exact computational definition.** Confirm the indexing convention, exclusion of trivial-cycle repetitions, and whether the enumeration counts prefixes or distinct starts. Preserve a small hand-checkable test set.
2. **Reproduce the 593 census independently.** Compare every exact tuple (n,j,q,T^j(n)) with the paper's appendix/table, not only the total count.
3. **Reimplement the paper's necessary conditions.** Phase 2 completed the parity-vector partial order analysis and the Section 4 harmonic-mean pruning test (see Phase 2 outcomes). Initial step completed: added exact rational remainder calculation, Theorem 2.4 lower/upper bounds, and tests for the adjacent 01-to-10 remainder inequality. Exhaustive checks cover every binary word through length 12 (8,191 words). Next, implement the full parity-vector partial order and the restrictions in Sections 4–5.
4. **Reproduce the paper's large-range verification architecture.** Identify precisely which external stopping-time and maximum-excursion records are used, which range is computationally covered, and which inequalities are proved. Do not describe the paper's 2.8e19 verification as our own.
5. **Study the remaining infinite tail.** The paper's heuristic is that no paradoxical prefix starts above 4,614. A proof of this finiteness/absence would prove Collatz. The research question is whether the remainder bounds and Diophantine approximation estimates can be strengthened into a uniform theorem for all larger starts.
6. **Independent proof review.** Every proposed inequality must be reduced to a standalone lemma with explicit hypotheses, then checked symbolically and by exact computation. Finite tests support a proof; they do not replace it.

### Phase 2 outcomes (December 2026)

See `docs/phase2-report.md` for full statements, labels and the review log.

- **Done: start bound.** Every paradoxical sequence has `n < 2^j`, so a word has at most one start. This is PROVEN from R–T Theorem 2.4 and Lemma B.1, and is implicit in Lagarias 1985, Thm E.
- **Done: exact near-cycle criterion.** `v` is paradoxical iff `2^j d(v) <= R(v) - 3D`, with `D = 2^j - 3^q`. Its `d = 0` slice is the cycle equation. This is a barrier: a finiteness proof must also exclude nontrivial cycles.
- **Done: complete enumeration for `j <= 80`.** The word enumerator finds all paradoxical sequences with `j <= 80`, for every `n`: 588 sequences. It uses only Theorem 2.4 and makes no convergence assumption. The pruning is proven safe, and node counts are reported.
- **Closed (FAILED APPROACH): statistical and order-based pruning.** Conditional moments, partial-order ideals and harmonic-mean pruning cannot separate the near-critical words where paradoxes live. The conditional generating function is already known (Riche 2025 preprint).
- **Conditional result (routine generalization of R–T §6).** Collatz plus rate bounds on delay and excursion implies finiteness. This is the converse direction to R–T Cor. 3.3 and gives no progress toward Collatz.
- **Sharper start bound.** Rhin gives `n < 2 j^{13.3} 2^{0.369 j}`, so `N_J = 2^{0.369 J + O(log J)}`. Every paradoxical sequence has `j` at least about `2.71 log2 n`.

### Phase 3 outcomes (December 2026)

See `docs/phase3-report.md` (proofs in `docs/run-growth-bounds.md`, audit in `docs/literature-audit-phase3.md`).

- **Done: run-bounded finiteness** (former priority 1), as a transfer of the Simons–de Weger / Brox cycle theory to non-periodic paradoxical windows, which is the programme proposed in R–T Remark 5.5.
  - **P3.2 (PROVEN, elementary):** `q <= G_k log2(1 + (k+1)/Λ)`. The only new step is a two-sided split at a small interior value, with `z_0 <= z_j` in place of cyclicity.
  - **P3.3 (PROVEN given Rhin):** finitely many paradoxical sequences with at most `k` runs, with certified `J(k)`.
  - **P3.4 (PROVEN given Rhin):** at least about `log_θ j` runs. The coefficient is the same as in the cycle literature; no improvement is claimed.
- **Done (COMPUTATIONALLY VERIFIED, record-free, budgeted):** exactly 38 paradoxical sequences have at most 7 runs (5 at `j = 8`, 33 at `j = 27`).
- **Done:** the cell `(92,58)`, former priority 4, is scanned exhaustively. It contains exactly the 5 published starts.
- **Closed (FAILED as a restriction):** near-cycle residue arithmetic (Direction A). The Phase 2 criterion is already exact. Residues carry no size information.
- **Not achieved:** finiteness. Observed run counts grow roughly linearly in `j`, while size-only methods are capped at `log_θ j`.

### Phase 4 options (honest assessment)

None of these is expected to prove finiteness with current tools.

1. **Linear lower bound on runs** (Phase 2 Conj. 16). This needs arithmetic of run realizations (the odd parts `y` in `z = 2^β y`) beyond anything in the cycle literature. A result would be new even for cycles. Attempt it only with a concrete arithmetic idea.
2. **Excursion from small values.** Every paradoxical window passes through `x_s < (k+1)/Λ` and climbs back to at least `n`. Bounds on climbs from small values would close the problem, but they are as hard as strong forms of Collatz (Phase 2 §6, R–T §6).
3. **Computation only.**
   - A compiled scanner could extend the classification beyond 7 runs; `K = 8` needs about 6.9·10^9 steps.
   - A verified irrationality measure for `log2 3` (primary source required) would shrink `J(k)`.
   - These extend finite results only.
4. **Extend the R–T verified range** with the extended Roosendaal delay records, after independent confirmation (unchanged from Phase 2).

Recommendation: unless a genuinely new arithmetic invariant of run realizations is found, stop the parity-word line and reassess other routes.

## Track B — Terras's coefficient stopping time (related, not equivalent)

Define

    tau(n) = min { k >= 1 : 3^d_k(n) < 2^k }
    chi(n) = min { k >= 1 : T^k(n) < n }.

Terras conjectured tau(n)=chi(n) for every n>=2. Rozier and Terracol explain that this is equivalent to other formulations about the length and first term of paradoxical prefixes, but it is not the same as proving that the entire set of paradoxical prefixes is finite.

Elias De Jesús's November 2026 preprint reports that any counterexample to Terras's coefficient stopping time conjecture would need at least 82 maximal odd runs in its first-crossing word, at least 10,439,860,591 steps, and at least 6,586,818,670 odd inputs. The work is a preprint, not a peer-reviewed journal article or a formal Lean verification. It reports independent review of parts of the argument. It does not settle Collatz.

Our million-start scan found no failure of Terras's equality in that finite range. It is a baseline only.

## Track C — exact arithmetic and reproducibility

1. Use integer comparisons such as `3**q < 2**j`; never floating-point thresholds.
2. Store the exact parity word and exact remainder numerator/denominator for every record.
3. Make long scans resumable and checkpointed.
4. Compare independent implementations and published tables.
5. Add property-based tests for the affine identity:
   
       2^j * T^j(n) = 3^q * n + R
   
   with the integer remainder R determined by the parity word.
6. Record software version, range, run command, hashes, and machine/runtime details for every large computation.

## Stop conditions and honesty rules

- A finite scan, however large, cannot prove that no larger paradoxical prefix exists.
- A negative mean drift in a 2-adic model is not a deterministic proof for every positive integer.
- A proof of Terras's coefficient stopping time conjecture is not automatically a proof that all paradoxical prefixes are finite.
- A proof that paradoxical prefixes are finite would, by Rozier–Terracol, prove Collatz.
- Any purported Collatz proof must be a complete argument for all positive integers, with every lemma and dependency stated. If a counterexample is found, verify it by exact arithmetic and provide the full trajectory or cycle certificate.
