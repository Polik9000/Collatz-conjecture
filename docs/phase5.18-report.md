# Phase 5.18 — Residual-level excess and dynamical control

**Outcome B.** On a hypothetical divergent positive orbit, *every* fixed finite prime pool leaves a positive normalized excess even at the critical level $\log(3N)$. We give an explicit pool-dependent margin. A second estimate shows that a large excursion in parity level forces excess on that same prefix. Both estimates go in the lower direction. We obtain no strict upper budget and exclude neither divergence nor nontrivial cycles.

## 1. Baseline, clocks and inherited proofs

PR #21 merged Phase 5.17 into main at `59e05af5b2f752ed8354a33aa58ad1871b7ca3e3`. Fix an integer $n\ge1$, set $x_0=n$, halve even inputs and send odd inputs to $(3x+1)/2$. With $q_t$ counting odd inputs strictly before $t$, set $L_t=\log n+q_t\log3-t\log2$. All logs are natural unless a base is given. Fix a finite prime pool $S$, possibly empty, and put $a(x)=\prod_{p\in S}p^{v_p(x)}$, $s(x)=\log a(x)$, $b(x)=x/a(x)$ and $A_t=L_t-s(x_t)$.

Index **all** maximal odd runs from $t_0=v_2(n)$. At $t_i$ write $x=x_{t_i}=2^kw-1$, $k=k_i=v_2(x+1)$, $w$ odd. Then $3^kw-1=2^gy$ with $g=g_i\ge1$, $y=x_{t_{i+1}}$ odd, $t_{i+1}=t_i+k+g$. Indeed during the odd run $x+1$ is multiplied by $3/2$ each step. For integer $N\ge2$ write $z=\log(3N)$, $I=\{i:t_i<N,\ k_i\ge2\}$, $M=\sum_I k$, $J_i=\min(A_{t_i},A_{t_{i+1}})$ and $P=\sum_I kJ_i$. A cut inside either run retains the full incoming length and the next odd start, even at or beyond $N$ and even when it begins a singleton. An initial even preamble has no incoming edge. Empty sums vanish. The inherited clock $H=4(N+\lceil\log_2(n+1)\rceil+1)$ bounds all observed destinations, $M$ and the sum of the gaps.

The following dependencies distinguish fixed-source theorems from the additional assumption that the source diverges. Nonrepetition throughout an infinite positive orbit is equivalent to escape to infinity, by determinism and finiteness of bounded sets.

| Source | Proof input and scope |
|---|---|
| [5.12 §2–3](phase5.12-report.md) | On distinct inputs the eligible departure count and full mass are respectively $O_{n,S}(N/z^2)$ and $O_{n,S}(N/z)$. Colored log-height charging uses a common power dividing a positive word remainder. A binary class bounds the number of small outside cofactors. Compatible residues at several anchors still require the same integer source. |
| [5.13 §2–3](phase5.13-report.md) | Splitting the height ranges at $(\log N)^2/(4t^2)$ and $(\log N)^4$ gives a departure mass bound $D t^2N/z$ uniform in $t\ge1$ for $\log b/\sqrt{\log x}\le t$. |
| [5.14, joint distribution proof](phase5.14-report.md) | At the destination, $2^gy+1=3^kw$ permits the corresponding ternary count for fixed $(a(y),g,k)$. Long gaps cost clock time. The union over orientations gives $D^*(S,n)t^2N/z$ for the minimum of the two ratios, with ratio zero at 1. The proof gives a common effective $B=B(n,S)\ge1$ such that $k\le Bz(1+\log b(v))$ at **each** end $v$ (departure from 5.12). |
| [5.15 §§3–4](phase5.15-report.md) | Nonrepetition makes the fixed-step forward map injective on the orbit. Counting binary words with many odd inputs and bounding images of the others gives $F(X)\le3(2X)^\alpha$ states of height at most $X\ge1$. With $r=3/5$, $\alpha=\max(H_2(r),r\log_2 3,\log_2(3/2))<1$, $H_2(r)=-r\log_2r-(1-r)\log_2(1-r)$. Dyadic summation of reciprocals gives $0\le\log x_t-L_t\le U=2^\alpha/(1-2^{\alpha-1})$. Thus $A_t\le\log b(x_t)\le A_t+U$, $J_i\ge-U$, and $0\le E-P\le UM$ for $E=\sum k\min(\log b(x),\log b(y))$. |
| [5.16 §§1–3](phase5.16-report.md) | For sublogarithmic ceilings $2\le K_N=o(z)$ the capped sum saturates for every fixed coefficient $0<\lambda<1/\alpha$. On an interval of elapsed length $h$, the number of distinct odd endpoint times with $s>u$ is at most $B_h(u)=s_0+s_0^2 h\log3/u$, $s_0=|S\setminus\{2\}|$. For successive hits of one color, their smaller power divides a positive affine remainder $<3^h$ at separation $h$. Sum disjoint separations per color. This also proves the local interval version, allowing a first hit per color. |
| [5.17 §3](phase5.17-report.md) | Fix $\delta\ge0$, $0<\lambda<1+\delta\log2$. The full weight at $k\ge\delta z$, $J_i\le\lambda z$ is $O_{n,S,\delta,\lambda}(N^{1-\kappa})$, with $\kappa=\min(1,1-\lambda+\delta\log2)/(8(s_0+2))$. The arrival-only threshold replaces 2 by 3. The proof charges high smooth heights, then counts low outside cofactors in binary or ternary classes. This controls a lower tail on every nonrepeating orbit. |

