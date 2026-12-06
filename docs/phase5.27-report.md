# Phase 5.27 — The inverse depth of a macroscopic Syracuse atom

**Outcome B, with the uniform predecessor floor as an external input.** Fix one divergent positive odd orbit. At its $i$-th odd state the first ternary depth with atom comparable to the height is $i+O(1)$, for every sufficiently small fixed comparison constant. More strongly, the entire height-normalized atom profile converges uniformly after translating depth by the elapsed odd clock. The limit vanishes at its left end and is positive at lag zero. An estimate on an actual finite block bounds the error in transporting the profile by the density of disjoint branches entering the block. The restriction permits a profile carried forward indefinitely by the same source. Nonsummable amplification remains open.

## Inputs and conventions

Write $C$ for the ordinary map, $U$ for odd acceleration, $P(y)$ for ordinary visitors including time zero, and $D(y)=\underline d(P(y))$. The external input **F** is $D(z)\ge c_0/z$ for every nonperiodic positive odd unit, with the *same* $c_0>0$. Throughout, unit means coprime to three. Natural-density existence is unnecessary for the main theorem. The [literature audit](phase5.27-literature-audit.md) distinguishes the reported formal results, the analytic dependencies and our own deductions. The translation theorem also uses the repository's [Phase 5.15 packing proof](phase5.15-report.md).

Let $x_i=U^i(x_0)$, with $x_0$ an odd unit. Each successor is a unit since $2^e U(x)=3x+1$. Nonperiodicity of the *endpoint* below means it never returns to itself. This allows paths which later enter a cycle. An infinite nonrepeating positive orbit goes to infinity since every bounded set is finite.

Take independent positive exponents of mass $2^{-e}$, partial sums $S_t$, and $B_k=\sum_{t=1}^k3^{t-1}2^{-S_t}\pmod {3^k}$. Write $\rho_k(y)=3^k\Pr(B_k=y\bmod 3^k)$, $\rho_0=1$. This law enumerates words, with no probabilistic assumption on an integer orbit. Set
$$
 f_y(k)=\rho_{k+1}(y)/y \quad(k\ge0),\qquad f_y(k)=0\quad(k<0).
$$
The extra digit gives zero weight to nonunit leaves. Indeed $\rho_1(z)=0,1,2$ for residues $0,1,2$, respectively. Summing over the first exponent gives the positive transfer operator with coefficient $3/2^e$ and inverse child $I_e(y)=(2^ey-1)/3$ whenever integral. Each such child is positive odd and maps to $y$. Nonzero higher-depth atoms on units follow by selecting a unit child repeatedly (the three successive admissible exponents cover all child residues mod 3).

## 1. Uniform finite-block bypass bound

Let $x_r,\ldots,x_s$ be a positive odd orbit segment with $r<s$ and nonperiodic endpoint. Write $p_{u,v}=\prod_{u\le i<v}3x_i/(3x_i+1)$, including empty products. For $k\ge0$, put $t=\max(r,s-k)$. Then
$$
 0\le R_{r,s}(k):= f_{x_s}(k)-p_{t,s} f_{x_t}(k-s+t)
 \le (2/c_0)\,\underline d(P(x_s)\setminus P(x_r)). \tag{1}
$$
Thus a single finite-depth excess controls a true density increment. The right side bounds the supremum over *all* depths, without deterioration with the length of the block.

**Proof.** Expand the operator $k$ times. A leaf $z$ receives normalized weight
$$
 \frac{\rho_1(z)}{z}\prod_{v:z\leadsto x_s}\frac{3v}{3v+1},
$$
where the product runs over odd departures. This follows by cancellation along each edge. At depth $k\ge s-r$, remove exactly the words starting with the reversed prescribed path from $x_s$ to $x_r$. At smaller depth remove only the prescribed leaf $x_{s-k}$. In either case the removed mass is precisely the subtracted term. At depth zero the remainder vanishes.

