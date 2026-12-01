# Literature and novelty audit: Phase 3

**Audit date:** 1 December 2026. Revised after independent novelty review
(reviewer C) and proof review (reviewer A); see the review log in
`docs/phase3-report.md`.

Access levels:
- **read**: full text read, statements quoted;
- **partial**: part of the full text read;
- **secondary**: known only through another source;
- **not accessed**: with the reason.

No result is called new merely because its wording was not found.

## 0. Bottom line

The Phase 3 theorems are a **transfer of the Simons–de Weger / Brox cycle
theory to non-periodic paradoxical windows**. Rozier and Terracol propose
exactly this programme in their Remark 5.5, and their Appendix A does the
one-maximum case.

The one mathematical step not found in those papers is the **two-sided split
at an interior small time `s` together with `z_0 ≤ z_j`**. It replaces the
cyclic closure used by Simons–de Weger (cyclic chaining and the choice
`x_0 = x_min`) and by Brox (periodic sequences, all-or-none divisibility).

The following are **not** claimed as new:
- explicit constants via Rhin;
- the constant `G_k = (θ^k−1)/(θ−1)`;
- the leading coefficient `1/ln θ` of the logarithmic run bound.

The main new contribution is computational: a record-free classification of
all paradoxical sequences with at most `K_final` runs, and an exhaustive scan
of the cell (92,58) (report §3).

## 1. Sources

| Source | Access | Relevant content |
|---|---|---|
| J. Simons, B. de Weger, *Theoretical and computational bounds for m-cycles of the 3n+1 problem*, Acta Arith. 117 (2005) 51–70 | **read**: v1.44 (31 Aug 2010) from deweger.net. Journal version v1.3 **not accessed**; lemma numbers refer to v1.44 | Lemma 4: `0 < Λ < Σ 1/x_i` over local minima. Cor. 5: `Λ < m/x_min`. Lemma 6: `x_{i+1} < b^δ x_i^δ`. Lemma 7: `0 < Λ < m c_m 2^{−(δ−1)K/(δ^m−1)}`. Lemma 12: Rhin gives `Λ > e^{−13.3(0.46057 + log K)}`. Lemma 14: `K < K_1(m)` with `K_1(m)/(mδ^m) → 15.107`. Thm 3(a), credited to Brox: finitely many m-cycles. Thm 3(b): none for `m ≤ 75` |
| T. Brox, *Collatz cycles with few descents*, Acta Arith. 92 (2000) 181–188 | **read**: CC-BY copy from bibliotekanauki.pl (article 1207183). The IMPAN mirror `matwbn.icm.edu.pl/ksiazki/aa/aa92/aa9229.pdf` returned HTTP 403 to this environment, and a direct download was blocked by the session's permission rules | Thm 1.1: finitely many Collatz cycles with `δ(Γ) < 2 log|Γ|`, natural log (`γ = 1 − 2 log θ = 0.0788`). Cor. 1.2: for each `ν`, finitely many with `δ(Γ) ≤ ν`. Lemma 2.2: `k ≤ 2n`. Lemma 5.1: `A_ν = (θ−1)/(θ^ν − 1)`. Baker–Feldman constant `C_0` effective but not explicit. Lagarias's bibliography II lists **no erratum** for Brox; the erratum often confused with it belongs to Bruckman 2008 (entry 19) |
| O. Rozier, C. Terracol, *Paradoxical behavior in Collatz sequences*, Discrete Math. 349 (2026) 115167 | Journal version **not accessed**: publisher returned HTTP 403, HAL is behind a bot challenge. **arXiv:2502.00948v5 (17 May 2026) read** | All citations use **arXiv v5 numbering; journal numbering unverified**. Def. 1.1; Thm 2.4; Cor. 3.3; Thm 4.2; Cor. 4.3/4.4; Thm 5.3; **Remark 5.5** (proposes fixing the number of local maxima, "already applied in [Simons–de Weger]", suggested by Simons); Prop. 6.3 (Rhin); **Appendix A** (unique local maximum); Appendix C (the census, including (92,58): 3567, 4491, 4513, 4521, 4551) |
| C. Hercher, *There are no Collatz-m-cycles with m ≤ 91*, J. Integer Seq. 26 (2023) 23.3.5, with corrigendum | **read** | Lemma 8 (`n ≡ −1 (mod 2^k)` across `k` odd steps). Lemma 20 (`n_{i+1} < n_i^δ`). Corrigendum (`x_i = log2(n_i+1)`, `1 ≤ k_i ≤ x_i`, `x_{i+1} < δx_i`). Thm 16, Remark 7 |
| E. De Jesús, hexagonmath 2611.00459v4 (Nov 2026; preprint, not refereed) | **partial** (LaTeX source through §3 and Status/Remarks) | Lemma 5 (run growth from the seed). Lemma 6 (seed bound, first crossings). First-crossing words with ≤ 81 odd runs descend. Proves nothing for general paradoxical `j` |
| O. Rozier, *Majorations élémentaires des cycles* (1991) | **secondary** (Lagarias bibliography I, entry 152, via reviewer C) | For every `k`, finitely many cycles with ≤ `k` parity blocks |
| O. Rozier (1990) | **secondary** (Lagarias I, entry 151) | No circuits |
| F. Luca, SUT J. Math. 41 (2005) | **secondary** (Lagarias II, entry 68) | At least `C_1 log n` ascents per cycle |
| Mimuro (2001) | **secondary** (Lagarias II, entry 74) | Cycles of shape `1^i(10^j)^k` |
| K. Knight, *Collatz high cycles do not exist*, Discrete Math. 349 (2026) 114812 | **secondary** | Cited by R–T under "local minima" |
| Niu, arXiv:2605.13886 v1 (v2 withdrawn) | **read** (by reviewer C) | Density of paradoxical sequences; no run counts |
| L. Garner, Proc. AMS 82 (1981) | **secondary** (Lagarias I, entry 71; De Jesús) | Coefficient stopping-time results, including validity of the CST conjecture for `κ(n) < 105 000` (Lagarias I). This corrects revision 1 of this audit, which summarized it as a bound on odd terms |
| G. Rhin (1987) | **secondary** (R–T Prop. 6.3; Simons–de Weger Lemma 12 cite "Proposition on p. 160") | `\|u_0 + u_1 ln 2 + u_2 ln 3\| ≥ H^{−13.3}`, `H = max(\|u_1\|,\|u_2\|) ≥ 2` |
| Lagarias, annotated bibliographies I and II | **read** (relevant entries) | — |
| Hikawa 2026 survey | **not found** | — |

