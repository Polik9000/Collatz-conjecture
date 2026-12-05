# Phase 5.14 — Cofactors at both ends of a wave junction

**B — PROVED STRUCTURAL PROGRESS.** A heavy sample on a single distinct prefix has large normalized outside cofactors at **both** its original starts and its following odd-run starts, simultaneously on at least half the original wave weight. The new estimate measures the cofactor *after* the even gap with the length of the *preceding* wave. It includes a destination beyond the horizon. No upper bound contradicting this escape is established.

## Baseline and clocks

Base `089b13467524ba7edb3e6cd5869b97de41f7d29e` is the merge of PR #17. Phases 5.8 and 5.9 are absent from this main tree. Their reports and exact verifiers were inspected at the head of merged PR #11 on the still-open PR #8 stack. No code from that stack is required here. [Stacked reports](https://github.com/Polik9000/Collatz-conjecture/tree/835a66bb69fbf045cdcb8c9db61ac046337da571/docs)

| Phase | Established result used or checked | Limitation for concentration |
|---|---|---|
| [5.4](phase5.4-report.md) | Distinct-prefix colored height budget and eligible-weight upper bound. On divergence the clipped all-wave lower share is at least $c=2\log_3 2-1$. | The lower share applies to all waves. |
| 5.8 and 5.9 | For fixed positive sources the aligned defect count grows faster than $\log J$. For fixed defect budget and pool, two sufficiently large nearby endpoints in the sense of that budget cannot both be nearly smooth. | A lower count of defects gives no lower weight of captured waves. |
| [5.10](phase5.10-report.md) | In long repeated equal-wave cells few starts qualify, uniformly over positive finite realizers. | The sources attaining arbitrarily long initial examples vary. |
| [5.11](phase5.11-report.md) | Forward separation after an eligible start in the clock of parity runs, including singletons. | No upper waiting time. The weight of the run *entering* a small-cofactor destination is a different quantity. |
| [5.12](phase5.12-report.md) | Full eligible weight $O_{S,n}(N/\log(3N))$ and count $O_{S,n}(N/\log^2(3N))$ on distinct prefixes. | Finite residue compatibility does not force recurrence. |
| [5.13](phase5.13-report.md) | Effective distribution estimate uniform in threshold at the original start, with full weights. | A partition by neighboring run lengths still only measures the cofactor at the original start. |

Fix $n\ge1$ and a finite set of primes $S$. Use $x_0=n$, $T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd inputs. Here $N$ is the **length of one prefix**. Distinctness means $x_0,\ldots,x_{N-1}$ are pairwise distinct. A wave starts at $a=0$ or after an even input, at $\mu=x_a$ with $k=v_2(\mu+1)\ge2$. Each start $a<N$ gets its full $k$, including at $N-1$. Write $b_S(x)=x/[x]_S$ and $r_S(x)=\log b_S(x)/\sqrt{\log x}$ for $x>1$. All logs are natural.

After the $k$ odd inputs let $g$ count the maximal ensuing even inputs. Write $d=a+k+g$ and $\nu_a=x_d$. This is the first subsequent odd input. It can start a singleton, or equal 1. Only for evaluating this auxiliary endpoint put $r_S(1)=0$, equivalently test $\log b_S(1)\le t\sqrt{\log 1}$. A divergent orbit never needs this convention. The family $C_N$, its mass $M_N=\sum_{a\in C_N}k_a$, and $Q_N=M_N\log(3N)/N$ are exactly those of Phase 5.13.

## The joint distribution theorem

There is an effective $D^*=D^*(S,n)\ge1$ such that for every distinct prefix $N\ge2$ and every real $t\ge1$,
$$
 \sum_{a<N} k_a\,\mathbf1\{\min(r_S(x_a),r_S(\nu_a))\le t\}
 \le D^* t^2 N/\log(3N).
 \tag{1}
