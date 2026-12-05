# Phase 5.19 — Dynamic consequences of persistent excess

**Outcome B — structural progress.** On each hypothetical divergent positive orbit, for each fixed finite pool, a positive fraction of the first $N$ inputs begin windows of length proportional to $\log N$ throughout which the adjusted level exceeds the critical cap by a fixed positive multiple of $\log N$. These beginnings lie in waves with high endpoint minimum. In each successor odd run a separate trimmed sum bounds total losses against the exact linear rise in parity level. The proof also bounds the number of wave inputs that can suffer a forward loss, at any specified loss and duration. It gives no strict upper budget.

## Question and baseline

Can the excess of [Phase 5.18, Theorem 1](phase5.18-report.md) disappear immediately after the odd inputs that carry its weight? PR #22's head was `6baafc17fd5412777892cabf370a2deea0051ede`. Its verified merge into main, `4108d58467de92c34e1e812c9af5b46dec8be039`, is the baseline. All logs below are natural unless a base is displayed.

Fix a positive integer $n$ and a finite prime pool $S$, possibly empty. From $x_0=n$, halve even inputs and send odd inputs to $(3x+1)/2$. For the odd count $q_t$ strictly before $t$, set
$$L_t=\log n+q_t\log3-t\log2,\qquad s_t=\sum_{p\in S}v_p(x_t)\log p,\qquad A_t=L_t-s_t.$$
Index all maximal odd runs from $t_0=v_2(n)$. Their odd lengths $k_i=v_2(x_{t_i}+1)$ and following even lengths $g_i$ give $t_{i+1}=t_i+k_i+g_i$. A wave has $k_i\ge2$. For integer $N\ge2$ set $z=\log(3N)$ and $J_i=\min(A_{t_i},A_{t_{i+1}})$, also defining $J_i$ on singletons for the consecutive-run identity. The inherited excess $R_N(S,1)=\sum_{t_i<N,\ k_i\ge2} k_i(J_i-z)_+$ retains the full length and the next odd start, even beyond $N$. Our forward observation is explicitly clipped. A physical wave input $t$ belongs to exactly one interval $[t_i,t_i+k_i)$, written $i(t)=i$.

## 1. Propagation across a shared endpoint

For every positive source, every pool and every pair of consecutive runs, define
$$D_i=k_i\log(3/2)-g_i\log2+s_{t_i}-s_{t_{i+1}}.$$
Then $D_i=A_{t_{i+1}}-A_{t_i}$ by summing the parity increments. Subtracting the two minima at their shared endpoint gives exactly
$$J_{i+1}=J_i+(D_i)_+-(-D_{i+1})_+.$$
For any fixed cap $b$, subtract $b$ before taking the positive part of the right side to obtain the next excess per unit weight. The identity requires consecutive **runs**. Iteration through intervening singletons is necessary for nonadjacent wave edges. Neither sign is controlled by sharing one endpoint. Section 4 exhibits arbitrarily large losses.

**Propagation into the next run.** For every $i$, every even state in the gap between run $i$ and run $i+1$ has $A_v\ge J_i$. More strongly, put $a=t_{i+1}$, $k=k_{i+1}$, $\ell=\log(3/2)$ and $m=|S\setminus\{2\}|$. Throughout the next odd run,
$$A_{a+r}\ge J_i+r\ell/2,\qquad 0\le r<k, \tag{R}$$
apart from at most
$$m\left(1+\frac{\log(\max(1,k-1))}{\log(1+\ell/(2m\log3))}\right)$$
positions if $m>0$, and none if $m=0$. The initial position always satisfies (R). The bound is useful for long next runs, irrespective of how large the incoming level was. For fixed $S$ and every sufficiently long next run, at least one position in its last half (offset $r\ge\lfloor k/2\rfloor$) therefore attains $A\ge J_i+\lfloor k/2\rfloor\ell/2$.

