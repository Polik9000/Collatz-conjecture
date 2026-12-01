# Phase 3 research report: runs of ones and near-cycle arithmetic

**Date:** 1 December 2026.
**Branch:** `ccr-3d425a7c-rbxbto`, based on `main` at `0a8069c` (PR #2 merged).
**Proofs:** `docs/run-growth-bounds.md`.
**Literature:** `docs/literature-audit-phase3.md`.
**Results:** `results/phase3/`.

## 0. Answer in one paragraph

**This phase contains no proof or disproof of the Collatz conjecture, and it
does not establish finiteness of paradoxical sequences.** It proves, given
Rhin's published bound, that paradoxical sequences with few runs of ones are
rare and can be listed.

- For each `k`, only finitely many paradoxical sequences have at most `k`
  runs, with certified length thresholds `J(k)`.
- Every paradoxical sequence of length `j ≥ 32` has more than
  `log_θ j − log_θ log2 j − 9.4454` runs (`θ = log2 3`).
- Exactly **38** paradoxical sequences have at most 7 runs. This is proved
  by exact computation under a hard budget, using no record tables.

These theorems are a **transfer of the Simons–de Weger / Brox cycle theory to
non-periodic paradoxical windows**, as Rozier and Terracol propose in their
Remark 5.5. The one new step replaces cyclic closure by a two-sided split at
an interior small time.

The route cannot reach finiteness. Every known paradoxical word has many runs
(at least 22 at `j = 92`), the run count appears to grow linearly in `j`, and
the method proves only a logarithmic lower bound. That is the precise point
of failure (§6).

## 1. Research question

Can the arithmetic of near-cycle residues, or the structure of runs of ones,
give a rigorous restriction that excludes an infinite family of paradoxical
parity words (R–T Def. 1.1: `n ≥ 3`, `3^q < 2^j`, `T^j(n) ≥ n`)?

Three directions were examined:
- **A:** modular structure of `d(v) = R(v)·3^{−q} mod (2^j − 3^q)`;
- **B:** runs of ones;
- **C:** near-cycle exclusion.

## 2. Results table

Notation:
- `Λ = j ln2 − q ln3`, `θ = log2 3`, `G_k = (θ^k − 1)/(θ − 1)`.
- `k` = number of maximal runs of ones, `x_t = T^t(n)`, `z_t = x_t + 1`.
- "Rhin" = `|u_0 + u_1 ln2 + u_2 ln3| ≥ H^{−13.3}`, as stated in R–T
  Prop. 6.3 (arXiv v5).

| # | Result | Label (dependencies) | Classification | Where |
|---|---|---|---|---|
| 1 | P3.0: a run of `β` ones starting at `t` forces `2^β \| z_t`; `z_{t+β} ≤ z_t^θ` | PROVEN, elementary | known (Hercher Lemma 8; Simons–de Weger Lemma 6) | proofs §1 |
| 2 | P3.1: paradox ⟺ `Σ_{e_t=0} ln(1+1/z_t) ≥ Λ`; each zero-run contributes `< 1/x_ε`; `Λ < Σ_r 1/x_{ε_r}` | PROVEN, elementary | transfer of Simons–de Weger Lemma 4 to windows | §2 |
| 3 | `Λ < k+1`; some zero-run end `s` has `x_s ≤ X(j,q,k) = ⌈(k+1)2^j/D⌉ − 1` | PROVEN, elementary | transfer (Simons–de Weger Cor. 5) | §3 |
| 4 | Forward chain: real form, integer `φ`-chain, relaxed DP with coverage proof; `chain ≥ relaxed ≥ exact` | PROVEN, elementary; hierarchy also tested (`Z < 2^14`, `r ≤ 5`) | implementation device | §4 |
| 5 | **P3.2:** `q ≤ G_k·log2 z_s < G_k·log2(1 + (k+1)/Λ)`; integer form `q ≤ Q(j,q,k)`; start bound `n + 1 ≤ Reach(Z*, k)` | PROVEN, elementary | transfer of Simons–de Weger Lemma 7; new step: two-sided split with `z_0 ≤ z_j` | §5 |
| 6 | **P3.3:** for each `k`, finitely many paradoxical sequences with ≤ `k` runs; `j < J(k)` with certified `J(1..7) = 160, 502, 1112, 2165, 3954, 6964, 12001` | PROVEN given Rhin | transfer (Simons–de Weger Thm 3(a) / Lemma 14; Brox Cor. 1.2) | §6 |
| 7 | **P3.4:** `k > log_θ j − log_θ log2 j − C`, `C < 9.4454`, for `j ≥ 32` (vacuous below `j = 739`; `C ≈ 7.78` is achievable); per-`j` certified minima (≥ 16 runs at `j = 10^6`, ≥ 45 at `j = 10^{12}`) | PROVEN given Rhin | transfer; **same leading coefficient `1/ln θ = 2.171266…` as Brox's method and Simons–de Weger Lemma 14; for cycles weaker than Simons–de Weger by about 1.66 in the constant; no improvement claimed** | §7, §11 |
| 8 | **P3.5:** the paradoxical sequences with ≤ 7 runs are exactly 38: five at (8,5) with 3 runs, 33 at (27,17) with 6 or 7 runs | PROVEN given Rhin + COMPUTATIONALLY VERIFIED (exact; all 1539 surviving cells scanned; status COMPLETE) | new as a computation; record-free | §8, `results/phase3/` |
| 9 | The cell (92,58), all words: exactly 3567, 4491, 4513, 4521, 4551 (≥ 22 runs each) | COMPUTATIONALLY VERIFIED (exhaustive, `n ≤ N = 125252`) | independent confirmation of R–T App. C | §8 |
| 10 | No nontrivial cycle has ≤ 7 runs | PROVEN given Rhin (corollary of 8) | far weaker than Hercher (`m ≤ 91`) | §8 |
| 11 | No paradoxical sequence has exactly one run | known (R–T Remark 5.5 / App. A; Steiner) | P3.2 alone does **not** re-prove it; item 8 with `K = 1` is an independent computer-assisted confirmation | §5 |
| 12 | Rotation covariance `d(σv) ≡ 3^{e_0} 2^{−1} d(v) (mod D)`; defect decomposition `T^i(n) = ξ_i − (Δ_n/D)3^{q_i}2^{j−i}`; `T^i(n) ≤ ξ_i` on paradoxical windows | PROVEN, elementary | reformulation (Böhm–Sontacchi; Lagarias 1990) | §10 |
| 13 | Direction A as a restriction | FAILED (§5) | — | — |
| 14 | Direct transfer of Brox's proof through item 12 | works for words not of the form `1…1`; for `1…1`, CONJECTURED (the needed inequality fails on data, e.g. `(2415, 46)`) | — | §11 |
| 15 | Run count grows linearly in `j` (Phase 2 Conj. 16) | CONJECTURED (data only); the method gives only `log` | — | §7 |

## 3. The new step, stated precisely

Simons–de Weger prove, for an `m`-cycle with `K` odd terms,
`K < G_m·log2(m·c_m/Λ)` (Lemma 7). Their proof uses cyclicity twice:
chaining around the cycle, and choosing `x_0 = x_min`.

A paradoxical window is not periodic. Its smallest value need not lie at a
place from which every run can be reached going forward. Theorem 5.2 replaces
both uses of cyclicity:
1. The gain inequality locates a small value `x_s < (k+1)/Λ` at the end of a
   zero-run, so no run crosses `s`.
2. Going **forward** from `s`, the run-growth chain bounds the ones after `s`
   and the endpoint `z_j`.
3. **Paradox** gives `z_0 ≤ z_j`, so the start is also bounded. Going
   forward from `0` bounds the ones before `s`.
4. The identity `θ^{k_2}G_{k_1} + G_{k_2} = G_k` shows the two halves combine
   into exactly the cyclic constant `G_k`.

The cost relative to the cycle case is `k+1` instead of `m·c_m` inside the
logarithm.

## 4. The classification (P3.5) and its budget

1. **Large `j`.** Rhin with certified enclosures excludes `j ≥ J(K)`.
2. **Cell exclusion.** For `j < J(K)`, only `q` with `3^q < 2^j < 3^{q+K+1}`
   can occur. A cell is excluded when `q > Q(j,q,K)`; this is pure integer
   arithmetic.
3. **Exhaustive scan.** Every surviving cell is scanned exhaustively. A start
   satisfies `n ≤ T^{j−s}(x_s) ≤ N(j,q,K)`, the largest of `T^ℓ(m)` over
   `m ≤ X` and `ℓ ≤ j`, so all `3 ≤ n ≤ N` are examined. This needs no census
   and no record tables.
4. **Budget.**
   - Hard limits: `W ≤ 5·10^9` predicted steps and 90 minutes of scan time.
   - Predictions: `K = 6`: 3.77·10^8; `K = 7`: 2.44·10^9; `K = 8`: 6.87·10^9
     (over budget, **not scanned, no claim**).
   - The `K = 7` scan ran exactly 2,442,294,660 steps in 157 s.
   - All 1539 surviving cells have `completed = True`. The status is
     COMPLETE.
5. **Cross-checks.**
   - The scan's internal consistency assertion never fired.
   - The list agrees with the Phase 2 census for `j ≤ 80`.
   - Reviewer A's independent run found the same 38 sequences at `K = 7`
     (and 50 at `K = 8`, unbudgeted and not claimed here).
   - All 593 known sequences satisfy every inequality of §§2–5.

**Summary by `K`:**

| K | J(K) | cells checked | surviving | sequences with ≤ K runs |
|---|---|---|---|---|
| 1 | 160 | 314 | 6 | 0 |
| 2 | 502 | 1495 | 27 | 0 |
| 3 | 1112 | 4430 | 75 | 5 |
| 4 | 2165 | 10799 | 165 | 5 |
| 5 | 3954 | 23688 | 353 | 5 |
| 6 | 6964 | 48700 | 823 | 9 |
| 7 | 12001 | 95947 | 1539 | 38 |

## 5. Direction A: residue arithmetic (FAILED as a restriction)

**What was proved.**
- **Rotation covariance:** `d(σv) ≡ 3^{e_0}·2^{−1}·d(v) (mod D)`.
- **Defect decomposition:** the integer orbit equals the rational cycle
  `ξ_i = R(σ^i v)/D` minus a geometric defect `(Δ_n/D)·3^{q_i}2^{j−i}`.
  Hence on paradoxical windows the orbit lies below the rational cycle.

**Why it fails as a restriction.**
- The Phase 2 criterion `2^j d ≤ R − 3D` is already **exact**. Any further
  necessary condition derived from `d(v)` alone is implied by it, so it
  cannot exclude more words.
- Excluding an infinite family needs size information, which in practice
  comes from the run structure (Direction B), not from residues.
- The heuristic margin is tiny: about `2^{(H(log_3 2) − 1) j} = 2^{−0.05 j}`
  expected paradoxical words per length. A residue-based proof would need
  equidistribution of the 2-adic residues of the rationals `R(v)/D` at a
  precision beyond any known tool. This includes the cycle problem (`d = 0`).

**Positive by-product.** `T^i(n) ≤ ξ_i` is the bridge for transferring cycle
arguments that use only lower bounds on cycle points, not integrality. It
gives a direct transfer of Brox's proof for words not of the form `1…1`
(§11 of the proofs).

## 6. Direction C: what was and was not achieved

| Achievement | Status |
|---|---|
| Exclusion of actual nontrivial cycles | Not advanced. Our corollary (no cycle with ≤ 7 runs) is far weaker than Hercher's `m ≤ 91` |
| Exclusion of a subset of near-cycle words | Yes: all paradoxical words with ≤ `k` runs for `j ≥ J(k)` (P3.3), and with fewer than about `log_θ j` runs (P3.4) |
| Exclusion of all paradoxical words in a family | Yes, for the family "at most 7 runs": exactly 38 exist (P3.5) |
| Finiteness of all paradoxical words | **No** |

**Why the run route stops.**
1. **Data.** The observed minimum run counts are 3, 6, 9, 12, 13, 17 and 22
   at `j = 8, 27, 46, 54, 65, 73, 92`, roughly `0.2–0.4·j`. All 593 known
   sequences have far more runs than any `log_θ j` bound requires.
2. **The size-only method is capped at `log`.** Geometric run growth
   `β_{i+1} ≈ θ β_i` satisfies every size constraint used. So no argument
   from sizes alone can force more than about `log_θ j` runs. A linear lower
   bound would need the arithmetic of the run realizations (the odd parts
   `y` in `z = 2^β y`), as in Phase 2's two-run equations.
3. **Even a linear lower bound would not give finiteness** without a further
   idea. The number of runs is at most `min(q, j − q + 1)`, so a linear
   lower bound contradicts nothing by itself.
4. **The cycle problem sits inside.** Every nontrivial cycle yields
   paradoxical words for all multiples of its period. A finiteness proof must
   exclude all cycles, which the best current methods do only for bounded
   run counts (Hercher, `m ≤ 91`), and only using computational lower bounds
   on `x_min`. Paradoxical windows have **no** such lower bound: all known
   ones start below 4615.

## 7. Failed or abandoned attempts

- **Proving the one-run case from P3.2:** FAILED. `(8,5,1)` gives `Z* = 40`,
  `Q = 5 = q`.
- **The revision-2 `J(k)` list (158, 499, …):** WITHDRAWN. It came from a
  float scan and lay below the roots. It was never used as a certificate.
- **Claim of a coefficient improvement over Brox:** WITHDRAWN. Brox's method
  gives `1/ln θ` too, and Simons–de Weger state the `log_δ` form explicitly.
- **Direct Brox transfer with the boundary fix `z_j ≥ z_0 ≥ 2^{β_1}`:**
  FAILED. It is insufficient for words `1…1`.
- **Classification at `K = 8`:** NOT CLAIMED (over budget).

## 8. Limitations and dependencies

- **Rhin (1987)** is computer-aided and used as quoted in R–T Prop. 6.3 and
  Simons–de Weger Lemma 12. It is not read in the original. Every result
  labelled "given Rhin" depends on it.
- **R–T journal version** (Discrete Math. 349 (2026) 115167) was not
  accessible from this environment (HTTP 403). Citations use arXiv v5
  numbering, unverified against the journal.
- **Brox** was read from the CC-BY copy at bibliotekanauki.pl. The IMPAN
  mirror returned HTTP 403 here.
- The Simons–de Weger journal version (v1.3) was not accessed. v1.44 was
  read.
- **Floating point.** Floats appear only in descriptive columns. All
  decisions use exact integers or certified rational enclosures.
- **Scope.** The classification covers at most 7 runs. Higher `K` needs a
  larger budget or a compiled scanner.

## 9. Review log

| Reviewer | Scope | Outcome |
|---|---|---|
| User review of plan revisions 1–3 | proofs, J(k), DP, one-run claim, Brox, budget | All corrections adopted: certified J(k); relaxed DP plus exact DP; one-run claim removed; Brox read and compared; hard budget; Lemma 5.4 with `Z*` monotone |
| A: blind derivation and adversarial proof/code review | P3.0–P3.4, chain, exclusion, scan, certified arithmetic | No critical error. Blind derivation found no gap. About 25M domination checks; exclusion reimplemented (identical); `J(k)` reproduced to 80 digits; K = 6/7/8 lists equal brute force. Major: results not committed at the time (fixed). Minor: Brox-transfer obstruction misdiagnosed (fixed); constant `1/ln θ` (fixed, 2.171266…); test gaps (fixed); `F_lower` sentinel (fixed); assertion scope (fixed); `d` overloaded (renamed `Δ_n`). Suggestion to use a sharper irrationality measure of `log2 3`: not adopted (values unverified); noted in the roadmap |
| B: independent oracle | — | Stopped before completion when the user paused implementation. Replaced by reviewer A's independent reimplementation and brute-force comparisons |
| C: novelty audit | literature | Found the closest prior work: Simons–de Weger Lemmas 4, 7, 14 (cycle versions of P3.1, P3.2, P3.4); Rozier 1991; R–T Remark 5.5. All classifications lowered to "transfer". Brox erratum confusion corrected (it is Bruckman 2008); Garner summary corrected |
| R4: dedicated blind review of P3.4 vs Brox / Simons–de Weger | given only the two papers and §§0–7 of the proofs; not shown our verdict | P3.4's proof is correct given Rhin (all steps, constants and side conditions recomputed; Theorem 5.2 brute-forced on 593 pairs). Brox's method gives `ν > log_θ n − log_θ log2 n − log_θ(C_0/(θ−1)) − o(1)`: the coefficient `1/ln θ` is the limit of his Lemma 5.1, and "2" is a rounded-down choice. For cycles P3.4 is **weaker** than Simons–de Weger Lemma 14 by about 1.66 in the constant. The only new idea is the wrap-around step (`z_0 ≤ z_j` in place of cyclicity). Issues: missing attribution to Simons–de Weger Lemmas 4, 6, 7 and Cor. 5 in proofs §§2–5 (fixed); constant not optimal (`≈ 7.78` achievable; noted); bound vacuous for `j < 739` (noted). **Agrees with our verdict** |

## 10. Reproduction

    python -m pip install -e .
    python -m unittest discover -s tests -v
    python -m collatz_research.run_bounds --max-runs 7 --out-dir results/phase3

The run takes about 3 minutes on the session container. `manifest.json`
records the commit (`3313848`), parameters, budget, predicted and actual
steps, and file hashes.

## 11. Recommendation

The run-count route is now worked out to the level of the cycle literature.
Further effort along it (higher `K` with a compiled scanner, sharper
irrationality measures) would only extend finite classifications, not
approach finiteness.

Two directions could still matter:
- **Linear run lower bound** (Phase 2 Conj. 16). This needs arithmetic of
  run realizations that is absent from all cycle results. A proof would be
  new even for cycles, which makes it hard. It should be attempted only with
  a concrete arithmetic idea, not by extending the size method.
- **Small-value excursion.** Every paradoxical window passes through
  `x_s < (k+1)/Λ` and must climb back to at least `n`. Phase 2 §6 and R–T §6
  show that bounds on how far orbits climb from small values would close the
  problem. That is equivalent in difficulty to strong forms of Collatz.

I do not see a direction that plausibly proves finiteness with current
tools. Phase 4 should either seek a genuinely new arithmetic invariant of run
realizations or stop this line.
