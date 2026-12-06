# Phase 5.31 — Fixed-anchor transport and the cost of copying its valuation words

**Outcome B — Substantive structural progress.** On one hypothetical escaping orbit, all its off-path parents together carry exponentially little mass from long exact copies of an anchored segment, even when the copies have an additional, linearly long, unrestricted incoming part. The strongest version allows an arbitrary additional word before first entry, with a delay growing exponentially in the copied length in a specified range. The estimate sums over merger sites and observation depths. It does not charge the original mass traveling down the orbit. No inverse law or density floor is needed for the estimate.

## 1. Two-sided arithmetic

All states here are positive odd integers. Fix an odd unit $y=x_0$ (prime to three), $x_{i+1}=U(x_i)$, and assume its orbit is nonrepeating wherever an infinite spine is used. Put $a_i=v_2(3x_i+1)$, $A_n=\sum_{i<n}a_i$, $D_n=2n-A_n$. For a forward word $e_0,\ldots,e_{k-1}$ write $S_i=\sum_{l<i}e_l$ and $R(e)=\sum_{i<k}3^{k-1-i}2^{S_i}$. Empty sums are zero. If $b$ is the actual incoming word from $q$ to $y$ of length $m$, $B_m=\sum b_i$, and $a$ is the outgoing prefix to $x_n$, then
$$
2^{B_m}y=3^m q+R(b),\qquad 2^{A_n}x_n=3^n y+R(a),
$$
$$
2^{B_m+A_n}x_n=3^{m+n}q+3^n R(b)+2^{B_m}R(a).
$$
Induction appends an exponent by sending $R$ to $3R+2^{S_k}$. The last equation and all its overlapping subblock versions telescope. They provide no extra filter on an incoming source once the intermediate integer is fixed.

For a prescribed positive-exponent word the terminal condition is one class modulo $3^k$, namely $2^{S_k}v\equiv R(e)\pmod {3^k}$. Dividing backwards by three one step at a time proves sufficiency: reduction mod 3 forces the last inverse child $(2^{e_{k-1}}v-1)/3$ integral, and substitution leaves the shorter congruence. An integral child of a positive odd parent is positive odd, hence has the exact prescribed valuation. In the other direction the initial class is $3^k q+R(e)\equiv2^{S_k}\pmod {2^{S_k+1}}$. The unique odd class is sufficient by successively peeling the first steps (or lifting the final odd state backwards modulo powers of two). In particular $0<q<2^{S_k}v/3^k$ for $k>0$. For fixed incoming and outgoing words their constraints on $y$ are one ternary and one binary class. CRT gives arbitrarily large positive representatives. Fixing a specific $y$ requires membership at every specified precision. For example, an outgoing binary class of modulus exceeding $y$ must have least nonnegative representative exactly $y$. For an actual word already at $y$, attaching its actual continuation imposes nothing further. The size of *other* positive representatives at a deep ternary precision is the restriction exploited below.

## 2. Deficits and repeated observations

Set $c(x)=3x/(3x+1)$, $p_n=\prod_{i<n}c(x_i)$ and $C_{s,t}=\sum_{s\le i<t}\log(1+1/(3x_i))$. With $h=2-\log_2 3$,
$$
D(s,t)-h(t-s)=\log_2(x_t/x_s)-C_{s,t}/\log 2.
$$
This follows by taking logarithms of each actual step. Nonrepetition implies escape and $C_{0,n}=o(n)$ by Cesàro averaging. More strongly [5.15 §4](phase5.15-report.md) bounds the count of shortcut states below $X$ by $O(X^\alpha)$ for an absolute $\alpha<1$. The odd states are a subset, so summing $1/x_i$ on dyadic shells gives convergence. Thus $p_n\downarrow p_\infty>0$ and $\sup_{t\ge s} C_{s,t}\to0$. In particular
$$
\liminf D_n/n=h+\liminf (\log_2 x_n)/n\ge h,\qquad D_n-hn\to+\infty.
$$
Strict improvement in the rate requires a positive lower exponential escape rate. Also $D(s,t)\le t-s$ since every exponent is positive.

