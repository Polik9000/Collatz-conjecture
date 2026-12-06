# Phase 5.29 — Where synchronized mergers occur

**Outcome B.** Conditional on the density and depth estimates in the [audit](phase5.29-literature-audit.md), finite sets of actual odd merger states capture the masked energy up to arbitrarily small error on the scale of the observation depth. There is also a summable, depth-independent branching bound on every divergent component. It identifies the remaining obstruction at the level of two fixed distinct predecessors.

## 1. Clocks and time windows

Use [5.28](phase5.28-report.md)'s odd map $U$, return mask $F_K$, $h_k=\rho_k/y$, $h_0(y)=1/y$, $c(v)=3v/(3v+1)$ and product $W_k$ of $c$ over the first $k$ departures. All sources are positive odd integers. A unit is prime to three. Every pair in $E_K$ has the same endpoint at time $K$, with weight $W_K(q)W_K(r)/(qr)$. Equality at time $t$ persists at every later equal time. Its first such time is $\tau$, including zero precisely on the diagonal. The state there is unique; $M_K(A)$ sums these ordered pairs once if that state lies in $A$. All series of pair weights below are nonnegative, so finite truncation followed by monotone convergence justifies grouping even when there are infinitely many parents.

Put $P(t)=\sum_{0\le l<t}S(l)$ with $S(l)=\sum_C G_C(l)^2$, bounded by 5.28. That phase gives $\sup_{K\ge t}|J_{K,t}-P(t)|=o(t)$ as $t\to\infty$. Below any fixed threshold this supremum is bounded by the early-merger inequality and the diagonal bound $\pi^2/8$. Splitting at that threshold gives $\sup_{0\le t\le K}|J_{K,t}-P(t)|=o(K)$. Subtraction gives the stated interval formula for $(a,b]$ uniformly, including bounded endpoints. Any choice of endpoint conventions changes the result by $o(K)$, since each single time costs $o(K)$ uniformly. Thus every interval of $o(K)$ times costs $o(K)$.

Put mass $1/K$ times each pair weight at $\tau/K$. These finite measures have bounded mass. Their distribution functions differ uniformly by $o(1)$ from the piecewise linear interpolation of $P(t)/K$, whose Lipschitz constant is $\|S\|_\infty$ and whose value at zero is zero. Uniform subsequential compactness therefore gives every weak limit a density between zero and $\|S\|_\infty$, including absence of endpoint atoms. No energy limit is required. Probability normalization by $E_K$ has the corresponding bound divided by the limiting positive mass on subsequences of positive normalized energy; the estimate alone says nothing after division by a vanishing mass.

## 2. A fixed nonperiodic unit root

Let $D_y$ denote weighted relative odd logarithmic first-hit density, $d(y)$ ordinary unweighted basin density, and $L_*$ the first-hit cap. A nonperiodic root may be strictly preperiodic. Any periodic ancestor would make the root periodic. Under Valbuena's continuing inverse law let $p_d(z)=\mathbb Q_y(Y_d=z)$. Along one edge the harmonic kernel is $3\,2^{-e}g(v)/g(Uv)$, with $g(v)=\delta vD_v$ on nonperiodic units. Since $3v/(2^e Uv)=c(v)$, telescoping gives $p_d(z)=W_d(z)D_z/D_y$ on continuing ancestors. The endpoint determines its path by forward determinism. The kernel sums to one by the harmonic identity with vanishing dyadic remainder. Leaves divisible by three have zero continuing mass.

For $k>d$, grouping sources synchronized by $k-d$ gives exactly
$$\sum_{U^dz=y}W_d(z)^2 h_{k-d}(z)^2\le L_*^2 D_y^2\sum_z p_d(z)^2.$$
Positive remaining depth kills nonunit leaves. The collision sum is at most $\sup_z p_d(z)\le\sup_z D_z/D_y\to0$. Indeed a fixed ancestor has at most one depth to a nonperiodic root. Hence beyond the maximum depth of ancestors in any bounded height set, every ancestor is larger than that bound. The fixed-basin boundary theorem and $D_z\le d(z)$ now apply uniformly. This yields atomless inverse rays without a rate in depth. The almost-sure inverse clock by itself gives no rate on the largest cylinder.

