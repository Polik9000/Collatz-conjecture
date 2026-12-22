# T0010: zdroje a jak je ověřit

This file lists the primary sources read for T0010 (survey of directions). The verdicts are in the control repo, `projects/collatz-conjecture/loop/results/T0010.md`.

## 1. Tao, arXiv 1909.03562 (v5), the natural-density remark

```sh
curl -sSL -o tao.pdf https://arxiv.org/pdf/1909.03562v5
pdftotext -layout tao.pdf tao.txt
grep -n "Remark 1.16" -A5 tao.txt          # natural density needs mixing of the whole affine map
grep -n "main reason why we" -B2 -A2 tao.txt # exp(O(n^{1/2})) inaccuracy -> logarithmic density
grep -n "Theorem 3.1 (Alternate form" -A8 tao.txt
```

Quoted (Remark 1.16): "In order to upgrade logarithmic density to natural density in our results, it seems necessary to strengthen Proposition 1.14 by establishing a suitable fine scale mixing property of the entire random affine map Aff_{Geom(2)^n}, as opposed to just the offset F_n(Geom(2)^n). This looks plausibly attainable from the methods in this paper, but we do not pursue this question here."

## 2. Natural density and predecessor density (2026, ProofAtlas, Lean)

Pages read on 2026-12-22 (statements, status and authors only; we did not run these Lean builds):

- https://www.proofatlas.ai/formalizations/natural-density-log-time-collatz/
  "Natural-Density Collatz Descent in Logarithmic Time", L. Mazur with AI agents, 21 July 2026, status "Accepted formalization", 599 Lean files, 182,625 lines. For f tending to infinity on positive inputs, natural-density-one many positive starts fall below f(N) within 436 log N raw Collatz steps.
- https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/
  "Positive Lower Density of Collatz Predecessors", L. Mazur with OpenAI Codex, status "Accepted formalization". For each fixed a > 0 with 3 ∤ a there are c(a) > 0 and X0(a) such that at least c(a)X positive n < X reach a. Corollaries: a counterexample forces positive lower density of non-convergence; upper-density-one convergence implies convergence of every start. No uniform constant in a is asserted.
- https://www.proofatlas.ai/formalizations/tao-almost-bounded-orbits/ (Tao's theorem, logarithmic density, 124,019 Lean lines, accepted).
- https://www.proofatlas.ai/formalizations/positive-density-log-time-collatz/ (positive lower density of starts reaching 1 within 10.46 ln n steps; "review pending").
- Comments under https://terrytao.wordpress.com/2019/09/10/almost-all-collatz-orbits-attain-almost-bounded-values/ dated 21 July, 25 July, 23 August, 5–6 September 2026 (L. Mazur; jaan.allikvere reporting a manuscript that carries out Remark 1.16; T. Tao: "there are now some AI-generated solutions to the natural density version of my result; if they check out ...").

```sh
curl -sSL https://www.proofatlas.ai/formalizations/natural-density-log-time-collatz/ | grep -o "Accepted formalization" | head -1
curl -sSL https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/ | grep -o "Upper-natural-density-one convergence implies universal convergence" | head -1
```

## 3. Cycles: preprints to read before T0012 and T0014

- arXiv 2607.24844, "Christoffel words as extremal structures in Collatz dynamics" (not read yet; found by search).
- arXiv 2601.12772, Dhiman and Pandey, 2-adic "ghost cycles" as an obstruction for parity-vector, modular and automaton methods (abstract only).
- stgoa/collatz, `areas/cycles/results/short-rotation-mismatch-growth/README.md` at commit 07a0b5f8 of that repository is cited in `research/astra-review/06-synthesis/ROTATIONS.md`. Not read in this session (attaching that repository was not allowed here).

## 4. Internal documents read

`docs/research-roadmap.md` (phases 2–5.47), `BLOCKED.md`, `research/astra-review/06-synthesis/{DECISION,DIRECTIONS,NEW-RESULTS,ROTATIONS}.md`, `research/astra-review/04-literature/{ORIGINALITY,BIBLIOGRAPHY}.md`, `research/round2-inputs/{README,KLADNOST}.md`, `research/round2-heights/{README,NAVSTEVY}.md`, `docs/phase5.18–5.24-report.md` (verdicts), `docs/phase5.41-report.md`, `docs/phase5.42-report.md`.