On divergence [5.4 §2](phase5.4-report.md) gives $\liminf M/N\ge c=2\log_3 2-1$. Fix $0<c'<c$ and the effective witness $D^*(S,n)\ge1$. Testing the joint bound at $t^2=Mz/(2D^*N)$ leaves at least half the mass above $t$ eventually. Each squared ratio is bounded by the log outside cofactor. Thus $\liminf P/(Nz)\ge C=(c')^2/(4D^*)$. Phase 5.17 strengthens this to $\liminf P/(Nz)\ge\liminf M/N$. These are proved implications. No computation in this phase supplies a nonrepeating orbit.

## 2. A positive excess at the critical cap

For $h=\lambda z$, define $R(\lambda)=\sum_I k(J_i-h)_+$ and $D(\lambda)=\sum_I k(h-J_i)_+$. For all positive sources and all real caps,
$$P=\lambda z M+R(\lambda)-D(\lambda).$$
On one nonrepeating positive orbit, $D(\lambda)=o(Nz)$ for fixed $0<\lambda<1$ by 5.17 and $J_i\ge-U$. This extends to $\lambda=1$: $D(1)\le D(\lambda)+(1-\lambda)zM$. Take limsup after division by $Nz$, use $M\le H$, then let $\lambda\uparrow1$. This argument establishes no power saving at equality.

**Theorem 1.** Fix the positive nonrepeating source and finite $S$ before varying $N$. Put
$$u=(1/\alpha-1)/4,\qquad
\delta=\frac{cu}{64(1+s_0^2)\log3},\qquad
\epsilon=\min(u,\delta\log2/2).$$
For all sufficiently large $N$ (depending on $n,S$), the weight with $J_i\le(1+\epsilon)z$ is at most $cN/4$. Consequently on divergence
$$\liminf \frac{R(1)}{Nz}\ge\frac{3c\epsilon}{4},\qquad
\liminf \frac{P}{Nz}\ge\liminf\frac{M}{N}+\frac{3c\epsilon}{4}>C.$$

