# Phase 5.40 — Collatz m-cycles: does Barina's bound 2^71 improve Hercher's m ≤ 91?

**Verdict: Outcome C. With the new input bound the method still gives M = 91.**

* **Input.** Barina (J. Supercomputing 81 (2025), article 810, Sect. 6 and Table 10) verified that every positive integer below $2^{71}$ converges, so $X_0=2^{71}-1$.
* **Result.** Hercher's argument (JIS 26 (2023), Theorem 23, with the corrigendum of 14 June 2026) excludes every $m\le 91$ at this input, and it does **not** exclude $m=92$ (finite computation, exact interval arithmetic). The same holds at $X_0=2^{71}$.
* **Bottleneck.** The bottleneck is one convergent of $\delta=\log 3/\log 2$, namely $p_{43}/q_{43}$ with $q_{43}=205\,632\,218\,873\,398\,596\,256\approx2.06\cdot10^{20}$. It is followed by the large partial quotient $a_{44}=37$, so $0<p_{43}/q_{43}-\delta<6.245\cdot10^{-43}$. At $K=q_{43}$, Theorem 21 gives at best $(K+L)/K-\delta<3.213\cdot10^{-42}$, which is 5.1 times too large. The term that dominates this bound is $3/X_0$, the trivial bound for the one local minimum outside the window of Theorem 21. Taking the window to be the whole cycle ($m_2=m$) would remove that term, but it needs $K\ge3.09\cdot10^{20}>q_{43}$.
* **What survives.** For $m=92$ exactly one pair is not excluded: $(K,L)=(q_{43},\,p_{43}-q_{43})=(205632218873398596256,\ 120287136981023372109)$. For $93\le m\le98$, every surviving pair has $K=t\,q_{43}$ with $t\le9$.
* **Threshold.** With Hercher's method unchanged, $m\le92$ needs $X_0\ge15905\cdot2^{60}\approx2^{73.96}$ (7.8 times $2^{71}$), and $m\le100$ needs $X_0\ge62740\cdot2^{60}\approx2^{75.94}$ (30.6 times $2^{71}$).
* **Literature (task 1).** No peer-reviewed improvement of 91 was found. Several public, **unrefereed** claims built on $X_0=2^{71}$ do exist: $m\le95$ (Zenodo, June 2026), $m\le101$ (Lean, GitHub), $m\le104$ (cited by others, not read) and $m\le111$ (Lean, Zenodo, AI-generated). All of them add new ingredients to Hercher's method, which this phase shows is necessary. By the stop condition, no new bound is claimed here. See the [literature audit](phase5.40-literature-audit.md) and [BLOCKED.md](../BLOCKED.md).

The new and reproducible content of this phase is:

1. an exact, replayable reconstruction of Simons–de Weger (m ≤ 68) and of Hercher (m ≤ 91, including his printed iteration);
2. the proof that the $2^{71}$ input alone does not suffice, together with the exact bottleneck;
3. the finite list of surviving $(K,L)$ for $92\le m\le98$;
4. the certified $X_0$ thresholds.

## 1. Base, scope and sources