$$
Sums over $a$ run over actual wave starts. For every choice of $C_N$ with $Q_N\ge2D^*$, at least $M_N/2$ weight has **both** ratios strictly larger than $\sqrt{Q_N/(2D^*)}$. In particular the $k_a$-weighted mean of the minimum is at least $\frac12\sqrt{Q_N/(2D^*)}$. The start-only inequality of Phase 5.13 still holds with its original constant.

### Proof of the incoming-weight estimate

It suffices to bound the sum selected by $r_S(\nu_a)\le t$, since adding the start-only theorem gives (1). We give the endpoint and gap estimates explicitly.

**Clock.** Write $\mu+1=2^k w$ with $w$ odd. Iteration through the first even value gives
$$
 2^g\nu+1=3^k w. \tag{2}
$$
In particular $g\ge1$, $3\nmid\nu$, and $k\le v_3(2^g\nu+1)$, with possible strict inequality. Put $H=4(N+\lceil\log_2(n+1)\rceil+1)$. Since $x_i\le2^i n$, $k\le N+\lceil\log_2(n+1)\rceil$, and $g\le\log_2 x_{a+k}\le a+k+\log_2 n$. Thus $d<H$ and $H=O_n(N)$. The even gaps are disjoint, as are the original odd runs, hence $\sum g\le H$ and $\sum k\le H$. Destination times strictly increase. Only the last one can reach or exceed $N$, because the next original wave cannot start before the previous wave's destination. Each destination value therefore occurs at most twice. No distinctness after $N$ is used.

**Two charges.** At a destination put $L=\log\nu$, $u=[\nu]_S$, $b=\nu/u$. The sum of $L$ over destinations with $u\ge\nu^{1/2}$ and $\nu>1$ is $O_{S,n}(N)$. Indeed one of the $s=|S\setminus\{2\}|$ odd primes contributes a power at least $\nu^{1/(2s)}$. Color by one such prime. Between two successive destinations of a color separated by $h$ steps, the smaller of the two prime powers divides the positive affine remainder $R<3^h$ (the earlier input is odd). Since the earlier state is at least the later state times $2^{-h}$, the later log height is at most $h(\log2+2s\log3)$. Charge the first visit by $\log n+d\log2$ and telescope to $H$ within each color. This also covers singleton odd destinations. For $s=0$ the selected set is empty.

Secondly, uniformly over the observed edges,
$$
 k\ll_S (1+\log b)\log(2+g+L)\ll_{S,n}(1+\log b)\log(3N). \tag{3}
$$
Apply the rational-unit specialization of Yu's Theorem 1 used in Phase 5.11 §3 at $p=3$, to $(2^g\nu)^2-1$. Its valuation dominates that in (2). The active bases are 2, the primes in $u$, and $b$ if greater than one. They are all 3-adic units, with at most one moving height $\log b$. Neither 2 nor 3 occurs in $u$. Exponents are $2g,2v_p(\nu),2$ where applicable, bounded by a constant times $2+g+L$. The product before subtraction is strictly greater than one even for $\nu=1$. The fixed field $\mathbb Q(i)$ is admissible at 3 as in Phase 5.11. The finite set of possible fixed bases gives an effective constant. Finally $L\le\log n+H\log2$ and $g<H$.

**Counting.** Write $z=\log N$. For large $N$ it suffices to consider $1\le t\le\sqrt z/2$ by the total mass bound. Set $A=z^2/(4t^2)$ and $B=z^4$. On the selected edges $\log b\le t\sqrt L$. For $L>A$ we have $L>4t^2$, hence $u>\nu^{1/2}$ and the height charge applies.