**Proof.** On $k\ge\delta z$ the selected weight is $o(N)$ by 5.17, since $1+\epsilon<1+\delta\log2$. Among shorter waves select an endpoint attaining the low minimum. If its $s\le uz$, its actual value is at most $X=e^U(3N)^{1+\epsilon+u}$. Each distinct endpoint time touches at most two edges, each of weight below $\delta z$. By the sparse-orbit bound this costs at most $2\delta z\,3(2X)^\alpha=o(N)$ since $\alpha(1+\epsilon+u)<1$. This use of distinctness includes the terminal endpoint. Otherwise its $s>uz$, so incident short weight is at most $2\delta z B_H(uz)$. Divided by $N$ its limsup is at most $8\delta s_0^2\log3/u\le c/8$, using $H/N\to4$. The slack gives the asserted eventual $c/4$, also when $s_0=0$. Each remaining unit of wave weight contributes at least $\epsilon z$ to $R(1)$. Now use $\liminf M/N\ge c$ and $D(1)=o(Nz)$. Finally $C\le(c')^2/4<c$. All incidence charges use the incoming wave's own length. ∎

## 3. Evolution, heights and the cost of an excursion

On an even input $\Delta L=-\log2$ and $\Delta s=-\mathbf1_{2\in S}\log2$, so $\Delta A=-(1-\mathbf1_{2\in S})\log2$. On an odd input
$$\Delta A=\log(3/2)+s(x)-s(3x+1)+\mathbf1_{2\in S}\log2.$$
At 2 the output depth is $v_2(3x+1)-1$. At 3 it is zero, and subsequent even halvings preserve that property. At $p\ge5$, positive input depth implies output depth zero. For $e\ge1$ the output depth is at least $e$ exactly when $x\equiv-3^{-1}\pmod {p^e}$, and exact depth excludes the next class. Cancellation between the two units in $3x+1$ can reach arbitrary depth. At a full junction $2^{k+g}y=3^kx+(3^k-2^k)$, unequal depths of the two summands give their minimum, while equal depths require testing the sum. Thus large $A$ implies a large actual outside cofactor but prescribes no finite future parity word uniformly over sources (§5).

**Theorem 2.** Fix $n$ positive with nonrepeating orbit, a finite $S$ and $\lambda\ge0$. For every integer $N\ge2$, let $V=\max_{0\le t\le N} L_t$. Then
$$V\ll_{n,S,\lambda} z^2+\sqrt{zR(\lambda)}.$$
In particular $R(\lambda)=O(Nz)$ along any sequence of horizons implies $\max_{t\le N}\log x_t=O_{n,S,\lambda}(\sqrt N\,z)$ there, with the implied constant also depending on the assumed upper bound. The same implication holds if $P/(Nz)$ is bounded above, since $R(\lambda)\le P+UM$ for nonnegative caps. The theorem constrains a peak anywhere up to and including $N$ while retaining the usual look-ahead for edge levels.

**Proof.** Write $l=\log(3/2)$ and $r_i=(J_i-\lambda z)_+$. The two endpoint length bounds and the height correction imply
$$r_i\ge k/(Bz)-1-U-\lambda z. \tag{1}$$
In particular any observed $k\ge2Bz(1+U+\lambda z)$ contributes at least $k^2/(2Bz)$ to $R$. Below, constants in $\gg,\ll$ may depend only on $n,S,\lambda$ and the effective $B$. We may take $V$ larger than a sufficiently large multiple of $z^2$ and $\log(n+1)$, since the complementary case is covered by the first term of the conclusion.

At a time attaining $V$, any initial even preamble only decreases $L$. Otherwise the most recent run start at or before that time has level $V'\ge V-kl$ since even inputs decrease $L$. If $V'<V/2$, the run has $k>V/(2l)$ and starts strictly before $N$. Equation (1) proves the claim. Otherwise choose this start $t_b$ with $V'\ge V/2$. (If it is exactly $N$, no edge departing there is needed.) Let $a<b$ be the last run start with $L_{t_a}\le V'/2$ before $b$; the initial start qualifies since $L_{t_0}\le\log n$. If the next start has level above $3V'/4$, then $k_a l>V'/4$, giving the same single-wave conclusion. In the remaining case use the complete block from $t_{a+1}$ to $t_b$. All its endpoint levels exceed $V'/2$ and its net rise is at least $V'/4$. Its duration $h\ge V'/(4l)$, since no step gains more than $l$.

Write $q$ for the block odd count. Positive drift gives $q>h\log_3 2$. Each singleton has its own following even input, so the mass of nonsingletons in the block is at least $2q-h>ch$. If at least $ch/2$ of weight has both depths $s\le V'/4$, then $J_i>V'/4$ there and $R\gg h V'$. Otherwise edges incident to a deeper time have mass $W\ge ch/2$. Their number is at most $2B_h(V'/4)\ll_S h/V'$ using $h\ge V'/(4l)$ and counting both possible incidences. This case is empty if $s_0=0$. Cauchy's inequality gives $\sum_{\rm incident} k^2\gg_S W V'$ (use $W\ge ch/2$). Multiplying (1) by $k$ and summing gives $R\ge d WV'/z-(1+U+\lambda z)W$ for a fixed $d=d(n,S)>0$. For $V'$ sufficiently large compared with $z^2$ the error is at most half that term. Thus $R\gg hV'/z\gg V^2/z$. All block edges counted here have departure before $N$. No small-weight conclusion was drawn from the number of deep times. Adding $U$ bounds the actual peak. ∎

## 4. Blocks, pool choice and the three length ranges

