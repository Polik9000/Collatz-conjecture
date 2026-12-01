# Literature and novelty audit: Phase 3

**Audit date:** 1 December 2026.

Each source is marked by how it was accessed:
- **read**: the full text was read; statements are quoted from it;
- **partial**: part of the full text was read;
- **secondary**: known only through another source;
- **not accessed**: the reason is given.

No result is called new merely because its wording was not found.

## 1. Sources

| Source | Access | Relevant content |
|---|---|---|
| T. Brox, *Collatz cycles with few descents*, Acta Arith. 92 (2000) 181–188 | **read** (CC-BY copy from bibliotekanauki.pl, article 1207183; IMPAN's own mirror `matwbn.icm.edu.pl` returned HTTP 403) | Thm 1.1: finitely many Collatz cycles with `δ(Γ) < 2 log|Γ|`. See §2 |
| O. Rozier, C. Terracol, *Paradoxical behavior in Collatz sequences*, Discrete Math. 349 (2026) 115167 | **not accessed**: publisher (`linkinghub.elsevier.com`, ScienceDirect) returned HTTP 403, HAL is behind a bot challenge. **arXiv:2502.00948v5 (17 May 2026) read** | All R–T citations use **arXiv v5 numbering; journal numbering unverified**. Used: Def. 1.1, Thm 2.4, Cor. 3.3, Thm 4.2, Thm 5.3, Remark 5.5, Prop. 6.3 (Rhin), Appendix A (Lemma A.1), Appendix C |
| C. Hercher, *There are no Collatz-m-cycles with m ≤ 91*, J. Integer Seq. 26 (2023) 23.3.5, and its corrigendum | **read** (JIS PDFs) | Lemma 8: if `n, C(n), …, C^{k−1}(n)` are odd then `n ≡ −1 (mod 2^k)`. Lemma 20: successive local minima of an m-cycle satisfy `n_{i+1} < n_i^δ`, `δ = log2 3`. Corrigendum: `x_i = log2(n_i+1)`, `1 ≤ k_i ≤ x_i`, `x_{i+1} < δ x_i`, and the geometric sum `(δ^{m_2}−1)/(δ−1)` |
| E. De Jesús, *Realizer bounds and repetition constraints at the first coefficient crossing*, hexagonmath 2611.00459v4 (Nov 2026; preprint, not refereed) | **partial** (LaTeX source read through §3 and the Status/Remarks sections) | Lemma 5: `2^ℓ \| x+1` across a run; run growth `D_{i+1} ≤ L + αD_i`, `α = log2 3`. Lemma 6: a seed bound for first-crossing words. Thm: first-crossing words with ≤ 81 odd runs descend. Explicitly proves nothing for general paradoxical `j` |
| J. Simons, B. de Weger, Acta Arith. 117 (2005) 51–70 | **secondary** (Hercher; De Jesús; Simons arXiv:2205.10582) | Run-growth / local-minima method for m-cycles (`m ≤ 68`, later 75) |
| F. Luca, SUT J. Math. 41 (2005) 31–41 | **secondary** (Lagarias bibliography II, entry 68) | Every nontrivial cycle has at least `C_1 log n` ascents |
| L. Garner, Proc. AMS 82 (1981) 19–22 | **secondary** (De Jesús, Remark 11) | Descent under a bound on the number of odd terms, plus a verified range |
| R. Steiner (1977/78) | **secondary** | No 1-cycles (circuits) apart from the trivial cycle |
| Halbeisen–Hungerbühler 1997; Lagarias 1985, 1990 | read in Phase 2 (partial) | Rational cycles, cycle equation (used by Brox §2) |
| G. Rhin 1987 | **secondary** (R–T Prop. 6.3; Simons arXiv:2205.10582) | `\|u_0 + u_1 ln 2 + u_2 ln 3\| ≥ H^{−13.3}` for `H ≥ 2` |
| J. Alick, Lean formalisation (2026) | **secondary** (De Jesús, Remark 11) | `ℓ_1 + ℓ_2 ≤ 76` for the first two runs of odd `n < 2^70` |
| Lagarias, annotated bibliography II (arXiv math/0608208) | **read** (entries 18, 68) | Brox and Luca summaries |

**Correction to the plan.** A web-search summary attributed an erratum and a
withdrawn Collatz proof to Brox. That erratum belongs to **Bruckman 2008**,
entry 19 of Lagarias's bibliography II. Entry 18 (Brox) lists no erratum.

## 2. Brox 2000 compared with the run-count theorem

**Brox's objects.**
- `T_1(x) = (3x+1)/2^{k(x)}` on odd `x`.
- `x` is *descending* if `k(x) ≥ 2`.
- `|Γ|` is the number of (odd) elements of the cycle, and `δ(Γ)` its number
  of descending elements.
- In the shortcut map `T`, an odd `x` has `k(x) ≥ 2` exactly when
  `T(x) = (3x+1)/2` is even, i.e. when `x` is the **last element of a run of
  ones** of the `T`-parity word.
- So for a cycle, `δ(Γ)` equals the number of runs of ones of its periodic
  word, and `|Γ| = q`.
- The logarithm in "2 log" is **natural**: Brox sets
  `γ = 1 − 2 log θ = 0.0788…`, which requires `log = ln`.

**Brox's proof** (read):
1. **§2, cycle equation.** `M x_i = F_i` with `M = 2^k − 3^n`, the
   Böhm–Sontacchi / Halbeisen–Hungerbühler form.
2. **§3, reformulation at descending positions.** `F̃_{τ(j)} = 2^{n_{j+1}} H_{j+1}`.
   Lemma 3.1 says that either `M | H_j` for all `j`, or for none; the
   former corresponds to a cycle.
3. **§4, the key inequality.** A cycle needs `H_j ≥ |M|` (since `H_j > 0` and
   `M | H_j`). The paper shows `min_j H_j < |M|` when `n` is large and
   `ν < 2 log n`, as follows:
   - `3^{−n} min_j H_j < ν 2^E`.
   - Lemma 5.1, a linear optimization over periodic sequences, gives
     `E ≤ max(0, Δ) − A_ν n` with `A_ν = (θ−1)/(θ^ν − 1)`.
   - Baker–Feldman gives `|Δ| > (θn+1)^{−C_0}` with `C_0` effective but not
     explicit.
   - `ν < 2 ln n` makes `θ^ν < n^{2 ln θ} = n^{0.921…}`, so `A_ν n > n^{γ}`.
4. **Cyclicity is essential**:
   - periodic sequences `{h_j}`, `{n_j}`;
   - the all-or-none divisibility of Lemma 3.1;
   - the minimum over cyclic shifts;
   - the reduction to `r = s` in Lemma 5.1 uses closed periodic partial sums.

**Comparison with Phase 3.**
- **Same constant.** Brox's `A_ν = (θ−1)/(θ^ν−1)` equals `1/G_ν`. P3.2,
  `q ≤ G_k log2 z_s`, is governed by the same geometric constant. In both,
  the threshold is `ν ≈ (1−ε) ln n / ln θ`, about `2.17(1−ε) ln n`. Brox
  takes `ν < 2 ln n` for convenience. Our P3.4 gives
  `k > log_θ j − log_θ log2 j − C` with `C < 9.4454`, i.e. `2.17 ln j − O(ln ln j)`.
- **Different object.** Brox treats cycles (`T^j(n) = n`). P3.4 treats
  paradoxical windows (`T^j(n) ≥ n`, `3^q < 2^j`, non-periodic).
- **Different proof.** Ours has no cycle equation and no divisibility. It
  uses:
  - a small orbit value at a zero-run end, from the gain inequality P3.1;
  - two-sided run growth, P3.2 with the identity `θ^{k_2}G_{k_1} + G_{k_2} = G_k`;
  - Rhin instead of Baker–Feldman, which makes every constant explicit and
    certified.
- **Can Brox's proof be transferred directly?** Probably, with one
  modification. This route is CONJECTURED, not verified.
  - By the defect decomposition (`docs/run-growth-bounds.md` Lemma 10.2),
    a paradoxical word satisfies `T^i(n) ≤ ξ_i = R(σ^i v)/D` for
    `0 ≤ i ≤ j`, since `d ≥ 0` and `D > 0`. The actual orbit lies below the
    rational cycle of the same word.
  - Brox's contradiction needs `H_j ≥ M`, i.e.
    `(x_{τ(j)} + 1) ≥ 2^{n_{j+1}}` at each descending position.
  - For an actual integer orbit this follows from run divisibility, for
    every descent whose next run lies inside the window, and transfers to
    `ξ` by the comparison.
  - The one descent whose successor wraps around the window is not covered.
    A transfer must handle that boundary term separately, for example
    through `z_j ≥ z_0 ≥ 2^{β_1}`.
  - **Consequence for novelty:** the *statement type* of P3.4 is Brox's, and
    a Brox-style proof is plausible. We claim only a proof for paradoxical
    sequences with explicit certified constants, not a new kind of result.

## 3. Classification of every Phase 3 result

| Result | Closest known | Classification | Difference |
|---|---|---|---|
| P3.0 (`2^β \| z_t`, `z_{t+β} ≤ z_t^θ`) | Hercher Lemma 8 and corrigendum; De Jesús Lemma 5 | **known** | none |
| P3.1 (gain identity in `z`; per-zero-run bound `< 1/x_ε`) | R–T Thm 4.2 (odd-term product); De Jesús Prop. 1; Hercher Thm 16 / Remark 7 (`T(n_i) < 3/n_i`) | **reformulation** | per-zero-run form; bound by the run's end value |
| PO-2(a) `Λ < k+1` | Brox Lemma 2.2 (`k ≤ 2n` for cycles) | **elementary analogue** | run count instead of odd count; finite windows |
| PO-2(b,c) small value `x_s < (k+1)/Λ` at a zero-run end | R–T Cor. 4.3/4.4 and Phase 2 Lemma 6.1 (small odd term, bound `≈ q/(3Λ)`); De Jesús Lemma 6 (seed bound, first crossings only) | **sharpened variant** | `k+1` instead of `q`; located at a zero-run end; any paradoxical `j` |
| P3.2 two-sided bound `q ≤ G_k log2(1+(k+1)/Λ)` | De Jesús Lemma 5 (one-sided, from the seed, first crossings); Hercher Thm 21 (cycles); Brox (4.2) (same constant, cycles) | **potentially new as a statement for paradoxical sequences**; method assembled from known parts | interior small time plus backward use of `z_0 ≤ z_j`; the exact identity gives `G_k` with no loss; no first-crossing or periodicity hypothesis |
| P3.2 integer form (chain `φ`, `Q`) | none found | **implementation device** | exact, floor-based, dominates the max-DP |
| P3.3 finiteness for ≤ `k` runs, certified `J(k)` | Brox Cor. 1.2 (cycles with `≤ ν` descents finite); Simons–de Weger; De Jesús (first crossings, ≤ 81 runs) | **transfer to paradoxical sequences; explicit** | finite windows; certified thresholds |
| P3.4 `k ≥ log_θ j − log_θ log2 j − C` | Brox Thm 1.1 (`δ(Γ) < 2 ln\|Γ\|`, cycles); Luca 2005 (ascents, cycles) | **transfer of Brox's statement type**; a Brox-style proof is plausible (§2) | object (paradoxical windows), proof (dynamical) and explicit `C` |
| P3.5 classification for ≤ 8 runs | R–T census (`n ≤ 4614`) and Thm 5.3 (uses external record tables) | **COMPUTATIONALLY VERIFIED, record-free** | uses only Rhin plus exact computation; covers all `j` |
| (92,58) exhaustive scan | R–T Appendix C | **independent confirmation** | elementary bound `n ≤ N`, no census and no Thm 2.4 |
| Rotation covariance of `d(v)`; defect decomposition | Böhm–Sontacchi; Lagarias 1990 (rational cycles); Brox §2 (shift structure) | **reformulation** | stated for the twisted residue `d` and for paradoxical windows |

## 4. What remains unaccessed

- The journal version of R–T (paywalled from this environment). If its
  numbering differs from arXiv v5, the citations need updating; the content
  used is unlikely to differ.
- Simons–de Weger 2005, Luca 2005 and Garner 1981 full texts (secondary
  only).
- No source found treats paradoxical sequences, or general non-periodic
  windows with `T^j(n) ≥ n`, by run counts. Searched: R–T v5, De Jesús v4,
  Hercher, Brox, Lagarias bibliography II, and web search for citers of
  R–T. This absence is a search result, not proof of novelty.