* For $L\le A$, $b\le\sqrt N$, and the exponent vector for $u$ has $O_S((1+A)^s)$ possibilities. Each pair $(u,b)$ occurs at most twice. By (3) each incoming weight is $O_{S,n}((1+z)z)$. The total is $O_{S,n}(N/z)$.
* For $A<L\le B$, edges with $k\log3\le t\sqrt L$ cost $O(t^2/z)$ per unit of charged log height. Among the rest, first sum edges with $g>zk$. Their total $k$ is at most $H/z$ by disjointness. On the remaining edges, $g\le zk$ and $b<3^k$. For each **fixed triple** $(u,g,k)$, (2) forces $b\equiv-(2^gu)^{-1}\pmod{3^k}$. Thus at most one positive $b<3^k$ is possible, and it contributes at most twice. There are $O_S((1+B)^s)$ possible $u$. By (3), $k\ll_{S,n}(1+t\sqrt B)z=O_{S,n}(z^4)$ for $z$ large, so $g=O_{S,n}(z^5)$. Counting triples and weighting by the largest $k$ costs a fixed polynomial in $z$, hence $O_{S,n}(N/z)$. Omitting $g$ from the triple would give an invalid uniqueness argument.
* For $L>B$, (3) gives $k/L\ll_{S,n}tz/\sqrt L\le O_{S,n}(t/z)$. Sum against the height charge.

All polynomial absorptions are effective since the degrees and coefficients are bounded in terms of fixed parameters. For bounded $N$ use $\sum k\le H$ and enlarge the constant. Replacing $z$ by $\log(3N)$ changes only absolute factors. This proves the incoming estimate, including the empty pool and the final crossing. The union bound proves (1); inserting $t=\sqrt{Q_N/(2D^*)}$ then proves the assertion for the original sample, including nonnested choices. Empty samples carry zero weight and require no mean. ∎