Distinct remaining leaves have incomparable forward orbits up to any later visit to one another: comparability would yield two visits to $x_s$. No remaining leaf can visit $x_r$ before $x_s$, since the prescribed suffix would then be present, or after it, since this would return to $x_s$. Nor can it be visited *from* $x_r$: a visit before $x_s$ would make it the prescribed leaf, and a later visit would return to $x_s$. Consequently its entire predecessor set lies in the bypass. The weights of nonunit leaves vanish. Each unit weight is at most $2/z\le2D(z)/c_0$. Sum first over finite sets of leaves, use disjointness and finite superadditivity of lower density, and take a supremum of nonnegative sums. This proves (1). The same proof without deleting leaves gives $\|f_y\|_\infty\le2D(y)/c_0$ for nonperiodic odd unit targets. No density of an infinite union was taken term by term.

More generally, any forward-incomparable finite set of off-path ancestors entering this segment for the first time through an off-path edge has disjoint basins inside the bypass, provided none can precede $x_r$ on their path to $x_s$. This holds for children of different spine positions other than the prescribed child; selecting an ancestor and a descendant on the same off-path branch would double count. At a unit $x$, the siblings $4x+1,16x+5$ have the same successor since their $3z+1$ multiply $3x+1$ by 4 and 16. The first is a unit for $x=1\bmod3$, the second for $x=2\bmod3$. A nonunit odd target has only its dyadic lifts as ordinary predecessors.


### Deep profiles detect every bypass gain

There is a converse to (1) if one also imports Valbuena's fixed-target Cesàro trace. For a fixed finite block on a divergent orbit put $B=P(x_s)\setminus P(x_r)$, $p=p_{r,s}$ and $\lambda=\tfrac12\log(4/3)$. Let $U_*$ be the absolute log-correction bound of Phase 5.15. Then
$$
 \lambda e^{-U_*}d(B)\ \le \lim_{K\to\infty}\frac1K\sum_{k=0}^{K-1}R_{r,s}(k)
 \ \le\lambda d(B).
 \tag{3}
$$
In particular the supremum of the finite arithmetic residuals is comparable to the true bypass density, with constants independent of both anchors and their separation. This compares a single supremum with the full mass including branches first reached arbitrarily deep.

**Proof.** Let $w_y(q)$ be the product of $3v/(3v+1)$ over odd departures from $q$ up to its first hit of $y$, and set it to zero on nonvisitors. For an odd-source function $g$ write
$$
 L_X(g)=\frac{2}{\log X}\sum_{\substack{q\le X\\q\ {\rm odd}}}\frac{g(q)}q.
$$
Valbuena's proposition `ct-weighted-density` gives $\beta_y=\lim_X L_X(w_y)=D_y$ in his notation. The factor two converts his odd harmonic sum to a relative odd logarithmic mean. At a nonperiodic odd target the cycle factor equals one, so `ct-canonical-identification` gives the depth Cesàro mean $\lambda\beta_y$ for $f_y(k)$. The index shift from $\rho_k$ to $\rho_{k+1}$ preserves this mean. Fix the block before taking $K\to\infty$. The finitely many $k<s-r$ terms and the fixed shift $s-r$ leave the Cesàro limit in (3) equal to $\lambda(\beta_{x_s}-p\beta_{x_r})$.

An odd visitor to $x_r$ first reaches $x_s$ after $x_r$, since a previous visit would force a cycle. First-hit products therefore factor pointwise:
$$
 w_{x_s}-p w_{x_r}=w_{x_s}\mathbf 1_B.
$$
Each member of $B$ joins the divergent orbit, so Phase 5.15 puts this last function between $e^{-U_*}\mathbf 1_B$ and $\mathbf 1_B$ on odd sources. To evaluate the indicator, let $A(X)=\#(B\cap[1,X])$. Natural densities of the two nested visitor sets exist, hence $A(X)=d(B)X+o(X)$. Both targets are odd, so $2n\in B$ exactly when $n\in B$. The odd count is $A_{\rm odd}(X)=A(X)-A(X/2)=d(B)X/2+o(X)$. Partial summation gives
$$
 \sum_{\substack{q\le X\\q\ {\rm odd},\,q\in B}}\frac1q
 =\frac{A_{\rm odd}(X)}X+\int_1^X\frac{A_{\rm odd}(t)}{t^2}\,dt
 =\frac{d(B)}2\log X+o(\log X).