**Fixed-root theorem.** For every such $y$ and $\eta>0$ there is a finite $A_y$ with outside first-merger mass at most $\eta D_y^2$ for every $k\ge0$. Choose $d$ making the displayed bound at most half the allowance. For each reverse depth $0\le j<d$, choose a finite head with omitted sum of $p_j^2$ at most $\eta/(2dL_*^2)$, with $p_0(y)=1$. For $k>d$ a first merger $j$ steps before the target in that omitted tail costs at most the entire common-prefix sum restricted to those endpoints. Summing and adjoining the heads proves the estimate. For each of the finitely many $k\le d$, the full pair mass is finite by the source formula. Exhaust its countable set of merger states and enlarge the union. This also handles the depth-zero diagonal, nonunit sources and the depth where a positive-depth cap cannot be used. There is no moving-root quantifier.

## 3. Global spatial localization

**Theorem.** $\lim_{B\to\infty}\limsup_{K\to\infty}(E_K-M_K([1,B]))/K=0$.

Cut first at an ordinary ancestor of height $\le M$. The complementary target energy is at most $5L_*(K+1)\varepsilon(M)$. The retained targets are on forward paths of finitely many seeds. Eventual cycles and preperiodic paths of those seeds give finitely many states, as do the portions of divergent paths before they join a chosen common unit tail in each represented component. Their masked cost is $O_M(1)$ by the return-free cap, even for periods greater than the current $K$. This is a cut on targets; neither sampled source has to be a small seed.

On each of the finitely many distinct tails $x_i$, fix an anchor $x_R$. The initial $R$ states cost $O_R(1)$. Indices $i\ge K$ below the cutoff cost $o(K)$ by the far-tail estimate in 5.28 §1: the first $J$ indices cost $O(J)$, the rest cost at most $5(K+1)$ times the supremum of the amplitude, bounded in limsup by $\sup_{l\le-1-J}G(l)\to0$. This includes indices beyond the inherited-depth range and requires no count of states below $3^K$.

For $R\le i<K$ the residual depth at the anchor is $k=K-i+R\ge1$. The inherited amplitude is $I=W_{i-R}(x_R)h_k(x_R)$. Exact source concatenation identifies this with paths passing through $x_R$ in the last $i-R$ steps at their prescribed start time $k$. A path hitting the anchor on its way to $x_i$ can do so only at that time. In 5.27 (1) use profile argument $K-1\ge i-R$. Thus
$$0\le h_K(x_i)-I\le 2(d_C-d(x_R))/c_0.$$
The cost of pairs involving a bypass is at most $2h_K(x_i)(h_K(x_i)-I)$. Summing over the disjoint retained targets uses the single head budget $5(K+1)$. The normalized limsup cost is at most $20\max_C(d_C-d(x_R))/c_0$. An empty family costs zero. For inherited pairs the first merger is already determined at the anchor, and its weight acquires the common product squared, at most one. Apply §2 with the same finite set for every residual depth at that anchor. At most $K$ targets per retained tail are now under consideration. For a bounded residual-depth strip one could also use $O(1)$ targets per depth across the finite family.

Given an error budget, first choose $M$, then all the anchors, then the finitely many root tolerances so the sum of their errors $\eta_C D_{x_R}^2$ is small enough. All choices precede $K\to\infty$. Take the union of the finite merger sets and its maximum height (allow an empty union). Increasing this cutoff can only reduce the error. This proves the theorem independently of eventual periodicity.

## 4. Branching flux and an absolutely summable envelope

Set $a_t(v)=c(v)h_{t-1}(v)$. At $z$ the transfer identity gives $h_t(z)=\sum_{Uv=z}a_t(v)$. First meeting exactly at time $t\ge1$ requires distinct penultimate states. Thus
$$\Phi_t(z)=\sum_{u\ne v:\ Uu=Uv=z}a_t(u)a_t(v)
=h_t(z)^2-\sum_{Uv=z}a_t(v)^2.$$
This identity allows periodic roots and nonunit terminal leaves at $t=1$. At $t>1$ a nonunit parent contributes zero. The diagonal occurs only at time zero. By first meeting and deterministic continuation,
$$E_K=J_{K,0}+\sum_{t=1}^K\sum_{U^{K-t}z\in F_K}W_{K-t}(z)^2\Phi_t(z).$$
The mask tests the final state. A preperiodic $z$ can map to a masked-out cycle.