For any positive orbit, finite consecutive block $[a,b)$ of all runs and prescribed nonnegative weights $m_i$, put $W=\sum m_i$, $W_{>i}=\sum_{i<h<b}m_h$, $d_i=k_i\log(3/2)-g_i\log2$ and $s_i=s(x_{t_i})$. Substituting $L_{t_{i+1}}=L_{t_i}+d_i$ into the endpoint minimum and exchanging finite sums gives exactly
$$\sum_{a\le i<b}m_i J_i=W L_{t_a}+\sum W_{>i}d_i-\sum m_i\max(s_i,s_{i+1}-d_i).$$
The last drift has suffix weight zero; its destination still enters the maximum. Use $m_i=k_i\mathbf1_{k_i\ge2}$ or its restriction to a prescribed length range. Singleton drifts remain in the suffix sum. Summation by parts transfers differences of weights to interior levels with unrestricted sign. Theorem 2 uses a block selected by raw height and the original incoming weights. Dividing its edges according to realized depths is an inequality on that block, not a choice of weights asserted to control all blocks. The growing entry level in §5 and the centered quadratic drift of [5.16 §4](phase5.16-report.md) defeat a source-uniform upper estimate from this identity.

For fixed $S\subseteq S'$, $J_i$, $P$ and $R$ decrease weakly. The endpoint attaining the minimum may change. The 5.14 distribution can use a nondecreasing witness $D^*$ under inclusion (a bound for a larger pool also works for a smaller one). Increasing a witness decreases the target $C$. There is no quantitative guarantee that the decrease of $P$ beats the new threshold. Theorem 1 applies even to a pool chosen with knowledge of the entire given orbit, **provided it is one finite set for all horizons**. Its margin can shrink with the number of primes. Factoring every observed endpoint and using their union at each horizon makes $A_t=L_t-\log x_t\le0$ there, but changes the quantifier; neither $B,D^*$ nor the cutoff and exponent are uniform for growing pools.

Fix $\delta,\epsilon$ from Theorem 1, any constant $K>\delta$, and denote the mass on a row by $W$. Every row has $0\le W\le H$ and moment $\lambda zW+R_{\rm row}(\lambda)-D_{\rm row}(\lambda)$. No row individually has a proved positive limiting weight. The following bounds explain what is known without assuming bounded excess.

| Full length | Weight at low levels | Contribution and remaining issue |
|---|---|---|
| $2\le k<\delta z$ | At $J\le(1+\epsilon)z$, weight $\le 2\delta zB_H(uz)+o(N)$. Sublogarithmic subranges separately satisfy 5.16 saturation. | The low subset has absolute moment at most $((1+\epsilon)z+U)$ times this weight. No bound of order $Nz$ for its high-level complement follows. |
| $\delta z\le k\le Kz$ | At the same level the weight is $O(N^{1-\kappa})$ by 5.17. | The low subset has absolute moment $o(Nz)$. The rest may carry linear weight and its positive excess still requires an upper estimate. |
| $k>Kz$ | The same low-level bound applies. Also at $k\ge 2Bz(1+U+\lambda z)$, (1) gives $\sum k^2\le 2BzR(\lambda)$ on those edges. | A bound on $R$ would constrain very long waves. For example above a ceiling $T\ge2Bz(1+U+\lambda z)$ their mass is at most $2BzR(\lambda)/T$. The inequality runs from a moment to a length budget; disjoint gaps only give $\sum g\le H$. |

Even if the very long waves are few, their full length can dominate. A valid general upper estimate at nonnegative caps is $R(\lambda)\le M(\log n+N\log(3/2)-\lambda z)_+$, using just the departure level. This allows order $N^2$ for a fixed source. Counting actual small states or exceptional times from above does not upper-bound the complementary high-state moment.

## 5. Finite adversarial construction for any fixed pool

Any prescribed finite parity word of length $m$ has a positive representative $n_0$ modulo $2^m$: induction lifts a word by one bit since adding $2^m$ changes its time-$m$ output by the odd number $3^{q_m}$. Fix such a representative, its states $x_t$ through $t=m$ and the pool $S$. For $e_p=1+\max_{0\le t\le m}v_p(x_t)$ use
$$D=2^m\prod_{p\in S}p^{e_p},\qquad n_j=n_0+jD\quad(j\ge1).$$
Word transport gives $x_t(n_j)-x_t(n_0)=3^{q_t}jD/2^t$ exactly. This is divisible by every $p^{e_p}$, including 2 if present. All pool valuations therefore stay **exactly** as at the representative, at every time including the last. This common multiple implements simultaneous congruences without assuming independent residues at successive times. Every adjusted level and every fully specified edge minimum increases by precisely $\log(n_j/n_0)$. Thus all times can simultaneously exceed any prescribed finite residual threshold, with exactly the given future bits.