$$
Thus $L_X(\mathbf 1_B)\to d(B)$. Applying $L_X$ to the pointwise bounds and passing to the limit proves (3) with the stated constants. Only the unweighted indicator uses natural density.

## 2. Translation in the odd clock

**Theorem.** Assume F. On any fixed infinite nonrepeating positive odd orbit starting at a unit, let $p_i=p_{0,i}$ and
$$
 H_i(l)=f_{x_i}(i+l)/p_i,\qquad l\in\mathbb Z .
$$
These bounded functions increase pointwise to a bounded $H$, **uniformly** on the entire integer line. Moreover $H(l)\to0$ as $l\to-\infty$, and $H(0)\ge\rho_1(x_0)/x_0>0$. The profiles without the product normalization converge uniformly to $p_\infty H$, where $p_\infty>0$.

**Proof.** Phase 5.15 gives $\sum_i1/x_i<\infty$ on the shortcut orbit, hence on its odd subsequence. Thus $p_i\downarrow p_\infty>0$. Let $B_i=P(x_{i+1})\setminus P(x_i)$, with disjoint $B_i$ by deterministic nesting. At lags with $i+1+l\ge1$, apply (1) to the single edge. At $i+1+l=0$ the older function vanishes and the new term is at most $2/(p_{i+1}x_{i+1})$. At smaller arguments both terms vanish. Consequently
$$
 0\le H_{i+1}-H_i,\qquad
 \|H_{i+1}-H_i\|_\infty\le\frac2{p_\infty}
 \left(\frac{\underline d(B_i)}{c_0}+\frac1{x_{i+1}}\right).
$$
Finite superadditivity gives $\sum_i\underline d(B_i)\le1-D(x_0)$. Hence the increments are summable in supremum norm. Each fixed $H_i$ vanishes for $l<-i$, giving the left limit by uniform approximation. At lag zero use monotonicity from $H_0(0)$. Multiplication by $p_i$ proves the last assertion.

**First detectable depth.** Take any fixed $0<\epsilon<p_\infty\rho_1(x_0)/x_0$. The minimum $m_i=\min\{m\ge1:\rho_m(x_i)\ge\epsilon x_i\}$ exists and satisfies
$$
 i-O_{x_0,\epsilon}(1)\le m_i\le i+1.
$$
The upper bound follows at lag zero, including the first iterate. Uniform convergence and the vanishing left tail bound all depths with $m-1-i$ sufficiently negative, absorbing finitely many early indices. There is no claim of an effective offset. The depth counts odd steps; sampling at first doublings uses their actual odd indices, never the number of doublings as a substitute.

In particular $x_i+1\le (3/2)^i(x_0+1)$, by the single-step bound. Thus $h(x_i)=\lfloor\log_3 x_i\rfloor$ lies linearly far to the left of $i$ eventually. The fixed source can account for a persistent atom at depth $i+1$ while the entire range $k\le i-L$ has arbitrarily small normalized amplitude as $L\to\infty$, uniformly for sufficiently late $i$. This identifies a loss of information when only the height-based depth is inspected.

## 3. Quantitative bridge and its limits