**Proof.** On each even step $A$ decreases by $(1-\mathbf1_{2\in S})\log2\ge0$, so the entire gap dominates its destination. On the next run $L_{a+r}=L_a+r\ell$ and $L_a\ge A_a\ge J_i$. A failure with $r\ge1$ therefore requires $s_{a+r}>r\ell/2$. When $m>0$, color it by a prime contributing more than $r\ell/(2m)$. For failures $r<r'$ of one color, put $d=r'-r$. The exact odd-run formula gives
$$2^d x_{a+r'}=3^d x_{a+r}+(3^d-2^d).$$
The smaller prime power divides the positive remainder, and exceeds $\exp(r\ell/(2m))$. Hence $r'>(1+\ell/(2m\log3))r$. Starting at an integer at least one, a geometric sequence of such offsets up to $k-1$ has the asserted count. For $m=0$ every odd input has $s=0$. Finally a logarithmic exceptional count is eventually smaller than the size of the last half. This proves an individual-run amplitude bound, even though its final endpoint minimum may collapse. ∎

**Cumulative loss inside the next run.** There is a stronger estimate on the total amplitude lost. Let $Q=S\setminus\{2,3\}$ and $m'=|Q|$. For each $p\in Q$ let $d_p$ be the multiplicative order of $3/2$ modulo $p$ and $b_p=v_p(3^{d_p}-2^{d_p})$. Set
$$C_S=\sum_{p\in Q}\frac{\log p}{d_p}\left(b_p+\frac{1}{p-1}\right).$$
For every positive source and every pair of consecutive runs, write $a=t_{i+1}$ and $k=k_{i+1}$. There is a set $E_i\subseteq\{0,\ldots,k-1\}$ with $|E_i|\le m'$ such that
$$\sum_{r\notin E_i}(J_i+r\ell-A_{a+r})_+\le C_S(k-1). \tag{T}$$
Here and below the sum over $r$ is confined to the indicated run. For each prime delete one position of maximal depth (ties may be broken arbitrarily). The union is $E_i$. The prime 2 is absent at odd times, and every state of this run is a 3-adic unit: the preceding odd step produces a unit modulo 3 and halving preserves it. This includes the first state after the preceding gap.

For a fixed $p\in Q$ and $e\ge1$, the spacing of two hits of $p^e$ is a multiple of $D_e=d_p p^{(e-b_p)_+}$ by the displayed odd-run formula. Indeed $p\mid 3^d-2^d$ requires $d_p\mid d$. For $d=d_p j$, the valuation is $b_p+v_p(j)$. To see this, for units $B,B+v$ with $p\mid v$, raising to a positive exponent coprime to $p$ preserves the depth of their difference by the binomial expansion. Raising to $p$ increases it by exactly one: the first term has depth $v_p(v)+1$ and all higher terms have greater depth for odd $p$. Apply this to $B=2^{d_p}$, $v=3^{d_p}-2^{d_p}$. This proves the claimed spacing without a distribution hypothesis.

If there are hits at level $e$, the deleted maximum for this prime is one of them. The number of surviving hits is therefore at most $\lfloor(k-1)/D_e\rfloor$. Summing their log contributions over $e$ and using $\sum_{e\ge1}D_e^{-1}=(b_p+1/(p-1))/d_p$ bounds the surviving smooth log by $C_S(k-1)$ after summing over primes. Since $L_{a+r}\ge J_i+r\ell$, this proves (T). In particular for every $v>0$ the number of offsets losing more than $v$ against that line is at most $m'+C_S(k-1)/v$.

For any real cap $y$ and any $i$ with $J_i\ge y$, put $K=(k-m')_+$. A forward consequence with the original time units is
$$\sum_{r=0}^{k-1}(A_{a+r}-y)_+
\ \ge\ K(J_i-y)+\ell K(K-1)/2-C_S(k-1). \tag{F}$$
Drop the exceptional positions, apply (T), and use that any $K$ distinct nonnegative offsets sum to at least $K(K-1)/2$. For any finite set of such incoming indices the right sides add: distinct successor odd runs have disjoint input times. To bound a sum on $[0,N)$ this way, retain only indices with $t_{i+1}+k_{i+1}\le N$. This is a lower bound for the actual time spent at high adjusted levels, weighted by the amount above the cap. The endpoint excess $R_N$ samples a different quantity. For a long successor the quadratic term measures amplification inside the run even when the next edge minimum drops. ∎

## 2. A finite bound on forward losses

For all $n,S,N$ as above, all integers $0\le h<N$, all real $u>0$, set $m=|S\setminus\{2\}|$, $a=2m+1$, $b=4m^2\log3+2\log2$. Among physical wave inputs $0\le t<N-h$ at most
$$ (h+1)(a+bN/u) \tag{1}$$
satisfy
$$\min_{0\le j\le h} A_{t+j}<J_{i(t)}-h\log2-u.$$
No nonrepetition or growth hypothesis enters. The same exceptional set bound holds for **all odd origins**, with $L_t$ in place of $J_{i(t)}$. Thus for any real $y$, the count of wave origins with $J_{i(t)}>y$ is at most the count of these same origins with forward minimum $>y-h\log2-u$, plus (1). In this comparison both counts use $t<N-h$.

**Proof.** Each step loses at most $\log2$ in $L$, and $L_t\ge L_{t_i}\ge J_i$ throughout the odd inputs of a wave. A failing odd origin must therefore see some $s_v>u$ in its closed forward window. We cover such odd origins in three lists.

* For the odd-prime part exceeding $u/2$ at an odd time, mark that time. For the odd-prime part exceeding $u/2$ at an even time, mark the **first even time of its even run**. Halving preserves all odd-prime depths there. The initial even preamble cannot be reached forward from an odd origin. Any odd origin seeing the interior of a marked even run lies strictly before its first even time. Consequently each mark covers at most $h+1$ odd origins, including the case $h=0$.
* Bound the two lists separately on $[0,N)$. If $m=0$ they are empty. Otherwise color each mark by an odd prime contributing more than $u/(2m)$. Between two marks of one color on the same list, at distance $d$, there is an odd input in the half-open intervening interval. For the odd list the first mark suffices. For the first-even list, distinct even runs are separated by an odd input. Iteration gives $2^dx_{v+d}=3^qx_v+F$ with $0<F\le3^d-2^d$: at offset $j$ an odd step replaces $F$ by $3F+2^j$ and an even step preserves it. This proves the bounds by induction from zero. The smaller of the two powers of the color prime divides $F$, so $d\log3>u/(2m)$. Summing disjoint successive separations per color bounds each list by $m+2m^2N\log3/u$. This extends the [5.16 return proof](phase5.16-report.md) to the first even times without charging every halving.
* If $2\in S$ and the binary contribution exceeds $u/2$, its even run has length $g>u/(2\log2)$. Mark its first even time. The completed marked runs are disjoint, and at most one run extends past the prefix. This costs at most $1+2N\log2/u$ marks, each covering at most $h+1$ odd origins as above.

Adding the bounds proves (1), allowing duplicate coverage. We count each origin once even when many of its future states or several primes witness a loss. The proof uses the actual origin's parity. A start already deep inside an even run could see a bad state without seeing the first even time. ∎

In particular, on any fixed positive orbit, for every $\gamma>0$ and integer sequence $0\le h_N=o(z)$, all but $o(N)$ wave origins with $t<N-h_N$ have forward minimum at least $J_{i(t)}-\gamma z$. Use $u=\gamma z/2$ and $h_N\log2\le\gamma z/2$ eventually. This is a count on the incoming-weight clock, not a count of edges.

## 3. Logarithmic windows on a hypothetical divergent orbit

Fix $n$ whose positive orbit diverges, and fix $S$ before taking limits. Write $c=2\log_3 2-1$, and take the positive $\epsilon=\epsilon(S)$ of Phase 5.18, Theorem 1. With $b$ as in (1), put
$$\eta=\min\{\epsilon/(4\log2),\ c\epsilon/(32b)\},\qquad h=\lfloor\eta z\rfloor.$$
For **every sufficiently large integer** $N$, at least $cN/2$ physical wave inputs $0\le t<N-h$ satisfy simultaneously
$$J_{i(t)}>(1+\epsilon)z,\qquad
 A_v>(1+\epsilon/2)z\quad(t\le v\le t+h). \tag{2}$$
This includes even states, singleton runs, and every junction within each window. If two endpoints of any later edge lie in the window, its $J$ exceeds the same lower threshold.

**Proof.** The clipped wave mass has lower limiting fraction at least $c$ by [5.4 §2](phase5.4-report.md). The full weight at $J_i\le(1+\epsilon)z$ is eventually at most $cN/4$ by [5.18, Theorem 1](phase5.18-report.md). The clipped low weight is bounded by the full low weight. Dropping the last $h$ possible origins costs at most $h=o(N)$. This leaves lower limiting fraction at least $3c/4$ before forward losses. Apply (1) with $u=\epsilon z/4$. The exceptional fraction has limsup at most $4b\eta/\epsilon\le c/8$, and $h\log2+u\le\epsilon z/2$. The remaining lower limiting fraction is at least $5c/8>c/2$, proving (2). The scalar liminf for $R_N$ alone would not justify the clipping or the positive density. The proof uses the stronger level-set assertion inside Phase 5.18. ∎

Selecting the earliest remaining origin and discarding all origins in its closed window produces at least $cN/[2(h+1)]$ pairwise disjoint windows, since each discard removes at most $h+1$ origins. On all their times $x_v/\prod_{p\in S}p^{v_p(x_v)}>(3N)^{1+\epsilon/2}$, since $\log x_v\ge L_v$ by the exact positive affine correction. In particular these windows furnish a prefix height lower bound on whole intervals. At least $c\epsilon Nz/2$ excess is already witnessed by the distinct input units in (2), even if each unit's excess is capped at $\epsilon z$. This constrains concentration in **time**. Many of the units may still belong to one long wave, and arbitrarily high levels may still dominate the uncapped sum.

## 4. Failure modes

**A fixed next length gives no bounded loss per junction.** Take $S=\{7\}$ and the parity word $1101101$. Both consecutive edges have $(k,g)=(2,1)$. Their starts $x,y,w$ satisfy $8y=9x+5$ and $64w=81x+85$. For every integer $e\ge1$, prescribe $81x+85\equiv0\pmod{7^e}$. Combine this with the word's residue modulo $2^7$ by CRT. The word has such a residue by parity lifting ([5.18 §5](phase5.18-report.md)). There are arbitrarily large positive representatives. Modulo 7, $w=0$, $y=-5/9$ and $x=-85/81$ are respectively zero, nonzero and nonzero. Put $d=\log(9/8)>0$. Then $J_0=\log x$ and $J_1\le\log x+2d-e\log7$. The loss is unbounded while both lengths and gaps stay fixed and the incoming $J_0$ can be arbitrarily high. With an empty pool the same two positive drifts give $J_1-J_0=d>0$. More generally any prescribed next length is compatible with arbitrarily high incoming $J$ over varying sources by the depth-preserving word lift in 5.18. None of these families varies the horizon on one fixed source.

**Why (T) trims positions.** With the same pool and word, impose $27x+23\equiv0\pmod{7^e}$ instead. CRT again gives positive representatives. Now the second odd input of the successor is $(3y+1)/2=(27x+23)/16$ and has depth at least $e$, while $x$ and $y$ are units modulo 7. Hence $J_0=\log x$ and the loss against $J_0+\ell$ at that offset is at least $e\log7-d$. This diverges with $e$ even though $k=2$. A source-uniform version of (T) with no deletions fails.

**Even-state and weighting pitfalls.** Between two times inside a single even gap the affine remainder is zero. For example $2^g7^e$ retains its 7-depth through $g$ halvings. A return-spacing argument on every even time would fail. Also, a positive scalar moment alone permits a single arbitrarily high observation to supply the entire lower bound. Finally, (2) counts windows starting within the contributing wave. It guarantees no subsequent run boundary within $h$ steps, as prescribed long odd words demonstrate over varying sources. Packing windows counts disjoint time intervals rather than distinct runs.

## Verdict and next question

The geometric spacing of losses in the next odd run, the cumulative successor-run inequality (F), the finite window estimate and the all-state windows give a dynamical restriction beyond the two endpoint levels. Rapid growth within a window is unnecessary: (2) bounds the level from below, with no positive lower bound on its drift. Neither the finite estimate nor the density result bounds the moment from above. Whether the windows can persist across unbounded horizons on one positive source, and the status of divergence and nontrivial cycles, remain open.

A next test is to fix this same source and pool, order the disjoint windows greedily as above, and measure how many distinct completed run boundaries they cross. A useful first target would be a fixed-source upper bound on the share of their times that can belong to runs longer than the window, independent of an assumed bound on $R_N$. Without such control, persistence in physical time need not entail repeated propagation into new edges.

## Verification

Run `PYTHONPATH=src python results/phase5.19/verify.py` from the root with assertions enabled. It constructs states step by step, tests incidence coverage against actual forward minima at every admissible window in the sampled prefixes, checks prime-power spacing and the trimmed loss budget, and checks the consecutive minima and the CRT loss families in exact arithmetic. These checks concern finite assertions only.

The Phase 5.19 script passed 1,656 prefix/pool/cutoff cases, a prescribed 48-input successor, and both CRT constructions at 24 depths. The Phase 5.18 verifier also passed (1,920 prefixes and eight lifted families), as did all 109 existing unit tests.