There are infinitely many strict future minima (take the minimum of each remaining integer tail). At each such $s$, every later $t$ satisfies $D(s,t)\ge h(t-s)-C_{s,\infty}/\log2$. One can choose successive minima arbitrarily far apart and obtain this bound also for every union of consecutive chosen intervals. Additivity prevents treating the resulting tests as independent. A deficit below the line by $u$ on a general interval implies $x_t/x_s=2^{-u}\exp(C_{s,t})$ exactly. All compensating transitions are constrained by these ratios and positivity. The lower bound at a minimum need not hold on every interior subinterval. More quantitatively, for any $\beta>\alpha$, $\sum_{n\ge0}2^{-\beta(D_n-hn)}<\infty$: the summands equal $(y/x_n)^\beta\exp(\beta C_{0,n})$ and dyadic orbit packing applies. Thus a repeated small excess at separated horizons incurs an actual summable single-orbit budget, even though its inherited inverse mass survives. Section 4 retains the actual $A_j$ at each observation, without extrapolating a typical valuation word.

## 3. What transported mass counts

Write $W_k(q)$ for the product of $c$ over $k$ departures. The discrete layer $\mu_{v,k}$ on actual odd sources of $U^kq=v$ gives mass $W_k(q)/q=3^k2^{-S_k}/v$ by telescoping. Write $h_k(v)=\rho_k(v)/v$ for its total. Thus $\rho_0=1$, and $\rho_k$ is the full-Haar normalized ternary cylinder mass, including nonunit leaves. It depends only on the terminal residue modulo $3^k$.

For any fixed $m$ the source space $L_m=\{q:U^mq=y\}$ is common to all continuations. At horizon $n$ its contribution to $\mu_{x_n,m+n}$ is exactly $p_n\mu_{y,m}$, the source unchanged, the total translated by $A_n$. The joint height, residue of the source and all incoming prefix marks remain functions on this same space. For events $E_n$ pulled back to it and nonnegative weights $w_n$, the exact charge is
$$
\sum_n w_n p_n\mu_{y,m}(E_n)
=\int_{L_m}\sum_n w_np_n {\bf1}_{E_n}(q)\,d\mu_{y,m}(q).
$$
This is finite additivity followed by monotone convergence. For any one transported bin or measurable subset $E$ repeated at all horizons, the optimal multiplier is exactly $\sum_n w_np_n$ if $\mu_{y,m}(E)>0$. Thus an unweighted horizon-uniform budget for repeated deficit observations on that bin is impossible under the nonrepetition hypothesis itself. For instance the inherited deficit *increment* is exactly $D_n$ for every source, and $p_n\ge p_\infty$. Different $L_m$ are disjoint for a nonreturning $y$, since a double hit would return to $y$. Their unrestricted reciprocal reference measure need not be finite. This explains why a genuine new-mass estimate must look away from the prescribed path.

## 4. An exponential bound at all side entries

Let $V$ consist of all positive odd $v\ne x_i$ with $U(v)=x_{i+1}$ for some $i\ge0$. Every $v$ has one such index, and none is on the spine. At the side parent measure paths before multiplying by $c(v)$ for the last edge to the spine. This upper-bounds their contribution at first entry. Further repetitions *after* entry are not counted.

**Theorem.** Fix the spine above. For integers $j,r,d\ge0$, let $k=j+r$. At each $v\in V$ measure sources at depth $k+d$ whose **last** $k$ forward exponents are $b$ followed by $a_0,\ldots,a_{j-1}$, where $b$ ranges over every genuine length-$r$ incoming word at $y$. The earliest $d$ exponents are completely unrestricted. Write $M(j,r,d)$ for the sum of those layer masses over $v$. There is $K_y$ such that for $k\ge K_y$,
$$
 M(j,r,d)\ll (1+k)(1+r)(1+d)\,2^{-A_j-r}(3/2)^d. \tag{1}