Base: main `fbe4bdc` (merge of PR #43). This phase changes direction. Phases 5.37–5.39 narrowed, through Proposition E, to the conjecture itself. Here the goal is one verifiable statement about cycles.

Sources were read in full (see the [audit](phase5.40-literature-audit.md)):

* C. Hercher, *There are no Collatz m-Cycles with m ≤ 91*, J. Integer Seq. 26 (2023), Article 23.3.5. This report uses the JIS LaTeX source and the JIS theorem numbers. The arXiv v3 (2201.00406) has the same proofs with $X_0=704\cdot2^{60}$.
* Hercher's corrigendum (JIS, dated 14 June 2026). It replaces the derivation of $T(n_{m-m_2+1+\ell})<3/(2^v-1)^\delta$ in the proof of Theorem 21 and leaves the statement unchanged.
* J. Simons, B. de Weger, *Theoretical and computational bounds for m-cycles of the 3n+1 problem*, Acta Arith. 117 (2005), and the updated version 1.44 (2010). These are cited as SW.
* D. Barina, J. Supercomputing 81 (2025) 810, doi 10.1007/s11227-025-07337-0.

Labels follow CONTRIBUTING.md: **exact identity**, **finite computation** (exact arithmetic, replayed by the verifier), and **heuristic**. Results taken from the literature are labelled **imported**, with the theorem number.

## 2. Input bound and the choice of map

Hercher uses $C(n)=n/2$ and $C(n)=(3n+1)/2$, and defines $X_0$ (JIS Definition 4) as the largest number such that every $n\le X_0$ reaches the trivial cycle. SW use the same map T. Barina uses the map $n\mapsto 3n+1$, $n\mapsto n/2$ and checks that each start below $2^{71}$ falls below itself. Since all smaller starts were already tested, every start below $2^{71}$ then reaches 1. Reaching 1 does not depend on the map: C and the odd-only map visit the same odd numbers as the $3n+1$ map, in the same order. Hence $X_0=2^{71}-1$ is valid input for Hercher, and every member of a nontrivial cycle exceeds $X_0$. Every computation below was also repeated with $X_0=2^{71}$, with the same result.

Hercher's original input was $X_0=695\cdot2^{60}$ (JIS) or $704\cdot2^{60}$ (arXiv v3), from Barina's project page. Both are below $2^{70}$. SW used $X_0=5\cdot2^{60}$.

## 3. Reconstruction of Simons–de Weger, m ≤ 68 (task 2)

Notation: $\Lambda=(K+L)\log2-K\log3>0$, $\alpha_m=(\delta-1)/(\delta^m-1)$.

* **SW Lemma 4 / Corollary 5** (imported, elementary): $0<\Lambda<m/x_{\min}\le m/X_0$.
* **SW Lemma 7** (imported, re-derived and checked): $\Lambda<m\,c_m\,2^{-\alpha_mK}$. Here $c_m=\bigl((1+X_0^{-1})^m b^{E}\bigr)^{\alpha_m}$ with $b=(1+X_0^{-1})2^{-1/\delta}$ and $E=\frac{\delta}{\delta-1}\bigl(\frac{\delta^m-1}{\delta-1}-m\bigr)$. The verifier reproduces SW's $c_2=0.76479\ldots$
* **SW Lemma 12** (imported from Rhin 1987, Proposition p. 160): $\Lambda>e^{-13.3(0.46057+\log K)}$. Together with Lemma 7 this gives $K<K_1(m)$. Here it is used only to bound which partial quotients can occur, giving $A(m)=55$ for every m in this report.
* **SW Lemma 9** (imported, classical continued-fraction facts; parts (b) and (d) are re-checked on 94 convergents) and **SW Lemma 16**: $K<K_2(m)$.
* **SW Lemma 10** (imported, elementary): if $q_n+q_{n+1}\le X_0\log2/m$, then $K>q_n$.

**Finite computation (reproduced).** With $X_0=5\cdot2^{60}$, the verifier certifies $K<U(m)$ with $U$ equal to $K_2(m)$ to within $10^{-4}$ of SW's table (m = 64, 67, 68, 90, 91, 100). It also reproduces the rows of SW Corollary 11. For every $1\le m\le68$ it finds $U(m)\le q_n+1<K$, so no m-cycle exists. The same method fails at $m=69$, exactly as in SW Lemma 17. SW's lattice step for $69\le m\le75$ (their Lemma 18) is not reproduced.

## 4. Reconstruction of Hercher, m ≤ 91 (task 2)

The ingredients, with their dependence on $X_0$:

| Hercher (JIS) | Content | Status | Depends on $X_0$ |
|---|---|---|---|
| Remark 7 | $T(n)<3/n$ | elementary; finite check $n<2^{14}$ | via $n>X_0$ |
| Lemma 8 | $n=a2^k-1$, $C^k(n)=a3^k-1$ | elementary; finite check | no |
| Lemma 9 | merger of $n$ and $(n-1)/2$ if $\ell\ge2$ | elementary; finite check | used as $(n-1)/2>X_0$ |
| Lemma 11, Cor. 13 | average of $T$ over blocks of ≤ 3 minima $<\frac{97}{54X_0}$ | imported; every rational step re-checked exactly | yes |
| Theorem 14 | $\sum_{i\le m_1}T(n_i)<\frac{97m_1+73}{54X_0}$ | imported; algebra re-checked | yes |
| Theorem 16 | $\delta<\frac{K+L}{K}<\delta+\frac{\sum T(n_i)}{3K\log2}$ | imported; identity checked on the cycles through 1, −1, −5, −17 | no |
| Cor. 17 | Theorem 16 with $\sum T\le\frac{97m}{54X_0}$ | imported | yes |
| Lemma 20 | $n_{i+1}<n_i^\delta$ | imported; finite check (fails only at $n=1$, needs $X_0>3$) | $X_0>3$ |
| Theorem 21 + corrigendum | window of $m_2$ minima with $\frac{\delta^{m_2}-1}{\delta-1}\log_2(\frac{162}{97}X_0)\le\frac{m_2}{m}K$; then $\sum T<\text{first}+\frac{3}{2^v-1}+\frac{3(m_2-1)}{(2^v-1)^\delta}$ | imported; corrigendum's vertex claim sampled (heuristic) | yes (admissibility, first term) |
| Lemma 22 | least denominator in an interval | classical; brute force on 3000 intervals | no |
| Theorem 23 | iterate 21 + 22; compare with $K<1.4784\,m\delta^m$ (SW Thm 3(d)) | **reproduced** | yes |

Not used: Corollary 19 (Hercher's C++ program), Section 4 (Theorem 27, Corollary 29).

**How the bound in Theorem 21 is evaluated** (finite computation; no float is used in any inequality).

1. All reals are rational intervals of width below $2^{-300}$.
2. $v$ is bounded below. Then $2^v-1\ge2^{\lfloor v\rfloor}(1+\{v\}\log2)-1=:B$, and $(2^v-1)^\delta\ge B\lfloor\sqrt B\rfloor$, using $\delta>3/2$.
3. The "first" term equals $\frac{97(m-m_2)+73}{54X_0}$, or $3/X_0$ when $m-m_2=1$, or 0 when $m_2=m$.
4. All $0\le m_2\le m$ are tried, and the smallest bound $\varepsilon$ is kept.
5. Lemma 22 is applied to $(\delta_{\rm lo},\,\delta_{\rm hi}+\varepsilon)$. The least denominator q is a lower bound for K, because the reduced denominator of $(K+L)/K$ divides K.
6. The bound is monotone in K, so it is valid to use the current lower bound for K.

**Trace (finite computation), m = 91, $X_0=695\cdot2^{60}$, Hercher's start $K>7\cdot10^{11}$:**

| step | $m_2$ | $\varepsilon\le$ | new bound $K\ge$ | Hercher printed |
|---|---|---|---|---|
| 1 | 47 | $6.89\cdot10^{-32}$ | $5.267\cdot10^{15}$ | 47, $6.9\cdot10^{-32}$, $5.2\cdot10^{15}$ |
| 2 | 67 | $5.07\cdot10^{-36}$ | $3.976\cdot10^{17}$ | 67, $5.1\cdot10^{-36}$, $3.97\cdot10^{17}$ |
| 3 | 77 | $4.00\cdot10^{-38}$ | $4.640\cdot10^{18}$ | 77, $4.1\cdot10^{-38}$, $4.64\cdot10^{18}$ |
| 4 | 82 | $2.27\cdot10^{-39}$ | $2.744\cdot10^{19}$ | 82, $2.3\cdot10^{-39}$, $2.74\cdot10^{19}$ |
| 5 | 86 | $2.26\cdot10^{-40}$ | $7.769\cdot10^{19}$ | 86, $2.3\cdot10^{-40}$, $7.76\cdot10^{19}$ |
| 6 | 88 | $5.21\cdot10^{-41}$ | $2.056\cdot10^{20}$ | 88, $5.3\cdot10^{-41}$, $2.05\cdot10^{20}$ |
| 7 | 91 | $1.32\cdot10^{-43}$ | $7.942\cdot10^{21}$ | 91, $1.11\cdot10^{-43}$, $7.94\cdot10^{21}$ |

The $m_2$ sequence and all seven K bounds agree with Hercher's proof of Theorem 23. The last $\varepsilon$ differs in the second digit, presumably because our certified lower bound for $2^v$ is slightly weaker than a float evaluation. This does not matter: the bound $7.942\cdot10^{21}$ is far above $U(91)=2.14\cdot10^{20}$.

**Reproduction from scratch (finite computation).** Starting from $K\ge1$ (no SW input for the start) and using our own certified $U(m)$ in place of $1.4784\,m\delta^m$, the iteration excludes every $1\le m\le91$ at $X_0=695\cdot2^{60}$ and at $704\cdot2^{60}$. It does not exclude $m=92$: the iteration stops at $K\ge7.769\cdot10^{19}=q_{41}$ against $U(92)=3.42\cdot10^{20}$. So Theorem 23 is reproduced on the first attempt, and the case m = 1 (Steiner) is included.

## 5. The new input 2^71 and the bottleneck (tasks 3 and 5)

**Proposition 5.40.1** (finite computation, exact). For $X_0\in\{2^{71}-1,\,2^{71}\}$:

1. Hercher's argument (Theorem 21 with the corrigendum, Corollary 17, Lemma 22, iterated), combined with the SW upper bound $U(m)$, excludes every $m\le91$ and does not exclude $m=92$.
2. For $m=92$, the iteration stops at $K\ge q_{43}$ with $U(92)=3.4228\cdot10^{20}$. The only pair $(K,L)$ with $q_{43}\le K<U(92)$ and $\delta<(K+L)/K<\delta+\varepsilon(K)$ is $(q_{43},\,p_{43}-q_{43})$.
3. For $93\le m\le98$, the surviving pairs are $(t\,q_{43},\,t(p_{43}-q_{43}))$ with $t\le$ 2, 3, 4, 6, 7, 9 respectively.

*Why it stops* (exact numbers from the verifier).

* $p_{43}/q_{43}$ is a convergent above $\delta$, and $a_{44}=37$. Its distance to $\delta$ is $6.24468\cdot10^{-43}$, roughly $1/(q_{43}q_{44})$.
* At $K=q_{43}$ and m = 92, the largest admissible window is $m_2=91$. Then the bound is $\varepsilon=\bigl(\tfrac{3}{X_0}+\tfrac{3}{2^v-1}+\ldots\bigr)/(3K\log2)=3.2132\cdot10^{-42}$. The term $3/X_0=1.27\cdot10^{-21}$ dominates, against $3/(2^v-1)\approx1.25\cdot10^{-22}$.
* The window $m_2=92$ would drop $3/X_0$, but it needs $K\ge\frac{\delta^{92}-1}{\delta-1}\log_2(\tfrac{162}{97}X_0)=3.093\cdot10^{20}>q_{43}$.
* For m = 91 the same threshold is $1.95\cdot10^{20}<q_{43}$ (and $1.91\cdot10^{20}$ at $695\cdot2^{60}$). That is why Hercher's proof goes through at m = 91 and stops at m = 92.

*This is a limit of the method, not an artefact of rounding* (heuristic remark, not a statement about real cycles). The relaxation behind Theorem 21 uses only $x_i=\log_2(n_i+1)\ge\log_2(X_0+1)$, the chain condition $x_{i+1}<\delta x_i$, and $\sum x_i\ge K$. At $K=q_{43}$ and m = 92 it admits the profile $x_1=\log_2X_0$, $x_{i+1}=\delta x_i$, whose sum $3.06\cdot10^{20}$ exceeds $q_{43}$. In that profile one minimum sits at $X_0$, so the bound for $\sum T$ cannot drop below about $3/X_0$, and no choice of constants in Theorem 21 excludes $K=q_{43}$ at this $X_0$. The upper bound is not the lever either: $U(92)$ would have to fall below $q_{43}$, a factor of 1.66. But $U$ depends on $c_m$ and $A(m)$ only through a logarithm of size about 55, so changes to those constants move $U$ by a few percent at most.

**Thresholds** (finite computation; bracket search on the grid $k\cdot2^{60}$; the verifier certifies that k works and k − 1 fails; monotonicity in $X_0$ between grid points is not proved):

| m | least k | $X_0\approx$ | $X_0/2^{71}$ |
|---|---|---|---|
| 92 | 15905 | $2^{73.957}$ | 7.77 |
| 93 | 21896 | $2^{74.418}$ | 10.69 |
| 94 | 27731 | $2^{74.759}$ | 13.54 |
| 95 | 33566 | $2^{75.035}$ | 16.39 |
| 96 | 39401 | $2^{75.266}$ | 19.24 |
| 97 | 45236 | $2^{75.465}$ | 22.09 |
| 98 | 51071 | $2^{75.640}$ | 24.94 |
| 99 | 56905 | $2^{75.796}$ | 27.79 |
| 100 | 62740 | $2^{75.937}$ | 30.63 |

The verifier also checks the range statements directly: every $m\le92$ is excluded at $15905\cdot2^{60}$, and every $m\le100$ at $62740\cdot2^{60}$. From m = 93 to m = 98 the step is exactly $5835\cdot2^{60}$ per m (5991 from 92 to 93). The reason is that the first term grows linearly in $m-m_2$, while the target gap $p_{43}/q_{43}-\delta$ stays the same.

**Answer to "what $x_0$ would m ≤ 100 need":** $X_0\ge62740\cdot2^{60}\approx2^{75.94}$, about 30.6 times Barina's bound, with Hercher's method unchanged. Barina's project needed several years to go from $2^{68}$ to $2^{71}$, so this route is not cheap.

## 6. What is imported and what is new

**Imported** (not re-proved here): Rhin's measure (SW Lemma 12), SW Lemmas 4, 7, 9, 10, 16 (Lemma 7 re-derived), Hercher Lemma 11, Corollary 13, Theorems 14, 16, 21 with the corrigendum, Lemma 20, and Barina's computation $X_0=2^{71}-1$. The verifier re-checks every rational step of Hercher's case analysis, and it checks the structural lemmas on all odd $n<2^{14}$. It does not re-prove the case analysis, Rhin's theorem or Barina's computation.

**New in this phase:**

* an exact, dependency-free replay of SW m ≤ 68 and of Hercher's Theorem 23, from $K\ge1$;
* Proposition 5.40.1: the input $2^{71}$ alone gives no improvement;
* the explicit residual pair for m = 92, the residual families for m ≤ 98, and the threshold table.

Proposition 5.40.1 is a negative statement about a method. It is not a theorem about cycles.

## 7. Verifier

`python3 results/phase5.40/verify.py` (about 40 s; refuses to run under `-O`). Sections:

* §0: rational interval reals; $2^{\lfloor k\delta\rfloor}<3^k<2^{\lfloor k\delta\rfloor+1}$ checked with integers.
* §1: continued fraction of $\delta$ (95 partial quotients), matched against the values printed by SW; Lemma 22 checked by brute force.
* §2: trajectory lemmas for all odd $n<2^{14}$, including $n=1$ and $n=3$; every rational step of Hercher's Lemmas 11–12, Corollary 13 and Theorem 14; the identity $2^{K+L}=\prod(3+1/n)$ on the cycles through 1, −1, −5, −17; the corrigendum's vertex claim on 24000 random feasible points (**heuristic** only, not used).
* §3: SW, m ≤ 68, and the failure at 69.
* §4: Hercher's trace and his m ≤ 91 at both original inputs, starting from K ≥ 1, plus the failure at 92.
* §5: the stall at the original input; Proposition 5.40.1; the residual pairs; the threshold table.

No new dependency was added. `mpmath` is not installed in CI, and rational intervals (`fractions`) suffice.

## 8. Is this suitable for a short preprint?

Not as a new bound. The $2^{71}$ input alone does not move M, and public (unrefereed) claims already go beyond 91 with new ideas. The material has two possible uses:

1. as an independent, replayable audit of the step "Hercher plus Barina" in those claims. Any claim of $m\ge92$ must handle the single pair $(q_{43},p_{43}-q_{43})$, and this gives a sharp test case;
2. as a short note: *Hercher's method with $X_0=2^{71}$ still yields m ≤ 91; the obstruction is the convergent $p_{43}/q_{43}$*.

The second use could appear as an appendix or remark in an audit, but it is too thin on its own.

## 9. Proposal for 5.41

The cheapest step to a citable, verified result is not more computation of $X_0$. Two options:

* **(a)** An independent replay audit of the weakest public claim, $m\le95$ (Zenodo, June 2026), or of the Lean $m\le101$. The audit should check exactly how each claim excludes $K=t\,q_{43}$, $t\le4$, which is the residual this phase identified. This decision belongs to the owner: see [BLOCKED.md](../BLOCKED.md).
* **(b)** An own argument for the single pair $(q_{43},p_{43}-q_{43})$ at m = 92. The extremal profile of §5 forces $n_{i+1}\approx(n_i+1)^\delta/2$, that is $a_i=1$ and $\ell_i=1$, along 91 consecutive circuits. A sharper bound for T at the one minimum outside the window, valid whenever the window is nearly extremal, would remove the term $3/X_0$. This is the natural target, and a finite case analysis in the style of Corollary 13 may suffice.
