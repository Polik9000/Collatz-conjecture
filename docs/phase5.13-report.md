# Phase 5.13 — Fixed-source weighted cofactor moments

**Outcome C — partial progress.** For any fixed finite pool, the full wave weight with normalized cofactor at most $t$ is $O_{S,n}(t^2N/\log(3N))$, uniformly for all real $t\ge1$ on distinct prefixes. Consequently any sample heavy enough for the proposed contradiction has a weighted mean tending to infinity. On divergence the all-wave mean is at least of order $\sqrt{\log N}$. The proof uses the arithmetic behind Phase 5.12. Its threshold-one statement by itself gives no control at threshold two or at growing thresholds. This strengthens the obstruction and supplies no independent recurrence lower bound.

## 1. Baseline and clocks

Base `36a18279ada6fe0114667e1ebcbf27cd1199ed89` includes the quantitative theorem and its independent audit (PRs #15 and #16). Phases 5.4 and 5.5 give the colored height budget, wave density and changing-source obstructions. Phase 5.9 separates large nearly smooth starts across bounded defect counts on the stacked PR #8 tree. Phases 5.10 and 5.11 treat repeated cells and varying run junctions. No stacked branch is needed to run this phase. [Phase 5.4](phase5.4-report.md) · [Phase 5.5](phase5.5-report.md) · [Phase 5.9 at the inspected revision](https://github.com/Polik9000/Collatz-conjecture/blob/806e30c632e6283e87bf56cddca094ec0d7278b2/docs/phase5.9-report.md) · [Phase 5.10](phase5.10-report.md) · [Phase 5.11](phase5.11-report.md) · [Phase 5.12](phase5.12-report.md) · [Audit](phase5.12-independent-audit.md)

Fix a positive integer $n$ and a finite prime pool $S$ before varying $N$. The shortcut trajectory halves even inputs and sends odd inputs to $(3x+1)/2$. At time zero or after an even input, a maximal run starting at $\mu=x_a$ is a wave when $k=v_2(\mu+1)\ge2$. During the run $x_{a+h}+1=(3/2)^h(\mu+1)$ through the first even output. Set $L=\log\mu$, $u=[\mu]_S=\prod_{p\in S}p^{v_p(\mu)}$, $b=\mu/u$, and $r=(\log b)/\sqrt L$. Here $\mu\ge3$ and logs are natural. Eligibility is $r\le1$. All sums below count starts $0\le a<N$ with full $k$, even at $a=N-1$. Only $x_0,\ldots,x_{N-1}$ must be distinct. Write $\ell=\log(3N)$.

## 2. A uniform bound for the weight below a threshold

**Theorem.** There is an effective $D=D(S,n)\ge1$ such that, simultaneously for every distinct prefix of length $N\ge2$ and real $t\ge1$,
$$
 G_N(t):=\sum_{a<N,\ r(x_a)\le t} k_a\ \le\ D t^2 N/\ell
$$
where the sum ranges over wave starts.

**Proof.** Write $z=\log N$. Total full weight is $O_n(N)$, since disjoint waves cover at most $N$ observed inputs and at most one crosses the endpoint. Its length is at most $\log_2(1+2^N n)$ by $T(x)\le2x$. Thus we may assume $z$ large and $1\le t\le\sqrt z/2$; all implied constants below are independent of $t$. Put
$$A=z^2/(4t^2),\qquad B=z^4.$$
Then $4t^2\le A\le z^2/4<B$. For $L>A$ with $r\le t$, we have $\log b\le t\sqrt L<L/2$. Phase 5.4 (2) with $\gamma=1/2$ therefore charges $\sum L\ll_{S,n}N$ on all these starts. Indeed color each by a prime contributing at least $L/(2s)$ in log height, where $s$ counts the odd primes in $S$. The common power on a return divides the positive intervening remainder $<3^d$ at distance $d$, and $x_j\le2^d x_i$ controls the height at the later endpoint. Gaps telescope for each color and the first visit costs at most $\log n+a\log2$. When $s=0$ the high region in question is empty.

* For $L\le A$, $b\le e^{t\sqrt A}=\sqrt N$. There are $O_S((1+A)^s)$ choices of $u$, by bounding its exponents separately. Distinctness allows each pair $(u,b)$ at most once and $k\ll1+A$. The weight is $O_S(\sqrt N(1+z^2)^{s+1})=O_S(N/z)$.
* For $A<L\le B$ and $k\log2\le t\sqrt L$, summing $k/L\le t/(\log2\sqrt A)=2t^2/(z\log2)$ against the charged heights costs $O_{S,n}(t^2N/z)$. For the other lengths in this band, $b<2^k$. Each fixed $(u,k)$ admits at most one positive such $b$ since $ub\equiv-1\pmod{2^k}$. Including all lengths and weighting by the largest gives $O_S((1+B)^{s+2})=O_S(N/z)$. The strict inequality excludes any endpoint ambiguity.
* For $L>B$, Phase 5.4 (4) gives $k\ll_S(1+\log b)\log(L+\log3)$. Thus $k/L\ll_S t\log L/\sqrt L\ll t\log z/z^2\ll t^2/z$ by monotonicity at large $L$. Summing against the same budget proves the claim.

The polynomial absorptions and the bounded-$N$ adjustment from the total weight bound are effective. Replacing $z$ by $\ell$ costs an absolute factor. The uniform range matters: merely allowing an unspecified constant for each $t$ would lose the rate in the next result. ∎

## 3. What a dynamically selected sample must pay

For **any** set of actual starts before $N$ of positive full mass $M$, define $Q=M\ell/N$. If $Q\ge2D$, take $t=\sqrt{Q/(2D)}$. At most $M/2$ of the sample weight has $r\le t$. At least half the weight therefore lies above this threshold, giving
$$
 \frac{1}{M}\sum_C k_a r(x_a)\ \ge\ \frac12\sqrt{\frac{Q}{2D}},
 \qquad
 \sum_C k_a\log b(x_a)\ \ge\ \frac{M Q}{4D}.
$$
The second bound uses $r^2\le\log b$ since $0\le\log b\le L$. Both inequalities hold on the same horizons as the measured mass. In particular **any bounded mean**, even one greater than one, combined with unbounded $Q$ along a subsequence contradicts §2. Such a mean need not imply eligible mass at cutoff one (take all ratios equal to two as a numerical example).

For the requested strict moment, put $J=\sum_C k_a r(x_a)$. Nonnegativity and $r>1$ on ineligible waves give $F_{S,n}(N)\ge M-J$. Hence $J\le(1-\delta)M$ and $Q\to\infty$ would contradict Phase 5.12 for fixed $S=S_P$, $\delta>0$. A weaker sufficient deficit is $(M-J)\ell/N$ unbounded above, allowing the fractional deficit to vanish. Even $\sum_C k_a(1-r)_+$ is a lower bound for eligible weight, so an unbounded normalized positive-part sum suffices. A bounded positive normalized lower constant alone can lie below the effective upper constant. None of these sufficient upper moment or lower deficit hypotheses is proved.

| Fixed dynamic rule | Full mass on a hypothetical divergent orbit | Moment on the same horizons |
|---|---|---|
| All wave starts | For every $0<c<2\log_3 2-1$, $M\ge W_N(*)\ge cN$ eventually, by Phase 5.4 | Weighted mean $\gg_{S,n,c}\sqrt\ell$, raw mean $M^{-1}\sum k\log b\gg_{S,n,c}\ell$ |
| Separate even and odd maximal wave lengths | At least one fixed parity class has $M\ge cN/2$ for infinitely many $N$, by finite pigeonhole | Same orders along that subsequence |
| Any fixed finite partition by neighboring run lengths, even-run lengths, aligned phases, profile waiting times or word remainders | Use predetermined bins including an overflow bin and a boundary class where a neighbor is absent. Some fixed cell in a partition of size $h$ has $M\ge cN/h$ on an unbounded subsequence | Same orders there, with constants allowed to depend on $h$ |
| A specified rare profile | No sufficient mass follows from a partition for a named cell. If its measured $Q$ tends to infinity, §3 applies even when $M/N\to0$ | Mean grows at least as $\sqrt Q$ |

For example, one explicit partition uses the parity of $k$, the indicator that the preceding even run has length one (a third value at time zero), and $a\bmod3$. It has at most 18 cells. Choosing a cell recurring with largest mass along a subsequence fixes the rule once for that source. No cofactor enters the choice. The universal bounds also cover arbitrary deterministic remainder predicates. They leave open how an independent source argument could *force* the incompatible moment and thereby exclude divergence. Increasing $P$ to absorb each finite prefix would instead change $D$ with the horizon.

## 4. What accumulates across anchors

Let $i_0<\cdots<i_m$ be wave times. Write $q_h$ for the odd count on $[i_h,i_{h+1})$ and $R_h$ for its local remainder. Each edge obeys $2^{i_{h+1}-i_h}x_{i_{h+1}}=3^{q_h}x_{i_h}+R_h$. Substitution gives
$$
 R_{i_0,i_m}=\sum_{h=0}^{m-1}2^{i_h-i_0}3^{\sum_{l>h}q_l}R_h .
$$
Here and below the sums of edge counts end at $m-1$. For three anchors this says $R_{ik}=3^{Q_k-Q_j}R_{ij}+2^{j-i}R_{jk}$. Thus the global source residues $-3^{-Q_i}R_{0,i}$ at primes $p\ge5$ differ by a unit times the local remainder. All-pairs divisibility at the minimum of the two depths is sufficient for class consistency: intersect with a deepest class at each prime. The given $n$ must still satisfy that class and realize the word. Adjacent comparisons alone at varying depths can miss a constraint across a shallower mark. Equal-depth lists need only consecutive comparisons by the cocycle. CRT combines the maximum powers across primes and retains the one source test. At 2 all starts are odd. At 3 no power survives after the first odd step. [Phase 5.12, §3](phase5.12-report.md)

For actual anchors with depths $e_{h,p}$ attained at least as prescribed, put $m_h=\prod_{p\ge5}p^{\min(e_{h,p},e_{h+1,p})}$ over the fixed pool. This **whole product** divides $0<R_h<3^{i_{h+1}-i_h}$. Therefore
$$
 \sum_{h=0}^{m-1}\log m_h < (i_m-i_0)\log3 .
$$
For $m\ge1$ equal-depth returns to a common modulus $U>1$ cost elapsed time $>m\log U/\log3$, in addition to the disjoint-run restriction $i_{h+1}-i_h\ge k_h+1$. These are simultaneous lower charges on the same intervals; adding the charges would double count. Neither gives a latest return time or a lower occupation. Valuations of the remainders give available divisibility, while membership of the source in the deepest class determines hits. Repeated shallow or deep hits cannot be counted as independent source-modulus factors.

**Finite positive trajectories with arbitrarily many prescribed deep hits.** Fix any $U>1$ coprime to 6 (including products of prime powers), and any number $m+1$ of desired hits. Set $d=\operatorname{ord}_U(9/8)$, the multiplicative order of $9\,8^{-1}$ modulo $U$. Choose $H=md+1$ and a positive $n$ with $8^H\mid n+5$ and $U\mid n$, possible by CRT. For the first $H$ cells the boundary values satisfy
$$
 z_i+5=9^i(n+5)/8^i,\qquad 0\le i\le H.
$$
For $i<H$, $z_i\equiv3\pmod8$, so two odd inputs and one even input give exactly $z_{i+1}=(9z_i+5)/8$. These are actual waves, with full length two. At every $i=jd$, $0\le j\le m$, we have $U\mid z_i$. Spacing is exactly $3d$ **between the indicated anchors**; other hits are allowed. The indicated full weight is $2(m+1)$ before $N=3md+1$, including a crossing wave. For fixed $U$ and increasing $m$ the source can change. Indeed $8^H\mid n+5$ forbids one positive $n$ for all $H$. This supplies actual finite hits at a common source within each construction, even at multiple primes, with no bound on the outside cofactor. Existence of infinitely many arbitrarily deep hits on one divergent positive orbit is unresolved here.

**A stronger finite-word obstruction.** Fix any positive realizer $n_0$ of a word of length $h$, extended if necessary to see the terminating even input of each selected wave. Fix a finite pool $S$ and any finite marks in this word. For each odd $p\in S$ take $E_p=1+\max_a v_p(x_a(n_0))$ at the marks (assume at least one mark). For every integer $j\ge0$, let
$$
 n_j=n_0+j\,2^h\prod_{p\in S,\ p>2} p^{E_p}.
$$
Through time $h$ the difference at time $a$ is $3^{Q_a}(n_j-n_0)/2^a$, by induction on the common word (even differences ensure matching parities for $a<h$). The marks retain **all exact** $S$-valuations and the same full lengths. Their values increase without bound, so $r(x_a(n_j))=\sqrt{L_a}-\log u_a/\sqrt{L_a}\to\infty$ simultaneously. This applies also to the repeated hits just constructed. Distinctness within a finite prefix, if required, is available for all sufficiently large lifts: coefficients $3^{Q_a}/2^a$ are different at different times by unique factorization, so each pair collides for at most one lift. Selecting all actual starts as marks defeats every nonempty parity-only subsample of the word at once. Finite parity, local remainders and compatible prime depths alone therefore give no upper moment uniform over realizers. This argument changes $n$ and supplies no infinite counterexample. In particular it cannot refute a source-dependent asymptotic theorem. The distinct-prefix inequalities in §§2–3 keep $n$ fixed.

## 5. Literature, adversarial checks and decision

| Result examined | Bearing on the weighted estimate |
|---|---|
| [Yu (1999), Theorem 1, (1.9)–(1.10)](https://bibliotekanauki.pl/articles/1390501.pdf) | Bounds the valuation of a nonzero product-minus-one at local units by a product of height factors times $\log B$. Phase 5.4 applies it to $\mu^2-1$ over the stated auxiliary field with one moving base $b$. We use that effective specialization in the high band. |
| [Yang, deposited TeX, Theorems 1.2, 6.1 and 6.2](https://zenodo.org/api/records/22554650/files/main.tex/content) | On a simple odd-state segment, visits to $s$ cosets of rank $r$ are at most $1+\lfloor A_N/(B+1)\rfloor+s^2 2^{16r+16}(2^B-1)$. On divergence, a fixed-pool outside part at most $N^{1/2-\epsilon}$ has $O(N/\log N)$ visits for $0<\epsilon<1/2$. The later small-pool theorem permits a pool selected after observation and counts full support. These are odd-state counts. |
| [Prime-power returns and multiplicative complexity, §§1–4, 7](https://rstation.ai/problems/collatz/papers/138) | Theorem 1 charges actual edge cost $V$ and gives $r+s^{1/(r+1)}(48V/\log3)^{r/(r+1)}$ visits. Corollary 4 treats outside-cofactor cutoffs. Theorem 7 bounds counts by a valuation tail plus an orbit count below a height cutoff. Common-numerator charging and fixed-pool escape have precedents. Weighting by a subsequent, potentially very long, odd run needs a separate estimate. |
| [Verger-Gaugry, Theorem 1.2(ii)–(iii)](https://engineering-journals.org/wp-content/uploads/2026/06/divergent-trajectories-in-the-3x-1-problem-and-a-s-units-equation.pdf) | On divergence from an odd source there are infinitely many waves. Bounded heights imply infinitude of the primes generated by the waves, a collection including shifted or subsequent states. Neither conclusion controls logarithmic prime contributions at the unshifted starts. |
| [Bugeaud–Evertse, Theorem 1.3](https://arxiv.org/pdf/1611.00485) | For a nondegenerate binary integer recurrence $u_j=a\alpha^j+b\beta^j$ with $ab\alpha\beta\ne0$, its fixed $S$-part is eventually at most $\lvert u_j\rvert^{1-c_1}$ effectively. Coefficients in general Collatz returns vary with the realized word. Application to an arbitrary succession of anchors would require extra hypotheses. |

The sparse clock of Phase 5.12 has infinitely many marked length-two starts and only $O(\log N)$ eligible weight. It fails the required mass condition even if all its eligible marks are used. Its labels do not obey positive-source transport. Conversely, §4's finite CRT examples obey every transition through the last marked wave, yet do not extend with the same positive source at every scale. Bounding the number of prime factors never bounds their log mass without sizes and multiplicities. No independence of valuations across visits, typical-source heuristic, or switch to a growing prime pool enters the proofs.

Relative to the repository the quantitative addition is the uniform distribution estimate and its inversion for an arbitrary full-weight sample, including vanishing-density samples. Phase 5.4 C already forces a positive clipped share with a power-sized cofactor on divergence; it does not supply this trade-off for every selected sample. No global priority claim is made. Neither divergent positive orbits nor nontrivial cycles are excluded. Eventual cycles do not have arbitrarily long distinct prefixes. Pause the fixed-prime lower-occupation route unless a separate infinite-source arithmetic constraint forces concentration. Further refinements to return separation, local profile lists or finite compatible words alone give no such mechanism.

## Verification

Run `PYTHONPATH=src python results/phase5.13/verify.py` and `PYTHONPATH=src python -m unittest discover -s tests`. The finite checks compare direct iteration to CRT anchors and valuation-preserving lifts, including the final crossing wave. Tests independently reconstruct the affine remainder from odd positions. The uniform estimates follow analytically from §2.