$$
The implied constant is absolute. For each fixed $\epsilon>0$, summing over **all** $j,r,d$ with $j+r\ge K$ and
$$ d\log_2(3/2)\le A_j+r-\epsilon(j+r) \tag{2} $$
costs $O_{y,\epsilon}((1+K)^5 2^{-\epsilon K})$ for large $K$. With $d=0$ the sum is $O((1+K)^3 2^{-K})$ for $K\ge K_y$. No restriction on incoming height, prefix distribution, site index or total valuation in the free part is imposed. These are bounds on a sum of specified layer weights with multiplicity, not probabilities under one randomly selected root.

**Proof, arithmetic matching.** Each candidate length-$k$ word already occurs at $x_j$. Its presence at $v$ is equivalent to $v\equiv x_j\pmod {3^k}$ by §1. Thus even a single common word forces agreement of the entire length-$k$ inverse language (possibly empty at a nonunit). For a matched word of total $T$, its new beginning is $z'=z+2^T(v-x_j)/3^k$, where $z$ is its beginning at $x_j$. This identity tracks the integer representative as well as the cylinder. At the side parent its contribution including the free part is exactly $3^k2^{-T}\rho_d(z')/v$ by splitting the transfer sum. In particular with $d=0$ summing gives precisely
$$ M(j,r,0)=3^j2^{-A_j}\rho_r(y)\sum_{v\in V:\ v\equiv x_j\ (3^k)}1/v. \tag{3} $$
For $d>0$ the same expression times $\sup_z\rho_d(z)$ is an upper bound. Distinct inverse words at a fixed depth have distinct sources by determinism, including those starting on nonunits. The unrestricted words at the new beginnings can be entirely different from the ones at the original beginnings.