Start a first-doubling block at $a=x_r$ and end it at $b=x_s$ on a divergent orbit. A crossing exists, and the previous odd state is at most $2a-1$, so $2a\le b\le 3a-1<4a$. Write $a_j$ for successive anchors. Their logarithms grow between two affine functions of $j$ of positive slope. With natural densities $d$ and $G_j=d(a_{j+1})/d(a_j)-1$, positivity at the fixed initial unit and nesting give $\sum\log(1+G_j)\le-\log d(a_0)$ and directly $\sum G_j\le(1-d(a_0))/d(a_0)$. For fixed $c>0$, successful indices $G_j\ge c/\log a_j$ have finite harmonic sum. For any fixed tail starting at $J$, their count up to $N$ divided by $N$ is at most $J/N+C\sum_{j\ge J,\,successful}1/(j+1)$; take $N\to\infty$ first. Anchors on divergence exceed one.

An explicit sufficient arithmetic condition on a block is the existence of an integer $k\ge s-r$ such that
$$
 \frac{\rho_{k+1}(b)}b-p_{r,s}\frac{\rho_{k+1-(s-r)}(a)}a\ge\frac{q}{\log a},\qquad q>0. \tag{2}
$$
The left side uses two finite ternary distributions and the exact valuations on the given segment. It requires no natural densities or asymptotic counts to evaluate. One may replace the logarithmic denominator by the integer bit length for a rational certificate. By (1), $G_j\ge c_0 q/(2\log a_j)$ since $d(a_j)\le1$. Smaller depths have their own prescribed-leaf subtraction in (1). The same result follows from a truncated sum over explicitly enumerated off-path leaves if that sum meets the threshold. For any disjoint sequence of blocks the sum of their depth suprema in (1) is at most $2/c_0$. A macroscopic atom on its own cannot trigger (2): a complete inherited atom is transported with the prescribed product.

Set $E(a)=a d(a)/\rho_{h(a)}(a)$. Valbuena's proposition `ct-cylinder-max` bounds the mass of every depth-$k$ cylinder by $(2k+3)2^{-k}$ for $k\ge1$. His stationary series modulo $3^k$ is exactly $B_k$, since the terms after $k$ vanish on projection. Our full-Haar normalized atom is $3^k$ times that mass. Thus $\rho_k(y)\le(2k+3)(3/2)^k$. At $h=\lfloor\log_3 x_i\rfloor\ge1$, nesting gives $d(x_i)\ge d(x_0)>0$, and the unit denominator is positive. Since $(3/2)^h\le x_i^{1-\log_3 2}$,
$$
 E(x_i)\ge\frac{d(x_0)x_i^{\log_3 2}}{2h+3}
 \ge \frac{d(x_0)\log 3}{5}\frac{x_i^{\log_3 2}}{\log x_i}
 \qquad(x_i\ge3).
$$
This gives the stronger polynomial exponent at every sufficiently late odd state with one logarithmic loss, independently of the separate sharp maximal-atom certificate.

The published forum maximum estimate, if used, gives $E(a_j)\ge(3/5)d(a_0)a_j^{\log_3 2}$. The independent elementary bound $\rho_k\le2^k$ already gives the weaker polynomial exponent $1-\log_3 2$: the transfer operator has total row weight at most two. The sharp estimate concerns full-Haar normalized mass. At $a=1$ use $h=0,\rho_0=1$; positive-depth nonunit denominators vanish. None of the depth localization proof uses the sharp maximum.

### A residue condition producing actual side mass

There is a concrete family where a deep side branch improves the immediate-sibling floor by an arbitrarily large factor in the arithmetic bound. Suppose $x>1$ is an odd unit, $x\equiv7\pmod8$, $k=v_3(2x+1)\ge1$, and $b=U^2(x)$ is nonperiodic. The first two valuations are one and $b$ is the first doubling. With $s=4x+1$, the integer
$$
 z=(2/3)^{k-1}(4x+2)-1
$$
is a positive odd unit. Each inverse-one step takes $u+1$ to $2(u+1)/3$; at least one ternary factor survives in $z+1$. Thus $z$ reaches $s$ and then $U(x)$, bypassing $x$. Finite superadditivity and F give
$$
 \underline d(P(b)\setminus P(x))\ge c_0/z
 > c_0 (3/2)^{k-1}/(4x+2).