For fixed divergent $z$, all outgoing endpoints of length $s\le K$ lie below $3^K$ eventually, by $U^sz+1\le(3/2)^s(z+1)$, and are return-free. Packing gives $W_s(z)\to W_\infty(z)>0$. The bounded flux allows replacement of $W_{K-t}^2$ by $W_\infty^2$ with Cesàro error tending to zero (split at fixed $K-t$). At fixed eventually periodic $z$ only the finitely many $K-t$ before its cycle can survive once $K$ reaches the period. Their fluxes are bounded by the nonperiodic cap at $z$ if $z$ is strictly preperiodic. For periodic $z$ no term survives. With §3 and the diagonal bound this proves the finite-state flux reduction with arbitrarily small limiting error.

There is a stronger uniform series statement. On divergent odd states put $m(z)=W_\infty(z)D_z$ (zero on nonunits), and
$$b(z)=m(z)^2-\sum_{Uv=z}m(v)^2=\sum_{u\ne v:\ Uu=Uv=z}m(u)m(v).$$
The harmonic law gives $\sum_{Uv=z}m(v)=m(z)$. At a nonunit both sides vanish since there are no parents. On the predecessor tree of a fixed divergent unit $y$, summing $b$ through reverse depth $d-1$ gives $m(y)^2-\sum_{U^dz=y}m(z)^2$. The remainder equals $m(y)^2\sum p_d^2$ and tends to zero by §2. Along a tail the full ancestor trees increase to all odd states in its component. By 5.28 §3, $m(x_i)\to b_C$ (the limiting weighted trace there). Therefore
$$\sum_{z\in C} b(z)=b_C^2,\qquad
W_\infty(z)^2\Phi_t(z)\le L_*^2 b(z)\quad(t\ge2).$$
The inequality applies the depth cap separately at each distinct parent and uses $W_\infty(v)=c(v)W_\infty(z)$. For $t=1$ the bound $h_1(z)\le2/z$ supplies a separate summable square envelope. Since $\sum_C b_C^2\le\sum_C d_C\le1$, we obtain
$$\frac{E_K}{K}=\sum_{z\ {\rm divergent}}W_\infty(z)^2\frac1K\sum_{t=1}^K\Phi_t(z)+o(1).$$
Indeed the right tail is uniformly summable by these envelopes, and the left tail is asymptotically tight by §3. Apply the finite-state replacement before exhausting the heads. This does not exchange an unproved limit of individual flux means with a sum.

In particular divergence forces **two fixed distinct unit parents of one fixed divergent state** whose product $a_t(u)a_t(v)$ has positive upper Cesàro mean. Otherwise the summable envelope on ordered triples $L_*^2m(u)m(v)$ and the vanishing $t=1$ average give zero energy, contradicting 5.28's positive lower bound. Conversely proving zero upper mean for each such pair would exclude divergence. Short-lived or height-dependent tests need not access this obstruction.

## 5. Arithmetic truncation and resonant siblings

For nonperiodic unit $z$, group parents by $e=v_2(3v+1)$, $v_e=(2^e z-1)/3$. For integer $a\ge0$, the probability of a continuing first edge with $e>a$ is **exactly**
$$T_z(a)=\frac{2^{-a}g(2^a z)}{g(z)}=\frac{D_{2^a z}}{D_z}.$$
Iterate the shortcut harmonic identity at $z,2z,\ldots,2^{a-1}z$. The emitted terms are $3\,2^{-e}g(v_e)$ at admissible exponents $e\le a$; positive-depth nonunit traces vanish. The remainder is $2^{-a}g(2^a z)$. The even lift is nonperiodic because it leads to $z$ and a return would make $z$ periodic. Use canonical identification at both ends, including the even target, with cycle factor one. The fixed-basin boundary sends $T_z(a)$ to zero.

