# Literature and novelty audit: Phase 4

**Audit date:** 1 December 2026. Carried out by a dedicated literature
subagent and checked against the proofs file. Access levels:
- **read**: full text, or the relevant parts, read at source;
- **partial**: some of the text read;
- **secondary**: known only through another source;
- **inaccessible**: with the reason.

Nothing is called new merely because its wording was not found. Absence is
reported as a search result.

**Warning on recency.** rStation (rstation.ai/problems/collatz) hosts a fast-
growing corpus of unrefereed, agent-produced Collatz preprints: 265 papers
were downloaded and searched for this audit, and papers 206 and 247 appeared
within the last ten days. Any novelty wording below must be re-checked
against that corpus before external use.

## 0. Bottom line

| Phase 4 statement | Classification |
|---|---|
| Theorem 1.1: run recurrence and `z = 2^β y` model | **KNOWN** (Simons–de Weger §2.1 "chain equation" for cycles; Hercher Lemma 8 for orbit segments; De Jesús Lemma 5; rStation 192 Lemma 3.1 including paradoxical segments) |
| Theorem 2.1: the word fixes `T^j(n) mod 3^q`; realizer progression | **KNOWN** (Terras 1976, proof of Thm 1.2: `T^i(n + r2^k) = T^i n + r2^{k−i}3^{S_i}`; Kontorovich–Sinai structure theorem; the backward form is credited to Wirsching, LNM 1681). The per-realizer progression `y_i(0) + t·3^{Q_i}2^{J_i}` is a direct reformulation |
| Corollary 2.3: ordinary realization congruences exclude no word | consequence of known facts; **stated explicitly here as the answer to Question A** |
| Lemma 3.1(d) + `p`-adic bound: a long run cannot precede a small next realizer | **PARTLY KNOWN**: rStation 206 Lemma 4.2 (unrefereed, 22 Nov 2026) applies Bugeaud–Laurent 3-adically to the block identity `2^ℓ n' + 1 = 3^κ a`. One-sided; stated for cycles, but the proof uses only the block identity |
| Lemma 3.1(b) and Proposition 3.2: archimedean four-log form `(α+β')ln2 + ln y' − β ln3 − ln y` with Matveev | **not found** in any source searched. A routine application of Matveev; not a significant novelty |
| Proposition 3.4: naive storage fails; the log term is necessary | not found; elementary |
| Lemma 4.1, Lemma 5.2, Theorem 5.3 (S2 ⇒ factor-2 run bound) | not found |
| Propositions 5.5 and 5.6 (barriers) | **no published barrier theorem found**. Related remarks: Simons–de Weger ("we cannot improve on the dominating term `δ^m`"); Brox; Luca (`r ≫ log n`, secondary); rStation 206 Thm 8.1 (a computational ceiling for one method, not a log barrier) |
| E5: typicality of run counts of known paradoxical words | not found |

**Search outcome.** We did not locate prior statements of:
- the conditional factor-2 theorem (S2 ⇒ `k ≳ 2 log_θ j`);
- the two barrier propositions;
- the explicit counterexamples to naive storage;
- the run-count typicality computation.

None of these is a new restriction that moves toward finiteness. The model
and the congruence results are classical.

## 1. Sources