$$
The same side subtree works on any unit edge with $k\ge1$, independently of the forward valuations. Along one divergent orbit the side basins for these edges are disjoint, hence the sum of $(3/2)^{v_3(2x+1)-1}/(4x+2)$ over all such odd states is finite. This argument improves the reciprocal *certificate* by the indicated factor; it does not estimate the ratio of the two actual sibling densities.

The class has convergent members for arbitrarily large $k$ under the published fixed-modulus progression-independence input of paper 12 §5: choose a fixed nonperiodic unit target reaching 1, for instance 5. Its positive-density predecessors occupy every residue class modulo any fixed modulus with the common density relative to that class. Indeed paper 12, Lemma 2 gives $o(X)$ adjacent membership changes up to $X$, so counts in neighboring residue classes at any fixed modulus differ by $o(X)$. Choose the CRT class $x=7$ modulo 8, $2x+1=3^k$ modulo $3^{k+1}$ in $P(5)$. For such $x>5$ the first doubling $b$ lies on the path to 1 and exceeds 1, hence is nonperiodic. This argument gives no moving-modulus onset. In particular the valuation can grow among actual convergent examples. On paper 202's selected starts $x\equiv-1\pmod3$, this side resonance is absent. Even $k\le\log_3(2x+1)$ limits this individual certificate to a vanishing power at large $x$; more disjoint mass is required at fixed positive density.

**Finite passage.** Conditional on paper 12 (16), choose $Y=\lceil b^{1.002}\rceil$, $W_Y$ uniform on odds in $[Y,2Y)$, any fixed $A>1$, $0<\eta<5/143$. Both $P(a)$ and $B=P(b)\setminus P(a)$ are invariant under deletion of the first ordinary step above $b$; each member enters $[1,b]$. Thus for either set of density $d$, its octave probability differs from $d$ by at most $C_A d(\log Y)^{-\eta}+C'_A(\log Y)^{-A}$. For $d(a)\ge\delta>0$, a certified lower fraction $p_B\ge q p_{P(a)}/\log a$ implies $G\ge(q-o_{\delta,q}(1))/\log a$, uniformly at large $a$, by isolating $d(B)$ in the upper bound for $p_B$ and lower bounding $p_{P(a)}$. An operational certificate can instead compare a proven lower bound for $p_B$ with an upper bound for $p_{P(a)}$. A hit of $b$ without a prior $a$ suffices for membership on these nonperiodic paths. Unfinished runs give unknowns. Constants and numerical onset are unavailable. This transfer cannot supply the finite fraction it requires.

**Which cases are left?** An exponent-one climb transports the old profile along the same inverse word; paper 202 makes this issue quantitative. Distinct wave junctions yield distinct off-path siblings, yet Phase 5.15 gives a *finite* reciprocal sum even if every odd edge is used. Descents can yield larger sibling weights at low heights, with the same global summability. The persistent residual prime excess, the crossing alternative and anti-concentration in 5.18–5.21, and the high marked heights of 5.24 concern the original shortcut clock. They give no estimate on the difference of the two depth profiles in (2). The equal-endpoint fibers in 5.25 provide many legal paths; multiplying their number by a constant ignores their unequal valuation weights and possible common suffix. Formula (1) specifies exactly which contribution is eligible. A positive upper density of blocks satisfying (2) for one fixed $q>0$, or any nonsummable sequence of residuals, would exclude divergence. Neither is proved. Fixed-root inverse clock laws concern typical inverse rays and supply no moving-root bound at the specified depth.

[Exact verifier](../results/phase5.27/verify.py)

The bounded research verifier runs from the repository root with `(ulimit -v 262144 && PYTHONPATH=src timeout 30 python results/phase5.27/verify.py)` on Linux (256 MiB address space, 30 wall seconds). It checks 1,188 block/depth pairs by two exact evaluations including the full geometric exponent tails, twelve increasing side-branch valuations, five published example inputs, a 46-step first-doubling delay and a long valuation-one climb.