For $t\ge2$, the ordered flux with at least one exponent larger than $a$ is at most
$$L_*^2 D_z^2\,[2T_z(a)-T_z(a)^2].$$
Use the cap coordinate by coordinate and include all pairs in that event under two copies of the inverse kernel. In particular exponent gaps exceeding $a$ satisfy this bound uniformly in $t$. If $\mathcal B_{2^a z}$ has no seed at most $M$, replace $D_{2^a z}$ by $\varepsilon(M)$ in the simpler bound $2L_*^2D_zD_{2^a z}$. On an actual divergent spine there is a second bound for pairs using a sibling of the prescribed parent $u$: their weighted flux is at most $2L_*^2 m(z)[m(z)-m(u)]$, by conservation. These increments telescope along the spine. Both bounds concern actual branches and use no global energy budget.

There is also an exact arithmetic correlation at each depth. Write $n=t-1$ and $A_e=c(v_e)h_n(v_e)=3\rho_n(v_e)/(2^e z)$. Consecutive admissible exponents differ by two, and $v_{e+2j}=4^jv_e+(4^j-1)/3$. For $j\ge1$, the difference has ternary valuation $v_3(j)$ because $z$ is a unit and $v_3(4^j-1)=1+v_3(j)$ (factor the prime-to-three part and then repeatedly cube). Consequently the siblings have equal residues modulo $3^n$ exactly for $3^n\mid j$. For those gaps $A_{e+2j}=4^{-j}A_e$. The entire ordered cross flux from these distinct resonant pairs is exactly
$$\frac{2}{4^{3^n}-1}\sum_e A_e^2.$$
Sum the geometric series over positive multiples of $3^n$ and count both orders. At $n=0$ this accounts for all distinct parents. This gives exact positive correlation at the specified gaps on convergent as well as hypothetical divergent trees. It does not bound the contribution at fixed nonresonant gaps for large $n$. The Phase 5.25 common-total word fibers and Fourier identities averaged over ternary residues do not bound that contribution either. A convergent witness with substantial long-time flux exists conditionally even without computing densities: at the strictly preperiodic root 5 the trace gives positive lower square mean by Jensen. Section 2 localizes all but a small part to finitely many merger states. Each such state has a unique reverse distance to 5; its time series is shifted by that fixed distance and multiplied by a fixed product squared. The diagonal per root at depth $k$ tends to zero by the escape of minimum ancestor height and summability of $q^{-2}$. The finite head must therefore contain a state of positive upper mean flux. The same parent truncation forces a fixed pair there. A universal fixed-pair decay assertion covering convergent trees would thus be false.

### A two-sided flux bound under the marginal cylinder floor

There is a stronger obstruction to decorrelation if we additionally import the uniform marginal atom floor: for every sufficiently large $n$ and every ternary unit $r$, $\rho_n(r)\ge\alpha>0$. This is a separate finite-depth analytic input, stronger in form than the reciprocal basin floor used in §3. Since $\rho_1$ is zero on nonunits and at most two on units, $h_n\ge (\alpha/2)h_1$ pointwise for all such $n$. Applying the positive $j$-step transfer on all positive odd states gives
$$h_{n+j}(y)\ge (\alpha/2)h_{1+j}(y)\quad(j\ge0).$$
For each fixed $j$, pass to the liminf in $n$ first. Taking the supremum over $j$ shows that this liminf dominates $\alpha/2$ times the entire positive-depth supremum. In particular at nonperiodic units it is at least $\kappa D_y$, where $\kappa=\alpha\log(4/3)/4$, by the fixed-target Cesàro trace. This upgrades a marginal residue floor of order $1/y$ to a fixed-target lower bound proportional to the actual basin trace.

For nonperiodic unit $z$, let $V(z)=D_z^2-\sum_{Uv=z}c(v)^2D_v^2$. The ordered-pair expansion, Fatou on the nonnegative series, and the cap give
$$\kappa^2 V(z)\le\liminf_t\Phi_t(z)\le\limsup_t\Phi_t(z)\le L_*^2 V(z).$$
The same lower and upper comparisons hold for any fixed subset of its ordered distinct unit-parent pairs, with $V$ replaced by their sum of $c(u)c(v)D_uD_v$. In particular *every* fixed distinct unit-parent pair has positive lower asymptotic cross term, including at the convergent root 5 (parents 13 and 53). On divergent components $W_\infty(z)^2V(z)=b(z)$. Thus each nonzero term of the arithmetic branching envelope is realized to within absolute multiplicative constants in the depth liminf and limsup. There is no uniform onset in the integer state. Under this extra input an argument based simply on generic decay of simultaneous amplitudes has the wrong sign. To force a contradiction one needs a restriction using the nonrepeating outgoing orbit that is incompatible with its incoming branching mass, or another independent upper bound.