Take the word $(1^k0)^2 10$, $k\ge2$, $N=2k+2$. Both wave edges have $g=1$, $M=2k=N-2$, and the destination at $N$ starts a singleton. For each of the two ends of each edge the preceding formula fixes its valuation, and the common shift commutes with the minimum. At horizon 2 only the first departure is indexed with full weight $k$. Taking $k$ large makes both lengths exceed any fixed multiple of $\log(3N)$; for each such $k$ choose the lift so both $J_i$ exceed any desired multiple of $z$. The low-level weight is then zero at that horizon, consistent with the direction of 5.17. All moment and excess can lie on very long waves. No fixed positive source can realize these initial words for unbounded $k$, since $v_2(n+1)$ is fixed. These constructions disprove source-uniform finite-word bounds based on shape and depths. They neither contradict the fixed-source asymptotic theorems nor show that all uses of exact dynamics must fail.

## What would be needed to finish the argument?

For any fixed $0<\lambda\le1$, the exact remaining condition for the proposed strict budget is the existence, on the given hypothetical divergent source, of **one** finite $S$, one admissible $c'$ and a margin $\xi>0$ such that eventually
$$\frac{R(\lambda)}{Nz}\le C(S,n,c')-\xi-\lambda\frac MN.$$
Necessity and sufficiency follow from $D(\lambda)=o(Nz)$, reducing the strict margin if necessary. At $\lambda=1$ the right side is already negative eventually. Moving the cap down cannot repair the coefficient: Theorem 1 and the exact decomposition imply for every fixed $0<\lambda\le1$
$$\liminf R(\lambda)/(Nz)\ \ge\ (1-\lambda)\liminf M/N+3c\epsilon/4.$$
Indeed subtract $\lambda M/N$ using the two deficit estimates at 1 and $\lambda$. Thus the missing ingredient must be an **independent fixed-source dynamical restriction** incompatible with the measured lower-tail or excess budget. Merely making an error $o(Nz)$ leaves the coefficient of $M/N$ in place.

One smaller sufficient contradiction test exposed by this phase would be a fixed pool with $\liminf R(1)/(Nz)<3c\epsilon(S)/4$ on every putative divergent source. Even a subsequence would suffice against Theorem 1. This test would exclude divergence directly; it would not, as a numerical upper estimate by itself, put $P/(Nz)$ below $C$. The excursion theorem gives a necessary height restriction for a bounded tail, not an upper estimate on the tail from small peaks. Neither the distribution of low states, the count of long waves, nor the exact finite lifts establish the missing restriction. **Decisive answer:** no sufficient upper control is established here. An impossibility theorem about all fixed-source arguments using the Collatz dynamics would be a much stronger claim.

## 6. Literature and finite verification

Run and gap coordinates occur in the cycle analysis of Simons and de Weger, §2.1. The endpoint length input here uses the repository's binary and ternary specializations of Yu's valuation bound. Finite word lifting agrees with the parity encoding in Bernstein and Lagarias. These are targeted comparisons; this is not a comprehensive literature review and no priority claim is made. [Simons and de Weger (2005)](https://doi.org/10.4064/aa117-1-3) · [Yu (1999)](https://doi.org/10.4064/aa-89-4-337-378) · [Bernstein and Lagarias (1996)](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/3x-1-conjugacy-map/6975BB4A8C46CF6842217043AAF9EC13)

From the repository root, set `export PYTHONPATH=src` and run with assertions enabled.

| Command | Observed result |
|---|---|
| `python results/phase5.18/verify.py` | 1,920 source/horizon/pool combinations, both translated-level ascent cases and eight two-wave lifts passed. |
| `python results/phase5.17/verify.py` | Endpoint incidence, capture, residue cells and exact CRT families passed. |
| `python results/phase5.16/verify.py` | Block products, return gaps, weighted incidences and 36 lifted chains passed. |
| `python results/phase5.15/verify.py` | 6,144 source/horizon/pool checks and exact lift families passed. |
| `python results/phase5.14/verify.py` | 1,008 distinct prefixes, 1,422 wave observations and 120 ternary cells. |
| `python results/phase5.13/verify.py` | 120 prescribed anchors and 1,344 lifted marks passed. |
| `python results/phase5.12/verify.py` | 675 cofactor cells, 20,124 source-class checks and 1,799 sparse horizons. |
| `python -m unittest discover -s tests -v` | All 109 tests passed. |

The [verifier](../results/phase5.18/verify.py) exponentiates levels before comparing them, using integer divisibility and rational arithmetic. It checks even preambles, empty samples, zero and varying block weights, cycles, actual singleton destinations and horizon crossings. Translating the entry log level to zero exercises the two algebraic crossing cases on finite blocks. Only the proofs justify the asymptotic quantifiers and all-horizon bounds.