**Conditional consequence.** On any fixed divergent positive orbit every prefix is distinct. For the all-wave sample, Phase 5.4 gives $M_N\ge c'N$ eventually for every $0<c'<c$. Consequently a positive fraction of total wave weight simultaneously has both ratios $\gg_{S,n,c'}\sqrt{\log(3N)}$ at every sufficiently large horizon. More generally (1) gives a small-endpoint fraction at most $D^*t^2/Q_N$ in any positive-mass sample. This is a joint statement even when most next odd runs are singletons. Applying 5.13 twice would weight the second start by its own length and would omit singletons. The union bound itself requires no statistical independence.

## Five routes and counterexamples

**A. Cross-horizon coupling.** For nested start lists, earlier full weights persist exactly, even across a horizon cutting a wave. An added start can lower a mean. For $n=27$, the waves at times 0 and 3 have values 27 and 31 and lengths 2 and 5. From $N=2$ to $N=4$ the mean falls for $S=\{31\}$ and rises for $S=\{3\}$. A numerical countermodel isolates the limit issue: place length-two marks at $3(j-1)$ and assign ratios $\sqrt{\log(3j)}$, $j\ge1$. This single nested list has linear weight and satisfies the threshold bound at every horizon. Indeed if $t^2\ge\log(3N)/2$ use total weight $O(N)$; otherwise at most $e^{t^2}/3\le\sqrt{3N}/3$ marks qualify. Persistence and the simultaneous prefix inequalities alone permit escape. These labels only test those numerical implications.

**B. Temporal correlations.** Equation (2) couples an outgoing ternary depth to the preceding binary run. This gives (1). Depth need not be equal to $k$ ($11\to13$ across lengths $2,1$ has $2\cdot13+1=27$). Also $31$ has destination $121$, a singleton, before the next wave at 91. For $S=\{31\}$ its first endpoint has zero ratio while the destination has positive ratio; $S=\{11\}$ reverses the two. Neither a fixed direction of change nor replacing the destination with the next wave is justified.

**C. Adaptive pools.** Conditional on a divergent source and any common sequence of samples with $Q_N\to\infty$, let $P_j$ be the first $j$ primes. Let $f_{N,j}$ be the original weight fraction with both endpoints supported on $P_j$. For each fixed $j$, (1) at $t=1$ gives $f_{N,j}\to0$. For every fixed $N$ with $M_N>0$, finite factorization gives $f_{N,j}=1$ eventually in $j$. Thus the two iterated limits are exactly 0 and 1 in the respective orders. An adaptive finite pool can cover every observed endpoint by accumulating their supports; the infinite pool of all primes covers every integer. Neither operation supplies a fixed finite witness. No uniformity in $S$ enters (1). Earlier deterministic diagonal upper bounds and the obstruction for fixed distributions appear in [Phase 5.5 §4](phase5.5-report.md).

**D. Dynamical recurrence.** Substantial simultaneous escape is consistent with the exact local junction. For every fixed $k\ge2$, choose a positive odd $w_0$ with $3^kw_0\equiv3\pmod4$. With $w=w_0$ the endpoints are $2^kw-1,(3^kw-1)/2$ and $g=1$. For any fixed $S$, vary $w$ by nonnegative multiples of $4\prod_{p\in S,\,p>2}p^{E_p}$ where $E_p$ exceeds both initial endpoint depths. This preserves $g,k$ and all exact endpoint depths in $S$ while both ratios tend to infinity. The two endpoints are odd, so 2 imposes no extra condition. This refutes a source-uniform upper bound from this local shape, even joint with the depths at both ends. It varies the initial source. In the fixed-source problem, the original source congruences from Phase 5.12 and the multi-anchor cocycle from Phase 5.13 still have to hold at every horizon. None of the observed congruences forces an upper cofactor moment along an infinite orbit.

**E. Reversing the moment.** The new structural restriction is on the *minimum* at two positions with the same original full weight. A mean at one position alone does not imply it, even if an unweighted count at the other position is small. A single destination can carry a large incoming length. Inequality (2), disjoint even-gap time and the ternary congruence count are what control that length. Even two large cofactors obey the exact size bound $r_S(x)\le\sqrt{\log x}$. A lower bound of order $\sqrt{\log N}$ is compatible with the elementary $\log x=O_n(N)$ at both endpoints. No incompatible invariant or exclusion of divergent or periodic orbits follows.

## Literature and verification

Terras's stopping-time density theorem and Tao's Theorems 1.3 and 1.6 concern averages over initial integers. The 2-adic shift conjugacy of Bernstein and Lagarias explains parity realization; it yields no prime-part recurrence on each fixed positive integer. No law of independent valuations on a deterministic orbit is used. [Terras (1976)](https://doi.org/10.4064/aa-30-3-241-252) · [Bernstein–Lagarias (1996)](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/3x-1-conjugacy-map/6975BB4A8C46CF6842217043AAF9EC13) · [Tao (2022)](https://doi.org/10.1017/fmp.2022.8)

Verger-Gaugry's Theorem 1.2 studies wave-associated primes. Corollary 6 in the prime-power returns manuscript counts rank and prime-union growth for successors of Syracuse exponent-one steps *inside* ascending runs; Theorem 7 counts odd states under a cofactor cutoff. Here the cofactor belongs to the first odd state *after* the wave and its even gap. Yu supplies the valuation estimate, and 5.12–5.13 supply the height splitting strategy. The incoming-weight bound and its joint consequence are additions to the repository. The literature search did not establish global priority. [Verger-Gaugry](https://doi.org/10.66833/UDT-2026-0001) · [Prime-power returns, §§4, 7](https://rstation.ai/problems/collatz/papers/138) · [Yu (1999), Theorem 1](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf)

Run `PYTHONPATH=src python results/phase5.14/verify.py` and `PYTHONPATH=src python -m unittest discover -s tests`. The finite checks cover 1,008 distinct prefixes, 1,422 wave observations across those prefixes, and 120 complete ternary congruence cells. Regression tests also compare the grouped formula with a direct scan of both maximal runs from 2,048 starts. These are exact checks of identities, gap clocks, multiplicities and edge cases. They do not test the asymptotic constants or simulate a divergent orbit.

**Phase 5.15.** Look for an independent *upper* bound on the weighted minimum at the same two endpoints, or a mechanism proving that repeated simultaneous escape costs more elapsed time than the orbit has. A concrete test is to track the odd quotient $w=(\mu+1)/2^k=(2^g\nu+1)/3^k$ across consecutive junctions and ask whether large unshifted cofactors force a net decrease in a specified nonnegative height over many edges. The local lifts above rule out an argument relying only on one edge and its fixed valuations. A telescoping cost, its sign and a heavy common sample would all need proof. Further lower escape estimates alone would leave the obstruction intact.