## 6. Synchronization phases and the source clock

For every odd $q$ in a divergent component put $\theta(q)=i-k$ at any meeting $U^kq=x_i$. Align two such meetings at the later time. Determinism and distinctness of the tail force the same difference. Moving one step increases the phase by one (advance the meeting one step if needed). Equal-time equality implies equal phases, and equal phases imply equality once both paths have entered the tail.

Fix an integer $l$. For all sufficiently large $i$ let $k=i+l+1$. The sources reaching $x_i$ at that depth form increasing sets as $i$ grows. Their union is exactly the phase class $\theta=-l-1$. Multiplying $h_k(x_i)$ by $W_\infty(x_i)$ gives the partial sum of $W_\infty(q)/q$ over that set. The left side tends to $G_C(l)$ by 5.27 and $W_\infty(x_i)\to1$. Monotone convergence on the right proves
$$G_C(l)=\sum_{\theta(q)=-l-1}W_\infty(q)/q.$$
Thus each possibly infinite class has bounded harmonic mass, even without the correction by absolute packing.

For each fixed $\epsilon>0$, the odd sources in this component violating
$$|{-\theta(q)}-\log(q)/\log(4/3)|\le\epsilon\log(q)/\log(4/3)$$
have reciprocal sum $o(\log X)$ up to $X$. On the fixed basin of $x_R$, $-\theta=k_{x_R}(q)-R$. Apply the primary *source* time law at tolerance $\epsilon/2$ and absorb the fixed shift for large $q$. The remainder has relative odd upper log density at most $d_C-d(x_R)$ by the component and basin density theorems with dyadic lifting. Let $R\to\infty$ after the source limsup. This statement concerns harmonic weight averaged by source height. It supplies no small product estimate at equal times in two fixed branches. There is a second-moment consequence at the component level. Let $H_{\rm bad}(l)$ be the part of the phase sum from these exceptional sources. Then
$$\frac1K\sum_{0\le l<K}G_C(l)H_{\rm bad}(l)\longrightarrow0.$$
Indeed the contribution from sources already reaching $x_R$ in class $l$ equals $W_\infty(x_R)h_{R+l+1}(x_R)$ before restriction to bad sources. Its difference from $G_C(l)$ tends to zero uniformly for $l\ge0$ as $R\to\infty$, by the translated profile theorem. For fixed $R$, the sum of the bad contributions over $l<K$ is bounded by the exceptional reciprocal sum up to $X=x_R2^{6(K+R)}$, plus the exponentially small fixed-root endpoint tail of the primary lemma `ct-endpoint-tail` (divide its atom weight by $x_R$). Each source is counted at most once. This is $o_R(K)$. Multiply by the bounded profile, take the depth limit, then advance $R$. By positivity this controls both orderings of a pair with an exceptional source. Thus log heights of energy-bearing equal-phase pairs are confined in Cesàro weight to the same relative clock window for every fixed tolerance. It leaves unrestricted correlations *inside* that window.

A bounded nonnegative sequence alternating dominating blocks of constant 1 and repetitions of $(0,2)$ has mean one and oscillating square mean. Even simpler, identical constant profiles on two children of a synthetic tree have a persistent cross term. These examples test moment inferences only.

## Verification and scope

The [verifier](../results/phase5.29/verify.py) compares literal first-equality scans with independent branch grouping on inverse paths, and sums the infinite parent fan exactly using ternary periodicity. The inherited 5.27 verifier exercises convergent examples from papers 200 and 202. Changing finite starting heights cannot establish divergence. Numerical values of the external limiting densities are not used as finite certificates. The unresolved step is a divergence-specific bound for simultaneous amplitudes at two fixed distinct parents; the resonant identity, source clock and summable envelope allow positive flux there.
