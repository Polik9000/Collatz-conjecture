# Phase 5.40 — Literature audit

Base: main `fbe4bdc`. The question: has anyone published, after 2023, a bound beyond Hercher's "no m-cycle with m ≤ 91"? Searches were run on 2026-12-07: web search for the theorem and for "m ≤ 9x" variants, the arXiv listing of 2201.00406, the JIS directory of the article, and the GitHub and Zenodo pages found from these. The search took less than an hour.

## Primary sources (read in full)

| Source | What it gives | Used as |
|---|---|---|
| C. Hercher, *There are no Collatz m-Cycles with m ≤ 91*, J. Integer Seq. 26 (2023), Art. 23.3.5. JIS LaTeX `hercher5.tex`; arXiv 2201.00406 v3 (2023-04-04). v1–v2 were titled "m ≤ 90". [JIS](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html) · [arXiv](https://arxiv.org/abs/2201.00406) | Theorem 23: m ≥ 92. Input $X_0=695\cdot2^{60}$ (JIS, Definition 4) or $704\cdot2^{60}$ (arXiv). Lower bounds on K for m ≥ 92 (Corollary 24). | Reconstructed (report §4) |
| Hercher, *Corrigendum to Article 23.3.5*, JIS, 14 June 2026. [PDF](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf) | Repairs the derivation of $T(n_{m-m_2+1+\ell})<3/(2^v-1)^\delta$ in the proof of Theorem 21 with a convexity (vertex) argument. The statement of Theorem 21 is unchanged. The error was found by Xinjun Wang. | Imported; vertex claim sampled (heuristic) |
| J. Simons, B. de Weger, *Theoretical and computational bounds for m-cycles of the 3n+1 problem*, Acta Arith. 117 (2005) 51–70 (v1.3), and v1.44 (2010). [v1.44 PDF](https://deweger.net/papers/%5B35a%5DSidW-3n+1-v1.44%5B2010%5D.pdf) | Lemmas 4, 7, 9, 10, 12 (Rhin), 16; Lemma 17 (m ≤ 68, with $X_0=5\cdot2^{60}$); Theorem 3 (m ≤ 75 with lattice reduction; $K<1.4784\,m\delta^m$ for 91 ≤ m ≤ 515619). | m ≤ 68 reconstructed (report §3) |
| G. Rhin, *Approximants de Padé et mesures effectives d'irrationalité*, Progr. Math. 71 (1987) 155–164 | Measure of irrationality for $\log 3/\log 2$, used through SW Lemma 12 | Imported (not re-read) |
| D. Barina, *Improved verification limit for the convergence of the Collatz conjecture*, J. Supercomputing 81 (2025) 810, doi [10.1007/s11227-025-07337-0](https://doi.org/10.1007/s11227-025-07337-0) | Sect. 6 and Table 10: "the convergence of all numbers below $2^{71}$ is verified". Map $3n+1$, $n/2$; each start is checked to drop below itself. | Input $X_0=2^{71}-1$ |
| D. Barina, *Convergence verification of the Collatz problem*, J. Supercomputing 77 (2021) 2681–2688 | $2^{68}$ | Context |

## Post-2023 claims beyond m ≤ 91 (none peer reviewed)

| Claim | Where, when | Input | Method beyond Hercher | Status |
|---|---|---|---|---|
| m ≤ 95 | Zenodo record [20755034](https://zenodo.org/records/20755034), published 2026-06-19, later version 2026-06-26 ("A Corrected Suffix-Balanced Global-Minimum Certificate for Excluding Collatz m-Cycles for m ≤ 95"). Probably the same work as ResearchGate 408180567 (HTTP 403, not read). | not read | exact rational intervals, continued-fraction denominators, enumeration of residue classes; m = 92–95 by "exact residual proofs" | unrefereed preprint; only the abstract snippets were read |
| m ≤ 101 | GitHub `justinalick/collatz-m-cycles-101-lean` (2026; one commit; "paper in preparation") | $2^{71}$ (hypothesis `hX`), Rhin as hypothesis | Lean 4 formalization of Hercher with the corrigendum, plus a "two-rise bound" and a "chain argument" | unrefereed; written with an AI coding assistant |
| m ≤ 104 | `dpalmqvist/kollatz`, cited by the next entry | ? | ? | not read |
| m ≤ 111 (Lean); 127 and 133 computed only | GitHub `LeeMarshall1113/collatz-m-cycles`, Zenodo [10.5281/zenodo.23748154](https://doi.org/10.5281/zenodo.23748154) (searched 2026-10-24 per its README) | $2^{71}$ | builds on the m ≤ 101 work; its main theorem replaces Rhin with a self-proved effective bound | "AI-generated", "not peer reviewed" |
| none (planning document) | `macindoe/collatz` publication.md (2026-10) | — | lists Hercher as the current record | no claim |

Other: V. Angeltveit, arXiv [2602.10466](https://arxiv.org/abs/2602.10466) (2026), proposes a faster algorithm for checking all $n<2^N$ and describes $2^{71}$ as the latest verified bound.

The GitHub repositories were read through their public web pages only, because API access to them is not enabled in this session. Their proofs were not checked.

## Conclusion

1. **Peer reviewed.** M = 91 (Hercher 2023, with the corrigendum of 2026) is still the best peer-reviewed bound.
2. **Public preprints.** At least three public, unrefereed claims use $X_0=2^{71}$ and go further: 95, 101 and 111. Each adds a new ingredient to Hercher's method. Phase 5.40 shows that a new ingredient is necessary: with $2^{71}$, Hercher's method alone stops at 91 (report, Proposition 5.40.1).
3. **Stop condition.** These claims are publicly posted with DOIs or repositories, so we treat this as "the improvement has already been published". This phase therefore does not present a new bound. It reports Outcome C with the exact bottleneck. Whether unrefereed preprints should count is recorded as an open decision in [BLOCKED.md](../BLOCKED.md).

## Internal dependencies

[Phase 3](phase3-report.md) already used certified enclosures of $\log2$, $\log3$ and Rhin thresholds, for run lengths of paradoxical sequences. This phase does not import that code: `results/phase5.40/verify.py` is self-contained. No file in `src/` or `tests/` is changed.