There is also a formula with the free depth kept exactly. At a matched $v$, reversing just the prescribed $j$ edges gives $y'=y+2^{A_j}(v-x_j)/3^j$. Since $y'\equiv y\pmod {3^r}$, *every* length-$r$ word there qualifies. Its contribution including all earlier steps is therefore $3^j2^{-A_j}\rho_{r+d}(y')/v$. This allows direct computation without comparing individual incoming words. It gives the slightly smaller polynomial prefactor $(1+k)(1+r+d)$ in (1). The depth threshold in (2) is the same.

**Proof, sparse representatives.** For $X\ge2$, $\#(V\cap[1,X])\ll X^\alpha(1+\log X)$: its successors lie below $2X$ on one sparse orbit by 5.15, and each successor has at most $\log_2(3X+1)$ possible exponents. Put $P=3^k$. From $x_j+1\le (y+1)(3/2)^j$ we have $0<x_j<P$ uniformly for $k\ge K_y$. The representative $x_j$ itself is absent. Up to $H=P^{2/(1-\alpha)}$ every match is $x_j+lP$ with $l\ge1$, of total reciprocal weight at most $(1+\log H)/P$. Above $H$ a dyadic sum of the counting bound gives $O(H^{\alpha-1}(1+\log H))$. Thus the full reciprocal sum is $O((1+k)3^{-k})$. Small fixed $k$ also have finite sums by the unrestricted sparse count. Omitting the excluded representative would destroy this estimate.

**Proof, depth normalization.** Valbuena's elementary cylinder bound is $\sup\rho_t\le (2t+3)(3/2)^t$. For completeness, at total $S$ each admissible word ends backwards at a distinct odd integer in an interval of length at most $2^{S-t}$: the affine forward offset is at most $(3/2)^t-1$ by iterating the maximal update. Each word has probability $2^{-S}$. Summing $(2^{S-t-1}+1)2^{-S}$ over $t\le S<5t$ costs at most $(2t+2)2^{-t}$. The rest has probability at most $(2/3)^{5t}3^t\le2^{-t}$ by the geometric moment at $3/2$. Multiply by $3^t$; depth zero holds directly. Insert the two caps and the reciprocal sum into (3) and its free-depth bound to obtain (1). For (2), $A_j\le j\log_2 3+O_y(1)$ by §2 and $x_j\ge1$. Thus $d=O_y(1+k)$. At fixed $k$ there are $k+1$ splits and $O_y(1+k)$ free depths. Summing a polynomial times a decaying geometric series gives the claimed tail. With $d=0$ use $A_j\ge j$ directly. All exchanges are of nonnegative sums.

**Consequences and boundary.** Even after allowing arbitrary incoming valuations at a different anchor, copying a long outgoing prefix at a side entry has exponentially small aggregate mass when $d\log_2(3/2)\le A_j-\epsilon j$ ($r=0$). Copying $r$ more incoming steps raises the allowance by $r$ in (2). In the full-copy case every incoming depth is covered simultaneously. A central-bin lower bound for $y$ cannot turn these copies into a nonsummable supply of new mass. In contrast, the omitted representative $v=x_j$ can carry the full original layer, by §3. Earlier bypass and flux estimates bound residuals using basin densities. Equation (1) gives a depth rate and sums actual side entries without those inputs. The estimate says nothing small at the threshold in (2), for unrelated outgoing words, or for mass already on the spine. It is not a bound for all bypasses.

## 5. One completely free terminal exponent

**Terminal replacement theorem.** For $j\ge1$, define $M_*(j,r,d)$ by the same site, layer and weight conventions, allowing the last departure exponent to be *any* $f\ge1$. Thus only the preceding $j-1$ outgoing exponents and the adjacent $r$ incoming exponents must match. Uniformly for $k=j+r\ge K'_y$,
$$
 M_*(j,r,d)\ll (1+k)(1+r+d)\,2^{-A_{j-1}-r}(3/2)^d. \tag{4}
$$
In (2) replace $A_j$ by $A_{j-1}$; the same exponential tail follows, including the $d=0$ conclusion since $A_{j-1}\ge j-1$. The sum includes every possible value of the replacement, even one much larger than the depth. Its cost in (4) is the loss of one actual valuation in the exponent of two.

**Proof.** Write $P=3^k$ and $N=3x_{j-1}+1=2^{a_{j-1}}x_j$. If the last exponent is $f$, the immediately preceding state at $v$ must be $(2^fv-1)/3$. This is an integer admitting the required preceding words precisely when
$$ 2^fv\equiv N\pmod P. $$
Indeed, to admit the actual preceding length-$(k-1)$ words it must equal $x_{j-1}$ modulo $3^{k-1}$; use §1 or subtract the affine identities. For $k=1$ only integrality is needed. Once this condition holds, stripping the $j$ specified exponents gives a new beginning congruent to $y$ modulo $3^r$, exactly as in §4. Hence for fixed $f$ the contribution is bounded by
$$3^j 2^{-A_{j-1}-f}\sup_z\rho_{r+d}(z)
\sum_{v\in V:\ 2^fv\equiv N\ (P)}1/v.$$

For large $k$, $0<N<P$ uniformly because $N\le3(y+1)(3/2)^{j-1}$. Equality $2^fv=N$ would force $f=a_{j-1}$ and $v=x_j$ by oddness, and $x_j$ is outside $V$. Thus each match satisfies $2^f v=N+lP$ for some $l\ge1$. At most one $v<P$ is possible for fixed $f$; its reciprocal is at most $\min(1,2^f/P)$. All representatives $v\ge P$ in one class cost $O((1+k)/P)$ by the same progression and high-tail split as §4, uniformly in $f$. Consequently
$$\sum_{f\ge1}2^{-f}\sum_{v\in V:\ 2^fv\equiv N\ (P)}1/v
 \ll (1+k)/P.$$
For the exceptional small representative the first $\lfloor\log_2 P\rfloor$ terms cost at most $1/P$ each, and the remaining geometric tail is at most $2/P$. This is the step that permits an unbounded terminal change. Apply the elementary cylinder cap at $r+d$ to finish. Different $f$ at the same $v$ correspond to disjoint actual paths. Different depth or word-length choices can count the same source; (4) sums these nonnegative contributions with their multiplicities. At fixed $k$ the bound after summing (2) with the replacement is even $O_{y,\epsilon}((1+k)^4 2^{-\epsilon k})$.

## 6. Arbitrary delay before first entry

**First-entry theorem (strongest result).** Use the parameters $j,r,d,k=j+r$ of §4. End the copied segment at an odd positive integer $w$ *outside* the spine whose first visit to the spine occurs between 1 and $L$ steps later, $L\ge1$. Allow the entire intervening valuation word to vary, with no bound on its exponents. Sum the weights at actual first entry of all such paths, keeping source depth $d+k$ at $w$. Call this $M_{\le L}(j,r,d)$. First entry here includes a visit to $x_0$. Then, for $k\ge K_y$,
$$
 M_{\le L}(j,r,d)\ll (1+k+L)(1+r+d)\,2^{-A_j-r}(3/2)^d. \tag{5}
$$
In fact the upper bound also covers the larger weight evaluated at $w$ before attenuation along the final steps. The implied constant is absolute and the estimate is simultaneous in $L$. In particular, even allowing a delay as large as $\lfloor2^{\eta k}\rfloor$, $0\le\eta<\epsilon$, summing all the terms of (2) over $k\ge K$ costs $O_{y,\epsilon,\eta}((1+K)^5 2^{-(\epsilon-\eta)K})$. This range concerns the delay *after* the copied word, in addition to the unrestricted depth $d$ *before* it.

**Proof.** Let $V_L$ be the set of such $w$, $\tau(w)$ its first-entry time, and count $w$ only once. Although $V_L$ need not be sparse uniformly as $L\to\infty$, there are absolute $b<1,C_1,C_2>0$ with
$$\#(V_L\cap[1,X])\le C_1\exp(C_2 L) X^b\qquad(X\ge2).$$
Indeed the terminal spine state is at most $(3/2)^L(X+1)$, yielding $O((3/2)^{\alpha L}X^\alpha)$ choices. The forward trajectory of each $w$ joins a divergent orbit, hence itself has no repetitions; the uniform 5.15 correction bound gives $W_{\tau}(w)\ge p_*>0$ with an absolute constant. Its total exponent satisfies $2^S=3^\tau w/(W_\tau(w)U^\tau w)\le3^L X/p_*$. Put $B=\lfloor\log_2(3^L X/p_*)\rfloor$. The number of all positive-exponent words of length $t$ and total at most $B$ is $\binom Bt$ by choosing their cumulative sums. For $0<u<1$, their sum over $t\le L$ is bounded by $u^{-L}(1+u)^B$. Choose $u$ so $b=\alpha+\log_2(1+u)<1$. Each terminal state and word determines at most one start. Multiplying the two bounds proves the count. It applies also if a large fraction of the finite paths share terminal sites.

Write $P=3^k$. Once $x_j<P$, equality $w=x_j$ is forbidden at **every** delay. Below $H=(P^2\exp(C_2 L))^{1/(1-b)}$ the other representatives of this one class have reciprocal sum $O((1+\log H)/P)$. Above $H$, summing the counting bound on dyadic shells costs $O(\exp(C_2 L)H^{b-1})=O(P^{-2})$. Consequently the entire reciprocal sum at matched $w$ is $O((1+k+L)/P)$. Using the exact $\rho_{r+d}$ formula of §4 now proves (5). Extending each path through its unique first visit multiplies its weight by $W_{\tau(w)}(w)\le1$. For fixed $j,r,d$ any source uniquely determines $w$ and the extension. Across these parameters overlap is allowed; summing the displayed majorants as in §4 gives the stated tail. No sum over nested delay cutoffs was taken.

Section 5 gives an independent modular check in the one-replacement case. Equation (5) subsumes it in order of magnitude by retaining $j-1$ prescribed outgoing letters and taking $L=2$ (any source already on the spine at this earlier boundary cannot subsequently reach a side parent). The proof of (5) does not bound the number of sources from their total chance under geometric sampling. The key trade is that exponential growth in $L$ of the sparse counting constant costs only $O(L)$ in the reciprocal sum after the height split.

**Corollary at the original fixed anchor.** Fix $0<\eta<\epsilon<1$. Sum the *incoming layer masses at $y$*, over every depth and every occurrence of the outgoing prefix of length $j\ge J$ strictly before the first hit of $y$. Require that the occurrence begins after $d$ incoming steps with $d\log_2(3/2)\le A_j-\epsilon j$, and ends at most $2^{\eta j}$ steps before that hit. This sum is $O_{y,\epsilon,\eta}((1+J)^5 2^{-(\epsilon-\eta)J})$. In particular this counts repeated occurrences with multiplicity. Indeed an earlier hit of any $x_i$ would prevent a subsequent first hit of $y$ by nonrepetition. Thus the delay to $y$ is precisely first-entry delay. Apply (5) with $r=0$ and sum as above. If the copied word ends exactly at $y$, it would force $y\equiv x_j\pmod {3^j}$, impossible for large $j$ since the distinct positive representatives are both below $3^j$. No marginal floor is needed for the absolute statement. With a fixed-root positive layer liminf the exceptional mass also vanishes as a fraction at every sufficiently large depth. Unlike a linear-scale clock at one depth, this sums the errors over incoming depths that can be exponentially larger than the tested word.

## 7. Failure tests and quantifiers

* At $y=5$, $13,53$ both map to $5$, and $5$ maps to $1$. A side child with the right ternary residue admits the copied word even on such a convergent tree. Continuing on the cycle repeats sites and the infinite-spine packing proof does not apply. In particular the repeated child $1$ cannot be counted anew as a fresh side entry.
* A positive example with a long finite ascent is $2^{16}-1$, whose first 15 exponents are one and whose subsequent arrival at 1 is checked in the retained verifier. For arbitrarily long prescribed climbs choose $y=2^{L+1}t-1$ with $t$ odd chosen to make $y$ a unit. The identity $U^i(y)+1=(3/2)^i(y+1)$ through $i=L$ follows by exact division. CRT can additionally prescribe any one unit ternary cylinder. This family certifies finite growth only. The singleton word $1^\infty$ would require every $2^{L+1}$ to divide one positive $y+1$.
* Over $\mathbb Z_2$ that infinite word is realized by $-1$, a negative fixed point. Its corrections and positivity fail here. For a prescribed affine path on positive reals the same exponent-one updates from $5$ give unbounded real heights with summable corrections; already its first result is $8$, outside the odd state space. Neither example satisfies the actual two-sided integer hypotheses.
* A statistical control test can even keep the **actual** incoming layers at the fixed preperiodic unit $5$ at every depth, including all their correlations and whatever conditional floors hold there. Attach a formal suffix of ones, updating its real heights and weights by the formulas of §§2–3. Every incoming bin is transported indefinitely with positive limiting weight and a deterministic deficit increment $n$. This preserves the measure identities and incoming hypotheses used by a counting-only argument. The outgoing valuations at the join are false ($v_2(16)=4$); it is a countermodel only to deducing loss from those data. At varying positive integer anchors all the finite identities can hold genuinely; their mass constants or onsets need not be uniform.
* Formal rational excursions in [5.26](phase5.26-report.md) distinguish completed horizons from unfinished excursions. The growth constraints of [5.22](phase5.22-report.md)–[5.25](phase5.25-report.md) constrain one chronological path or its small representatives, and transfer identically to every source after hitting $y$. Applying them once per incoming word would multiply the same observation.

**Remaining problem.** A fixed positive anchor supporting the conditional incoming floors and an infinite deficit is still possible under these estimates. Theorem (5) allows arbitrary terminal changes after an exact matching segment with a quantified delay. It provides no lower bound for how much necessary fresh mass must contain such a matching segment. A next test is to retain only a partial match (for example one changed exponent inside a long word, with long specified segments on both sides) and bound the least positive representative of the resulting shifted ternary class. The free-delay estimate loses the matching information after that change. Neither persistent inherited mass nor unrelated words are excluded.

[Dependency audit](phase5.31-literature-audit.md) · [Deterministic verifier](../results/phase5.31/verify.py)

## Reproduction

Run `PYTHONPATH=src python results/phase5.31/verify.py` from the repository root. The verifier compares bounded forward enumeration with reverse-word counts, checks complete small layers via geometric periodicity, and verifies both smaller and larger terminal replacements and several distinct first-entry delays. It exercises finite positive orbits only. The asymptotic bounds use the proofs above. The existing CI phase loop includes this verifier.