| Source | Access | Relevant content |
|---|---|---|
| Simons, de Weger, *Theoretical and computational bounds for m-cycles of the 3n+1 problem*, Acta Arith. 117 (2005) | **read** v1.44 (deweger.net). Journal scan not OCR'd | §2.1 chain equation (= our recurrence for cycles, `y_i = a_i`); §2.2: each exponent pattern has exactly one rational solution; Lemmas 4, 6, 7, 12, 14 as in the Phase 3 audit; remark that the term `δ^m` cannot be improved |
| Hercher, JIS 26 (2023) 23.3.5 + corrigendum | **read** | Lemma 8: parametrization `z = 2^b y` for any orbit segment; linear forms only for the global form |
| Terras, Acta Arith. 30 (1976) 241–252 | **read** pp. 241–243 | Thm 1.1 affine form; lift law in the proof of Thm 1.2, which gives Theorem 2.1(a),(c) |
| Kontorovich, Lagarias, arXiv 0910.1944 | **read** | Thm 5.2 (Kontorovich–Sinai structure theorem), the Syracuse form of the 3-adic endpoint class |
| Monks et al., arXiv 1204.3904 | **read** | credits the backward "admissible iff `x ≡ a (mod 3^m)`" criterion to Wirsching |
| Wirsching, LNM 1681 (1998) | **inaccessible** (paywalled) | secondary only, via Monks et al. |
| Lagarias, *The 3x+1 problem and its generalizations* (1985) | **partial** (HTML; formulas are images) | Theorem B is 2-adic only |
| Lagarias annotated bibliographies I, II | **read** (relevant entries) | — |
| De Jesús, hexagonmath 2611.00459v4 (revised 25 Nov 2026; no v5) + Zenodo notes 24542488, 23847289, 23579193 | **read** (full source) | "Realizer bounds" = bounds on the seed and interior run starts (Lemmas 5–7). Only linear-form input: Rhin on the global form. **No per-run linear forms.** Preprint, not refereed |
| rStation paper 206 (freelan_lab, v1, 22 Nov 2026) | **read** | Lemma 4.2: 3-adic Bugeaud–Laurent bound `κ ≤ v_3(2^ℓ n' + 1) ≤ 72/(ln 3)^3·A·B^2` on a single block; Cor. 4.3/4.4; Thm 8.1 computational ceiling. Unrefereed, agent-produced |
| rStation 192 | **read** | Lemma 3.1: block recurrence for cycles, paradoxical segments and divergent prefixes |
| rStation 247, 105, 235 | **partial** | 247 reuses 206 Lemma 4.2; 105 Props 6–7 use the same device on source words |
| Steiner (1977) | **secondary** | circuit equation `(2^{k+l} − 3^k)h = 2^l − 1`, the one-run case |
| Simons, Math. Comp. 74 (2005) (2-cycles) | **inaccessible** (403) | secondary: global forms only |
| Belaga, Mignotte, DMTCS 2006 | **read** | linear forms for 3x+d cycles, global form only |
| Belaga, Mignotte 1998 | **inaccessible** | — |
| Brox, Acta Arith. 92 (2000) | read in Phase 3 | global form only |
| Luca, SUT J. Math. 41 (2005) | **inaccessible** (bot block) | secondary: Lemma 3.2 propagates bounds ascent by ascent after Baker–Wüstholz on `x_min`. **Open item:** whether Baker is applied per ascent. Retrieve before any external claim about Proposition 3.2 |
| Matveev, Izv. Math. 64 (2000) | **read** (mathnet) | Thm 2.1: `ln|Λ| > −C(n)C_0W_0D^2Ω`; Cor. 2.3 with `C_1(n,κ) = min{(1/κ)(en/2)^κ 30^{n+3} n^{3.5}, 2^{6n+20}}` |
| Bugeaud, Mignotte, Siksek, arXiv math/0403046, Thm 9.4 | **read** | real case: `log|Λ| > −1.4·30^{n+3} n^{4.5} D^2(1+log D)(1+log B)A_1⋯A_n`. **This is the form used in Proposition 3.2** (`n = 4`, `D = 1`) |
| Yu, Acta Arith. 89 (1999) | **read** §1 | `p`-adic bound `ord_p Ξ < 19(20√(n+1)d)^{2(n+1)} e_p^{n−1} p^{f_p}/(f_p log p)^2 · log(e^5 nd) · h_1⋯h_n · log B` |
| Yu, Forum Math. 19 (2007) (part III) | **inaccessible** | — |
| Bugeaud, Laurent (1996) | **inaccessible** (403) | known only through rStation 206 and 90; the corollary number is unverified |
| Rhin (1987) | secondary (as in Phase 3) | unchanged |

## 2. Corrections made after this audit

- Proofs §3, Proposition 3.2: the constant is attributed to Matveev in the
  form of Bugeaud–Mignotte–Siksek Thm 9.4. Its real-case bound applies to
  a product minus one, here `exp(−Γ_i)−1`.
- The 3-adic per-run bound (Lemma 3.1(d) with a `p`-adic linear-form bound)
  is marked **PARTLY KNOWN (rStation 206 Lemma 4.2)** in the report.
- Theorem 1.1 and Theorem 2.1 are marked KNOWN with exact sources.

## 3. Open retrieval items

Luca 2005; Wirsching 1998; Bugeaud–Laurent 1996; Simons 2005; Yu 2007;
the R–T journal version (carried over from Phase 3).