## 2. Quantitative comparison with Brox and Simons–de Weger

Full derivation: `docs/run-growth-bounds.md` §11. Summary:

- **Translation.** For a cycle `Γ` with minimum `n` and period `L`, the
  window `(n, L)` is paradoxical, starts with 1, ends with 0, and has
  `k = δ(Γ)` runs. `|Γ| = q` and `θq < L ≤ 2q`.
- **Brox's own proof.** Using his (4.3) before specializing `ν`, and (4.4),
  every cycle satisfies
  `θ^ν > 1 + (θ−1) n / (log2(2ν) + C_0 log2(θn+1))`, i.e.
  `ν > log_θ n − log_θ log n − O_{C_0}(1)`. The leading coefficient is
  `1/ln θ = 2.171266…`. The stated "2" is a convenient value with
  `1 − 2 ln θ > 0`.
- **Simons–de Weger.**
  - Lemma 7 is `K < G_m log2(m c_m/Λ)`. This is our Theorem 5.2 for cycles,
    with the same `G_m` and slightly better constants inside the logarithm.
  - Lemma 14 gives `m > log_δ K − log_δ m − O(1)` explicitly.
- **Conclusion.** Corollary 7.1 (P3.4) applied to cycles gives nothing that
  is not implicit in Brox's proof or explicit in Simons–de Weger.
  **No improvement of the coefficient is claimed.**
- **Blind review R4 agrees.** The coefficient `1/ln θ` is the limit of
  Brox's Lemma 5.1. For cycles, P3.4 is weaker than Simons–de Weger Lemma 14
  by about 1.66 in the constant. The only new idea is the wrap-around step
  (`z_0 ≤ z_j` in place of cyclicity). See the Phase 3 report, §9.

