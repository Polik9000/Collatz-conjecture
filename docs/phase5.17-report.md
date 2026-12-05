# Phase 5.17 — Deep-endpoint incoming-weight concentration

**Outcome B.** On one fixed nonrepeating positive orbit, low residual levels carry power-saving full wave weight. Among edges of length at least $\delta\log(3N)$ this holds at departure below coefficient $1+\delta\log2$ and at arrival below $1+\delta\log3$. It holds with no depth requirement. As a result the deep, low-level part of the uncapped moment is negligible in these ranges. A single deep endpoint with high residual level still has no sufficient upper moment estimate. Sparsity by itself cannot supply one. No divergent orbit or nontrivial cycle is excluded.

## 1. Baseline, clocks and evidence

PR #20 merged Phase 5.16 into main at 3e68ad04d391f811370362b83634b7b3b3803047. Natural logarithms throughout. Fix a positive integer $n$ and a finite prime pool $S$ before varying the integer $N\ge2$. The shortcut map halves even inputs and sends odd inputs to $(3x+1)/2$. For $x_t=T^t(n)$ put $L_t=\log n+q_t\log3-t\log2$, counting odd inputs strictly before $t$. Write $s(x)=\sum_{p\in S}v_p(x)\log p$, $a(x)=\exp s(x)$, $b(x)=x/a(x)$ and $A_t=L_t-s(x_t)$.

Index **all** maximal odd runs, including singletons, beginning with $t_0=v_2(n)$. An observed edge has $t_i<N$, full length $k=k_i=v_2(x_{t_i}+1)\ge2$, and destination $t_{i+1}=t_i+k+g$ after the maximal even gap $g$. Put $x=x_{t_i},y=x_{t_{i+1}}$. With $w=(x+1)/2^k$ odd we have $2^gy+1=3^kw$. Write $I$ for the observed edges, $M=\sum_I k$, $J_i=\min(A_{t_i},A_{t_{i+1}})$ and $P=\sum_I kJ_i$. A cut in a run or gap retains its entire edge, even if $t_{i+1}\ge N$ or $y$ starts a singleton. An empty sample has mass and moment zero. Set $z=\log(3N)$, $H=4(N+\lceil\log_2(n+1)\rceil+1)$. Every observed destination lies before $H$ and $\sum_I k,\sum_I g\le H$.

