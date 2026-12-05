# Phase 5.23 — Focused literature audit

**Scope.** This audit covers:
- invariant measures and symbolic dynamics of the 2-adic shortcut map;
- parity-vector coding;
- visits to shrinking 2-adic neighbourhoods of $-1$, i.e. long odd runs;
- restrictions on empirical distributions along a single orbit;
- the rStation manuscript 286 and its references.

**How the sources were checked.**
- "Read" means the primary text was read.
- "Via bibliography" means the statement was checked against Lagarias's annotated bibliographies (arXiv math/0309224, math/0608208) and not against the paper itself.

## 1. rStation manuscript 286

**Citation.** "How long can a Collatz orbit stay near-alternating? A sharp double-logarithmic law with threshold 2/3". Version 2, 4 Dec 2026, https://rstation.ai/problems/collatz/papers/286.

**Status.** A platform manuscript. It is not peer reviewed in the usual sense, although the platform shows an "Accept" reviewer report. Its own acknowledgment credits AI systems with the theorem and the writing. Version 2 was read in full.

**Content.**
- Let $B$ be the bit length and $r$ the number of maximal binary digit runs.
- A state is $\alpha$-dense if $r\ge\alpha B$.
- $H_q(\alpha,X)$ is the maximal length of a string of distinct, consecutive, $\alpha$-dense states $x_0\le X$ under the odd-to-odd map $S_q(x)=(3x+q)/2^{v_2(3x+q)}$.

**Main theorem.**
- For $2/3<\alpha<1$: $H_q=\ln\log_2X/\ln(1/t_\alpha)+O(1)$, with $t_\alpha=3(1-\alpha)/(1+\alpha)$.
- At $\alpha=2/3$: a $\ln(5/3)$ law.
- Below $2/3$: only a linear lower bound.

**One-step inputs.** These come from rStation manuscript 284, also an rStation manuscript:
- $2r(x)+r(S_q x)\le2B(x)+C_q$;
- a translation bound;
- a band lemma credited to Colussi, Stérin and Hew;
- a renewal lemma;
- a leading-ones "spike" lemma driven by the rotation of the mantissa by $\log_23$.

**Relevance: none for this phase.**
- The results are worst-case over sources $\le X$ for strings of **consecutive** dense states.
- Section 11 of the manuscript explicitly gives no frequency bound.
- A state with $2^D\mid x+1$ has $r(x)\le B-D+1$, so long odd runs are *low*-$r$ events. Inequalities that cap $r$ from above say nothing about them.
- The spike lemma concerns leading digits, which are archimedean, not trailing ones, which are 2-adic.

A transfer to the divisibility condition $2^D\mid x_t+1$ would need a fixed-orbit inequality linking a digit functional to runs of valuation 1, together with a telescoping cost. Neither the manuscript nor manuscript 284 supplies one.

**Referenced works.**
- [2] collatz_284, [5] collatz_170, [6] collatz_208, [7] collatz_203: rStation manuscripts.
- [3]: a forum post.
- [4] Stérin–Woods, arXiv:2007.06979: preprint (RP 2020 short version).
- [8] Colussi, arXiv:1703.03918: preprint.
- [9] Stérin, arXiv:1907.00775: preprint.
- [10] Hew, Theor. Comput. Sci. 618 (2016): peer reviewed.

Items [3]–[10] were not opened. Their status is as cited.

## 2. Primary literature

**Lagarias, "The 3x+1 problem and its generalizations", Amer. Math. Monthly 92 (1985) 3–23.** Peer reviewed. The author's web version was read.
- (2.31): a divergent orbit has $\liminf N^*(k)/k\ge1/\log_23$, so it is not equidistributed modulo 2.
- Theorem K (Matthews–Watts): $T$ preserves Haar measure on $\mathbb Z_2$ and is strongly mixing, so almost every point is equidistributed modulo every $2^k$. The paper notes that no integer orbit has this property.
- Theorem L: $Q_\infty$ is a measure-preserving homeomorphism (Terras, Pomerance), with $Q_\infty\circ T=\sigma\circ Q_\infty$.
- The Periodicity Conjecture. A divergent integer has a non-eventually-periodic parity sequence.

Use in Phase 5.23: Theorems 5 and 6(b) of the [report](phase5.23-report.md).

**Matthews and Watts.**
- Acta Arith. 43 (1984) 167–175. Peer reviewed; via bibliography. Mixing on $\mathbb Z_d$. An unbounded integer orbit equidistributed modulo $d$ forces $m_1\cdots m_d>d^d$.
- Acta Arith. 45 (1985), and Matthews, Colloq. Math. 53 (1992). Markov-chain models. The residue-class frequencies on divergent orbits there are **conjectural**.

**Bernstein, Proc. AMS 121 (1994).** Peer reviewed; via bibliography. Gives the explicit inverse conjugacy $\Phi=Q_\infty^{-1}$.

**Bernstein and Lagarias, Canad. J. Math. 48 (1996).** Peer reviewed; via bibliography. Proves the order of $\Phi$ modulo $2^n$, and identifies the odd fixed points $-1$ and $1/3$.

**Akin, Contemp. Math. 356 (2004).** Peer-reviewed proceedings; via bibliography. Topological conjugacy and a rationality conjecture. It has no orbit-frequency results.

**Monks and Yazinski, Discrete Math. 275 (2004).** Peer reviewed; via bibliography. The autoconjugacy of $T$.

**Kontorovich and Lagarias (2010).** Book chapter; abstract only. Stochastic models, heuristic for single orbits.

**Lagarias and Weiss (1992).** Peer reviewed; via bibliography. The same holds: stochastic models, heuristic for single orbits.

**Tao, Forum Math. Pi 10 (2022).** Peer reviewed; abstract read. A logarithmic-density statement over starting values. It makes no statement about time frequencies along one orbit.

**arXiv 2611.14569.** Preprint; abstract only. It defines a trajectory density and states no run-frequency bound.

## 3. Findings

- No source found gives an upper bound on the time frequency of odd runs of length at least $D$, or of the parity block $1^D$, along one fixed positive orbit. No source found treats invariant measures of $T$ other than Haar together with integer orbits.
- The only known single-orbit restriction on a divergent orbit is the lower bound (2.31) on odd density. It pushes mass toward odd states and is consistent with an atom at $-1$.
- Theorem K is an almost-everywhere statement, and $\mathbb Z$ is Haar-null. Lagarias says so explicitly.
- No result was transferred from these sources without proof. The facts used in the report — Terras's bijection, $Q$ carrying Haar to Bernoulli, and Borel normality — are classical and are also checked exactly at finite levels by the verifier.