**Direct transfer of Brox's proof** (CONJECTURED for one word class). By
Corollary 10.3 (`T^i(n) ≤ ξ_i` for paradoxical windows), Brox's needed
inequality holds for every word that does not both start and end with 1.
Correction to revision 1: the inequality is
`x_{τ(j)} + 1 ≥ 2^{n_{j+1}}` at the **first element of a run**, not "at each
descending position". For words `1…1`, the merged cyclic run needs
`ξ_{σ_k} + 1 ≥ 2^{β_k+β_1}`. This fails on data, e.g.
`(n, j) = (2415, 46)`: `392.79 < 512`; 4 of 247 such words with
`n < 10^5` fail. Revision 1's suggested fix via `z_j ≥ z_0 ≥ 2^{β_1}` is
insufficient.

## 3. Classification of every Phase 3 result

| Result | Closest known | Classification | Difference |
|---|---|---|---|
| P3.0 (`2^β \| z_t`, `z_{t+β} ≤ z_t^θ`) | Hercher Lemma 8 and corrigendum; Simons–de Weger Lemma 6; De Jesús Lemma 5 | **known** | none |
| P3.1 (gain identity; per-zero-run bound `< 1/x_ε`; `Λ < Σ 1/x_{ε_r}`) | Simons–de Weger Lemma 4 (local minima are exactly zero-run ends); R–T Thm 4.2; Hercher Thm 16 / Remark 7 | **transfer to windows / reformulation** | non-periodic window: zero-runs at the boundary end at a run start or at `j` |
| PO-2(a) `Λ < k+1` | Brox Lemma 2.2 (`k ≤ 2n`) | **elementary analogue** | runs instead of odd terms |
| PO-2(b,c) `x_s < (k+1)/Λ`, integer `X(j,q,k)` | Simons–de Weger Cor. 5; R–T Cor. 4.3/4.4; Phase 2 Lemma 6.1; De Jesús Lemma 6 (first crossings) | **transfer to windows** | the small value sits at an interior zero-run end, not at a global minimum |
| P3.2 `q ≤ G_k log2(1+(k+1)/Λ)` | Simons–de Weger Lemma 7 (cycles, same `G_m`); Brox (4.2)–(4.4) (cycles); De Jesús Lemma 5 (one-sided, first crossings) | **transfer; one new step** | the two-sided split at `s` with `z_0 ≤ z_j` and the identity `θ^{k_2}G_{k_1} + G_{k_2} = G_k` replace cyclic closure |
| P3.2 integer form (`φ`-chain, `Q`) and relaxed DP | none found | **implementation device** | exact, floor-based; proved to dominate every configuration |
| P3.3 finiteness for ≤ `k` runs, certified `J(k)` | Simons–de Weger Thm 3(a) / Lemma 14; Brox Cor. 1.2; Rozier 1991; De Jesús (first crossings) | **transfer** | non-periodic windows; certified rational thresholds (a computational detail) |
| P3.4 `k > log_θ j − log_θ log2 j − C` | Brox's proof (§2); Simons–de Weger Lemma 14; Luca 2005 | **transfer; same leading coefficient** | object only (paradoxical windows) |
| P3.5 classification for ≤ `K_final` runs | R–T census and Thm 5.3 (uses external record tables) | **COMPUTATIONALLY VERIFIED, record-free; new as a computation** | uses only Rhin and exact integer computation, under a hard budget with per-cell completion flags |
| (92,58) exhaustive scan | R–T Appendix C | **independent confirmation** | elementary bound `n ≤ N`; no census and no R–T Thm 2.4 |
| One-run impossibility | R–T Remark 5.5 / App. A; Steiner (cycles); Phase 2 Prop. 4.1 | **known** | P3.2 alone does not re-prove it (`(8,5,1)`: `Z* = 40`, `Q = 5`). The `K = 1` classification is an independent computer-assisted confirmation, conditional on Rhin |
| Rotation covariance; defect decomposition; `T^i(n) ≤ ξ_i` | Böhm–Sontacchi; Lagarias 1990; Brox §2 | **reformulation** | stated for the residue `d(v)` and paradoxical windows |

## 4. What remains unaccessed

- The R–T journal version. Citations use arXiv v5 numbering, marked
  unverified for the journal.
- The Simons–de Weger journal version (v1.3), Rozier 1990 and 1991, Luca,
  Mimuro, Knight and Garner (secondary only).
- No source found treats paradoxical sequences, or non-periodic windows with
  `T^j(n) ≥ n`, by run counts beyond R–T Remark 5.5 and Appendix A. This
  absence is a search result, not proof of novelty.