| Source and exact location | Result used and scope |
|---|---|
| [5.12 §§2–3](phase5.12-report.md) | Distinct prefix, normalized outside cofactor at departure at most one: count $O_{n,S}(N/z^2)$ and full weight $O_{n,S}(N/z)$. Colored log-height charge, departure length inequality and binary residue count in §2. §3 imposes compatible source residues at every marked time. |
| [5.13 §2](phase5.13-report.md) | On a distinct prefix, for all real $t\ge1$, departure weight with $\log b/\sqrt{\log x}\le t$ is at most $D(S,n)t^2N/z$. |
| [5.14, joint theorem (1), proof “Clock”, “Two charges”, (2)–(3)](phase5.14-report.md) | Same distribution bound with effective $D^*(S,n)\ge1$ for the minimum of the two ratios, using original incoming weights. Ratio at 1 is zero. Colored height charge and Yu length bound apply at arrival. |
| [5.15 §§3–4, 6](phase5.15-report.md) | On a nonrepeating orbit $0\le\log x_t-L_t\le U$, hence $J_i\ge-U$. With $a=3/5$, $\alpha=\max(H_2(a),a\log_2 3,\log_2(3/2))<1$, $H_2$ binary entropy, $U=2^\alpha/(1-2^{\alpha-1})$. §6 gives the order and valuation formula for a common endpoint prime. |
| [5.4 §2](phase5.4-report.md), [5.16 §§1, 3, (1)–(2)](phase5.16-report.md) | **Conditional on divergence**, $\liminf M/N\ge c=2\log_3 2-1$ and $\liminf P/(Nz)\ge C=(c')^2/(4D^*)$ for every fixed $0<c'<c$. On a nonrepeating orbit, every fixed $0<\lambda<1/\alpha$ and $2\le K_N=o(z)$ give $\sum_{k\le K_N,J_i<\lambda z} k=o(N)$ and capped sum $\lambda z M_K+o(Nz)$. A strict upper budget would require $\limsup M_K/N<\alpha C$ for every such cutoff. The cutoff is essential to that proof. |

Nonrepetition of a positive orbit is equivalent to escape to infinity, by finiteness of bounded sets and determinism. The results below distinguish the finite identities (all orbits), the theorem with this fixed-source hypothesis, and the varying-source examples. The estimates in §1 are proved implications. No computation establishes the existence of an orbit satisfying the nonrepetition hypothesis. The proposed strict upper budget is open.

## 2. Incident weight and the amount actually removed

On **any** orbit and horizon mark the distinct endpoint times with $s(x_t)>u$, $u>0$, writing $\mathcal H$ for that set. For the length restriction $k\ge\delta z$ one can first delete all other edges in everything that follows. At an endpoint $t$ let $k_{\rm in}(t)$ be the weight of the observed edge ending there and $k_{\rm out}(t)$ that of the observed edge starting there, zero when missing. A singleton has zero departing weight but may receive a full wave. The first run has no incoming edge. A terminal destination at or past $N$ has no indexed departure. By indexing times, repeated integer values cause no ambiguity.

For $j=0,1,2$ let $I_j$ contain edges with exactly $j$ marked ends and let $W_j=\sum_{I_j}k$, $P_j=\sum_{I_j}kJ_i$. Then $P=P_0+P_1+P_2$ and
$$\sum_{t\in\mathcal H}(k_{\rm in}(t)+k_{\rm out}(t))=W_1+2W_2.$$
The requested union mass is $W_1+W_2$ after restricting lengths. The formula follows by counting each incident pair once.

For an edge write $d=k\log3-(k+g)\log2$, $B_i=\min(L_{t_i},L_{t_{i+1}})$. The exact capture relative to the empty pool is
$$D_i=B_i-J_i=\max\{s(x)-(-d)_+,\,s(y)-(d)_+\}.$$
Indeed subtract each candidate endpoint level from $B_i$ and take the maximum. Thus $0\le D_i\le\max(s(x),s(y))$. At a higher raw endpoint one first spends depth bridging the difference of the raw levels. Marking both ends still gives only one deduction. This exact formula also covers ties. On $I_0$ it gives $B_i-u\le J_i\le B_i$. On $I_1,I_2$ neither the smaller adjusted level nor its magnitude follows from the mark count.

## 3. Weighted low-level theorem

**Theorem.** Fix $n$ with nonrepeating orbit, a finite $S$, and $\delta\ge0$. Fix an orientation, with $v=x$ and $m=2$ at departure or $v=y$ and $m=3$ at arrival. Let $t(v)$ be its endpoint time on the edge. For each fixed $0<\lambda<1+\delta\log m$, put
$$s_0=|S\setminus\{2\}|,\quad
\theta=\min(1,1-\lambda+\delta\log m),\quad
\eta=\theta/[4(s_0+2)].$$
Then uniformly for integer $N\ge2$,
$$\sum_{i\in I:\ k\ge\delta z,\ A_{t(v)}\le\lambda z} k
=O_{n,S,\delta,\lambda}(N^{1-\eta/2}). \tag{1}$$
The orientation is chosen before taking the limit. The strict exponent gap is required by the count. No sharpness assertion is made at equality.

**Proof.** Write $V=\log v$. On a selected endpoint $\log b(v)=A_{t(v)}+(\log v-L_{t(v)})\le\lambda z+U$. In both orientations the existing pointwise bounds give
$$k\le C_{n,S}(1+\log b(v))z.$$
At departure use [5.12 §2, second arithmetic input](phase5.12-report.md) and $V\le\log n+H\log2$. At arrival this is [5.14 (3)](phase5.14-report.md), including $v=1$. Hence $k=O_{n,S,\lambda}(z^2)$ on the selected set at **every** height.

Take $N$ large in terms of these fixed parameters. If $V>N^\eta$ then $V>2(\lambda z+U)$ and $a(v)>\sqrt v$. At these endpoints the sum of $V$ is $O_{n,S}(N)$ separately in each orientation by the colored log-height charges in §§1–2 of the cited proofs. Specifically, choose a prime with log contribution at least $V/(2s_0)$. For consecutive times of one color at distance $h$, the positive affine remainder bounds the smaller prime power by $3^h$ and the earlier height is at least the later height divided by $2^h$. Thus the later log height costs at most $h(\log2+2s_0\log3)$. Charge first visits by $\log n+H\log2$ and telescope. If $s_0=0$ this range is empty. The high range costs $O(N^{1-\eta}z^2)$ in wave weight.

For $V\le N^\eta$ there are $O_S(N^{s_0\eta})$ possible values of $a(v)$ by counting its prime exponents. At departure each pair $(a(v),k)$ imposes $a(v)b(v)\equiv-1\bmod 2^k$. At arrival first discard edges with $g>kN^\eta$, of total weight at most $H/N^\eta$ by disjoint gaps. For the rest, each triple $(a(v),k,g)$ imposes $2^g a(v)b(v)\equiv-1\bmod3^k$. The coefficients are units since both endpoints are odd and every destination is a 3-adic unit. In either cell there is one residue class modulo $m^k$; the number of positive $b(v)\le e^U(3N)^\lambda$ is at most
$$1+e^U(3N)^\lambda/m^k=O_{\delta,\lambda}(N^{1-\theta}),$$
using $k\ge\delta z$ (the displayed big-O refers to the entire left expression). Each candidate $a(v)b(v)$ occurs at most once in this orientation by nonrepetition and the strictly increasing endpoint times. This injectivity includes the look-ahead. There are $O(z^2)$ lengths, at most $O(N^\eta z^2)$ remaining gaps per length at arrival, and each realization costs $O(z^2)$ weight. The moderate contribution is $O(z^6 N^{1-\theta+(s_0+1)\eta})$, also bounding departure. Since $\theta=4(s_0+2)\eta$, this and the two discarded costs are $O(N^{1-\eta/2})$. Enlarge the constant using $M\le H$ for bounded horizons. All constants arise from the effective cited bounds and the displayed fixed parameters. ∎

**Consequences.** For $0<\lambda<1+\delta\log2$, union of the two orientations bounds the entire weight with $k\ge\delta z,\ J_i\le\lambda z$ by (1) with the weaker binary exponent. Intersect with any marking rule, in particular $\max(s(x),s(y))>\varepsilon z$ for any fixed $\varepsilon>0$. On that low-level subset $-U\le J_i\le\lambda z$, so even its **absolute** weighted moment is $O_{n,S,\delta,\lambda}(zN^{1-\eta/2})=o(Nz)$, uniformly in the subset. The endpoint attaining the minimum need not be the deeply marked endpoint.

With $\delta=0$, all lengths are covered for each $\lambda<1$ positive. Capping $J_i$ from above at $\lambda z$ loses at most $(\lambda z+U)$ per unit of exceptional weight relative to saturation at $\lambda z$. Consequently
$$\sum_I k\min(J_i,\lambda z)=\lambda z M+o(Nz),\qquad
\liminf P/(Nz)\ge\liminf M/N.$$
The inequality follows by fixing $\lambda$, taking liminf, then increasing $\lambda$ to 1. On divergence the right side is at least $c$. This strengthens the lower obstruction; it supplies no upper bound. The older short-wave coefficient $1/\alpha>1$ still applies on its original range. Neither theorem permits removing a cap from an upper estimate.

## 4. Return spacing, common powers and adjacent lengths

On any positive orbit the distinct marked times number at most $s_0+s_0^2H\log3/u$ (zero for $s_0=0$). Indeed on $[v,v+h)$ let $q$ count odd inputs. In $2^h x_{v+h}=3^q x_v+R$, appending an even step preserves $R$ and an odd step at offset $j$ sends $R$ to $3R+2^j$. Starting from zero gives $0<R\le3^h-2^h$ for a word starting odd. Assign each hit to an odd prime contributing more than $u/s_0$. Consecutive hits of that color have their smaller power dividing $R$, hence $h>u/(s_0\log3)$. This reproduces the [5.16 §3 return bound](phase5.16-report.md). The gap already includes the departing run. The first hit can have arbitrarily large incident lengths across sources. When $u=\varepsilon z$, charging $O(N/z)$ hits even $O(z)$ each allows linear weight. No bound $o(N)$ on the unrestricted incident sum follows from these numerical constraints.

There is an additional quantitative restriction for double marks of the **same prime**. Fix $p\in S$, $p\ge5$, and $\gamma>0$. Suppose both $v_p(x)\log p$ and $v_p(y)\log p$ exceed $\gamma z$ on an observed edge. Set $e=\min(v_p(x),v_p(y))$, $h_p=\operatorname{ord}_p(3/2)$ and $d_p=v_p(3^{h_p}-2^{h_p})$. From
$$2^{k+g}y=3^kx+3^k-2^k$$
we obtain $p^e\mid3^k-2^k$, so $h_p\mid k$. Factoring the unit power minus one (raising to $p$ increases its depth by one, and raising to a prime-to-$p$ power preserves depth) gives $e\le d_p+v_p(k/h_p)$. Therefore
$$k\ge h_p\,p^{e-d_p}>h_p p^{-d_p}(3N)^\gamma.$$
This restriction is uniform in $g,n$ and needs no nonrepetition. In the nonrepeating setting the two pointwise bounds in §3 give $J_i\ge k/(C_{n,S}z)-1-U$ by increasing the common constant to cover both orientations. Hence **every** such edge has $J_i/z\to+\infty$ uniformly if present as $N\to\infty$. In particular no such edge contributes to the low-level exceptional set eventually. Along horizons where $P/(Nz)$ stays bounded above, their total weight is $O_{n,S,p,\gamma}(N^{1-\gamma}z^2)$ with a constant also depending on that upper bound: use $\sum_I k(J_i+U)=P+UM$, whose terms are nonnegative. This conditional weight estimate assumes a bounded moment and cannot prove that boundedness.

One-end divisibility imposes just a residue on the opposite endpoint, for instance $p^e\mid y$ iff $x\equiv-3^{-k}(3^k-2^k)\pmod{p^e}$. It imposes no order condition on $k$ by itself. Different primes marking opposite ends impose separate residue conditions. For example $11\to13$ has $(k,g)=(2,1)$, with the two primes supported at opposite ends. Arbitrary depths at these respective primes are compatible with the same word by CRT and the unit coefficients. At 2 all endpoints are units. At 3 every destination is a unit by $2^gy+1=3^kw$, and at most the initial odd start can contribute (initial halvings allowed). On a fixed source a 3-mark alone eventually cannot exceed $\varepsilon z$.

## 5. Exact finite obstruction with both incident waves long

Fix the pool $\{5\}$. For every odd $k\ge3$ prescribe the input parity word $(1^k0)^2\,10$. Let $N=2k+2$. There are two full waves of length $k$, both gaps have length one, and the final destination at $N$ begins a singleton. Write $x_*,y_*,z_*$ for these three odd starts. Impose $y_*\equiv5^k\bmod5^{k+1}$. The finite word specifies one class of the initial $n=x_*$ modulo $2^{2k+4}$ by the parity-word bijection. In the affine relation $2^{k+1}y_*=3^kn+R$ for the first cell, the odd-prime condition specifies exactly one class for $n$ modulo $5^{k+1}$. CRT gives arbitrarily large positive realizers. Both neighbors are 5-adic units: $3/2\equiv-1\bmod5$ and $k$ is odd, so $5\nmid3^k-2^k$ on either junction. The middle depth is exactly $k\log5$. These assertions use only the displayed transition and the prescribed final two bits.

For each fixed $\varepsilon,\delta>0$ and all sufficiently large odd $k$, the middle is the only marked endpoint at $u=\varepsilon\log(3N)$, both edges pass the length cutoff, and $\mathcal W_N=2k=M=N-2$. The middle has incoming and outgoing weights $k$ each. At $N'=k+1$ it is the terminal destination, receiving weight $k$ with zero indexed departure. By lifting the source in its joint class, the depths at all three starts and their raw level differences stay fixed for a given $k$, whereas every $L_t$ at these starts increases with $\log n$. All $J_i$ can therefore exceed any prescribed finite bound. In particular even $P_1/(Nz)$ has no source-uniform upper bound over these examples. An analogous double-mark example uses different fixed primes at the two ends of one prescribed long wave, imposing their depths separately by CRT as in §4. By lifting modulo one more power than each prescribed depth, the exact depths at their respective ends are fixed; taking odd lengths with neither prime dividing $3^k-2^k$ also fixes the other two depths at zero (for 5 and 7 take $k\equiv1\bmod6$). The latter gives unbounded $P_2$ under lifts as well.

These are varying positive sources. Even just the first run would require unbounded $v_2(n+1)$ for one positive $n$ to realize this sequence as its initial prefixes. Neither these families nor a numerical list of rare hits refutes an eventual $o_n(N)$ bound on one infinite nonrepeating orbit. Conversely the finite tests cannot prove such a bound. The fixed-source congruences in [5.12 §3](phase5.12-report.md) require the *same* integer to satisfy every anchor condition through increasing horizons.

## 6. What would be needed to finish the argument?

For any fixed $0<\lambda<1$ let $T_N(\lambda)=\sum_I k(J_i-\lambda z)_+$. The exact identity $P=\sum_I k\min(J_i,\lambda z)+T_N$ and §3 now give
$$P/(Nz)=\lambda M/N+T_N(\lambda)/(Nz)+o(1).$$
Thus the precise missing upper estimate for this decomposition is a fixed $S,c'$, a margin $\xi>0$, and eventually
$$T_N(\lambda)/(Nz)\le C(S,n,c')-\xi-\lambda M/N.$$
The margin can be reduced to absorb the vanishing error. This tail is the sum of three nonnegative tails over $I_0,I_1,I_2$, each edge counted once. Even in the marked categories the uncontrolled part is the weight times the **excess level** on $J_i>\lambda z$. An upper bound on incidence mass would not cap that excess. Conversely one needs no further estimate on the low-level marked contribution at this scale. For a strict budget it is necessary to bound the unmarked tail as well.

This criterion reveals a stronger obstruction: $C\le (c')^2/4<c$, so choose $C/c<\lambda<1$. On a putative divergent orbit the right side is eventually negative already from the wave-mass lower bound. No refinement of the **upper** count of deep visits can pay even the capped term. An independent dynamical result forcing incompatible **lower** mass at low levels would suffice to contradict divergence directly. For example, a focused next question is whether every divergent source admits a fixed pool, some $\delta>0$ and $0<\lambda<1+\delta\log2$ for which at arbitrarily large horizons a positive fraction of $N$ in wave weight has $k\ge\delta z$ and at least one endpoint with $\log b\le\lambda z$. This is a sufficient contradiction criterion by (1), since $A\le\log b$; it is unproved. A source arithmetic argument would have to force these small residuals at the specified weights. Neither a deep prime alone nor a bound on its return frequency does this.

**Decisive answer.** The current hypotheses yield the weighted estimate (1) for the refined low-level event. They give no sufficiently strong upper control of the unrestricted long-wave moment. The finite obstruction is to inference from sparse visits and local shape, not an independence theorem about all fixed-source arithmetic. The strict upper bound and the unrestricted fixed-source deep-incident $o(N)$ claim remain open.

## 7. Literature and finite verification

Run grouping and affine word transport are classical. Simons and de Weger use ascending and descending blocks in their cycle analysis (§2.1). Yu's Theorem 1 supplies the valuation bounds already specialized in Phases 5.12 and 5.14. The parity-word realization used in §5 is standard in the 2-adic description. The step here is to count an interval of outside cofactors in each binary or ternary class at an **absolute** logarithmic residual level, with the original adjacent weight. This limited comparison establishes no global priority. [Simons–de Weger (2005)](https://doi.org/10.4064/aa117-1-3) · [Yu (1999)](https://doi.org/10.4064/aa-89-4-337-378) · [Bernstein–Lagarias (1996)](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/3x-1-conjugacy-map/6975BB4A8C46CF6842217043AAF9EC13)

From the repository root, with PYTHONPATH=src and assertions enabled:

| Command | Observed result |
|---|---|
| python results/phase5.17/verify.py | Integer residue counts, marked-time incidence, rational capture and partition identities, crossing and singleton cases and CRT examples passed |
| python results/phase5.16/verify.py | Block products, gaps, weighted incidences and 36 lifted chains passed |
| python results/phase5.15/verify.py | 6,144 source/horizon/pool checks and exact lift families passed |
| python results/phase5.14/verify.py | 1,008 distinct prefixes, 1,422 wave observations and 120 ternary cells |
| python results/phase5.13/verify.py | 120 prescribed anchors and 1,344 lifted marks passed |
| python results/phase5.12/verify.py | 675 cofactor cells, 20,124 source-class checks and 1,799 sparse horizons |
| python -m unittest discover -s tests -v | 109 tests passed |

The [verifier](../results/phase5.17/verify.py) works with integer divisibility and rational exponentials of levels. The asymptotic exponents, uniformities and hypothetical divergence implications rely on the proofs above.
