# Phase 5.16 — A fixed-pool upper budget for the parity-surplus potential

**B — PROVED STRUCTURAL PROGRESS.** A fixed pool has negligible effect at the capped logarithmic scale on waves of sublogarithmic incoming length. In fact their capped budget saturates, with a coefficient independent of the pool. This gives a necessary concentration of weight on longer waves for any proposed strict upper budget. A separate exact construction defeats all-pairs gcd charging on arbitrarily long finite blocks, even after the initial parity level is subtracted. The uncapped upper budget on one infinite orbit is open.

## 1. Problem and inherited estimates

The baseline is the merge of PR #19, `433b736d20ab9fc13040bee1ad43ef4a9eb0f764`. Use natural logs. Fix a positive integer $n$, put $x_0=n$, and iterate $x/2$ on even inputs and $(3x+1)/2$ on odd inputs. Nonrepetition is equivalent to escape to infinity for a positive orbit: any bounded set contains only finitely many distinct states, and a repetition forces periodicity. Set $q_t=\#\{u<t:x_u\text{ odd}\}$ and $L_t=\log n+q_t\log3-t\log2$. For a fixed finite prime pool $S$, write $s(x)=\sum_{p\in S}v_p(x)\log p$, $A_t=L_t-s(x_t)$, $b_S(x)=xe^{-s(x)}$.

Index every maximal odd run, starting at $t_0=v_2(n)$. Write $x=\rho_i=x_{t_i}=2^{k_i}w_i-1$ with $w_i$ odd, $g_i=v_2(3^{k_i}w_i-1)$ and $y=\rho_{i+1}=(3^{k_i}w_i-1)/2^{g_i}$. These follow by iterating the odd formula for $x+1$. Thus $t_{i+1}=t_i+k_i+g_i$ and for $j=k_{i+1}$ the chain equation is $2^{g_i+j}w_{i+1}=3^{k_i}w_i+2^{g_i}-1$. Equivalently
$$2^{k_i+g_i}y=3^{k_i}x+3^{k_i}-2^{k_i}.$$
For integer $N\ge2$ write $z=\log(3N)$, $I=\{i:t_i<N,\ k_i\ge2\}$, $M=\sum_I k_i$, $J_i=\min(A_{t_i},A_{t_{i+1}})$ and $P=\sum_I k_iJ_i$. The incoming length is full even at a cut through the run. The destination survives a cut in the even gap and may be a singleton or lie at or after $N$. The clock bound $H=4(N+\lceil\log_2(n+1)\rceil+1)$ covers the terminal destination and $M\le H$.

On every nonrepeating orbit, [Phase 5.15 §§3–4](phase5.15-report.md) gives
$$0\le \log x_t-L_t\le U,\qquad 0\le E-P\le UM,$$
where $E=\sum_I k_i\min(\log b_S(x),\log b_S(y))$ with the respective edge endpoints. With $a=3/5$, $H_2(a)=-a\log_2a-(1-a)\log_2(1-a)$ and $\alpha=\max(H_2(a),a\log_2 3,\log_2(3/2))<1$, take $U=2^\alpha/(1-2^{\alpha-1})$. In particular $J_i\ge-U$. We also use the counting estimate in that proof: on this one orbit the number of states $\le X$ is at most $3(2X)^\alpha$ for $X\ge1$ (round up to a power of two).

Fix **any** admissible $0<c'<c=2\log_3 2-1$. [Phase 5.4 §2](phase5.4-report.md) gives $M\ge c'N$ eventually on divergence, initially for clipped lengths. Fix the effective witness $D^*(S,n)\ge1$ of the [Phase 5.14 joint estimate](phase5.14-report.md): for distinct observed inputs, all $t\ge1$, the mass with minimum endpoint ratio at most $t$ is at most $D^*t^2N/z$, where the ratio is $\log b_S(x)/\sqrt{\log x}$ (zero at 1). Its square is at most $\log b_S(x)$. Taking $t^2=Mz/(2D^*N)$ once this is at least one gives $E\ge M^2z/(4D^*N)$. These constants imply
$$\liminf P/(Nz)\ge C(S,n,c')=(c')^2/(4D^*(S,n))$$
on divergence. The target asks whether every such $n$ admits one $S$ and one $c'$ with $\limsup P/(Nz)<C(S,n,c')$. Hence, given the inherited theorems, the universal target is logically equivalent to absence of divergent positive orbits (the converse is vacuous). It says nothing about a nontrivial cycle. We do not choose or enlarge a pool inside a horizon limit. Even comparing two fixed pools requires using the respective witnesses $D^*$ for their thresholds.

## 2. Weighted parity accounting on a block

For any positive orbit, finite consecutive run block $[a,b)$ and nonnegative weights $m_i$ on it, define $W=\sum m_i$, $W_{>i}=\sum_{i<h<b}m_h$, $d_i=k_i\log3-(k_i+g_i)\log2$, $s_i=s(\rho_i)$. Then
$$\sum_{i=a}^{b-1}m_i J_i
=W L_{t_a}+\sum_{i=a}^{b-1} W_{>i} d_i
-\sum_{i=a}^{b-1}m_i\max(s_i,s_{i+1}-d_i).$$
Indeed $L_{t_{i+1}}=L_{t_i}+d_i$ by the two clock increments. Substitute $J_i=L_{t_i}-\max(s_i,s_{i+1}-d_i)$, expand each $L_{t_i}$ from the first mark, and interchange the finite sums. The last drift has suffix weight zero but the last destination remains in the maximum. Empty blocks give zero. Setting $m_i=k_i\mathbf1_{k_i\ge2}$ gives the desired block including intervening singleton drifts. For the entire prefix include edges from the first odd start through the last start before $N$, with $L_{t_0}=\log n-t_0\log2$. If there are no starts use the empty sum. For $S=\varnothing$ the last sum is $\sum m_i(-d_i)_+$. The suffix drift can have either sign and can be quadratic even with constant positive wave weights (§4). No weighted difference was telescoped.

## 3. Fixed-pool capture at logarithmic resolution

**Finite return bound.** For any positive orbit, take the distinct *times* of endpoints of edges under consideration through clock $H$ (count a shared endpoint time once). For $s_0=|S\setminus\{2\}|$ and $u>0$, the number of these times with $s(x_t)>u$ is at most
$$B(u)=s_0+s_0^2H\log3/u.$$
It is zero if $s_0=0$. Otherwise some odd prime contributes more than $u/s_0$. For a given prime list all such hits in time order. At consecutive times $v,v+h$, iteration gives $2^h x_{v+h}=3^q x_v+R$. Starting with $R=0$, appending an even step preserves $R$ and an odd step sends it to $3R+2^j$ at offset $j$. Thus $R\le3^h-2^h$ by induction, and $R>0$ since the first endpoint is odd. The smaller of the two prime powers divides $R$, hence $h\log3>u/s_0$. Charge all gaps in that list to $H$ and allow its first hit for free. Summing over primes proves the bound, including 3 (in fact every destination is a 3-adic unit). This is the return argument of Phases 5.4 and 5.13 applied at an absolute depth threshold. Every hit touches at most two observed edges because these are edges of the chronological run list.

**Upper bound on what capture removes.** On a nonrepeating orbit take any real cap $h>0$ and length ceiling $K\ge2$. Set $I_K=\{i\in I:k_i\le K\}$, $M_K=\sum_{I_K}k_i$, and $P_{K,h}(S)=\sum_{I_K} k_i\min(h,J_i)$. For every $u>0$,
$$0\le P_{K,h}(\varnothing)-P_{K,h}(S)
\le u M_K+(h+U)\min(M_K,2K B(u)). \tag{1}$$
Off the deep hits both endpoint subtractions are at most $u$. The minimum with a common cap changes by at most $u$. On the remaining edges both capped levels lie in $[-U,h]$, and the incidence bound charges their incoming weight at most $2K$ per hit. This proves (1) without having to predict which endpoint realizes either minimum. If $h=\lambda z$ for fixed $\lambda>0$ and $2\le K=K_N=o(z)$, set $u=\sqrt{Kz}$. The first term divided by $Nz$ tends to zero since $M_K\le H=O_n(N)$, and $K B(u)/N\to0$. Thus the capped pool gain is $o_{n,S,\lambda}(Nz)$ along any such cutoff sequence. No assertion about unbounded levels follows by removing the cap.

**Saturation theorem.** On every fixed nonrepeating positive orbit, for each fixed finite $S$, each $0<\lambda<1/\alpha$, and every $2\le K_N=o(z)$,
$$\sum_{i\in I_K:J_i<\lambda z} k_i=o(N),\qquad
P_{K,\lambda z}(S)=\lambda z M_K+o(Nz). \tag{2}$$
In detail, choose $0<\epsilon<1/\alpha-\lambda$. If a mark has $A_t<\lambda z$, either $s(x_t)>\epsilon z$ or $x_t<\exp(U+(\lambda+\epsilon)z)$ by the uniform affine correction. Distinct states on one orbit and the counting bound in §1 give the following explicit upper bound on the exceptional incoming weight:
$$2K\left[B(\epsilon z)+3\,2^\alpha e^{\alpha U}(3N)^{\alpha(\lambda+\epsilon)}\right].$$
The first term is $o(N)$ by $K=o(z)$, the second by the strict exponent gap. The total deficit from saturation is at most $(\lambda z+U)$ times this weight. This gives both conclusions, also with empty sample or empty pool. Unlike the Phase 5.14 threshold estimate for *all* lengths, (2) fixes a pool-independent coefficient and has exceptional mass $o(N)$ in its specified length range.

**Necessary length concentration.** Unselected edges contribute at least $-UM$. From (2), dividing by $Nz$ and then taking $\lambda\uparrow1/\alpha$ gives
$$\limsup P/(Nz)\ \ge\ \alpha^{-1}\limsup M_K/N.$$
In particular any putative strict budget with its own fixed $S,n,c'$ would require $\limsup M_K/N<\alpha C(S,n,c')$ for **every** sublogarithmic length ceiling as above. Combined with $\liminf M/N\ge c$, it would require $\liminf(M-M_K)/N>c-\alpha C(S,n,c')$. This necessary condition uses the short-wave estimate independently of the already contradictory all-length lower bound. It explains where a proof based on valuation capture would have to find its weight. At $K$ of order $z$, even a list of $O(N/z)$ deep hits can touch linear incoming weight. Without the cap, a few high marks can affect a moment even if their weight is $o(N)$. Neither loss is remedied by the bound on the count of hits alone.

## 4. All-pairs gcd stress test and centered drift

For every finite $S$ and integer $m\ge1$ there are arbitrarily large positive sources with $m$ consecutive edges $(k,g)=(2,1)$ for which **every pair** of the $m+1$ boundary values has gcd exactly 5 and has the same $S$-part $d$ ($d=5$ if $5\in S$, otherwise 1). The minimum of the two coprime residuals after removing the common outside gcd grows without bound on every pair as the source varies.

To prove this choose $H_0$ any positive multiple of
$$2\cdot25\prod_{p\in S}p\prod_{j=1}^{m}(9^j-8^j).$$
Set $x_i'=9^i8^{m-i}H_0-5$, $0\le i\le m$, and $n=x_0'$. All are positive odd. For $i<m$, $x_i'\equiv3\pmod8$, so $k=2$. With $w=(x_i'+1)/4$, the unshifted junction gives $9w-1=2x_{i+1}'$, hence $g=1$ since $x_{i+1}'$ is odd. This realizes the precise word $(110)^m$ with an odd destination after its final zero. The binary class $8^m\mid n+5$ and the odd divisibilities on $H_0$ are compatible (equivalently one may impose them by CRT). Each mark is $-5$ modulo each pool prime and modulo 25. For $j>i$, a common prime divides $8^{j-i}x_j'-9^{j-i}x_i'=5(9^{j-i}-8^{j-i})$. Every prime of this expression divides $H_0$, so a common prime must divide 5, and its common depth is one. Thus $x_i'/5$ are pairwise coprime and increase without bound together under positive multiples of $H_0$. Removing $S$ and then the common outside factor gives exactly these residuals, regardless of membership of 5 in $S$. This extends the repeated-word realization of [Phase 5.13 §4](phase5.13-report.md) with control of all pairwise gcds. Phase 5.15 gave local gcd obstructions and finite lifts preserving pool depths.

At $N=3m$ all $m$ incoming weights are two and every $d_i=\log(9/8)>0$ in §2. Exact substitution gives
$$P-2m\log n=m(m-1)\log(9/8)-2m\log d.$$
Even subtracting the entire entry-level contribution leaves a quadratic centered sum across this family. The pairwise common outside factors cost at most $\log5$ each, and supply no control of the sizes of the coprime residuals even with the whole shape fixed. Counting all pairs as if they occupied disjoint time would be invalid. A pool consisting of the prime factors of the initial state also has no first-visit guarantee at later times: in this construction every later mark shares only 5 with the initial state, and has depth one there. This observation concerns that finite block; such an initial-state selection has no established asymptotic consequence.

For fixed $m$, lifting $H_0$ changes the source and preserves the exact pool depths. Taking $m\to\infty$ gives arbitrarily long finite segments with changing sources. One positive $n$ realizing this word for unbounded $m$ would have $8^m\mid n+5$ for unbounded $m$, which is impossible. Neither construction refutes a one-source eventual estimate, including one with a source-dependent additive constant. In contrast, (1)–(2) are simultaneous fixed-source statements as the horizon varies.

## 5. Verification, obstruction and next phase

The standalone [integer verifier](../results/phase5.16/verify.py) reconstructs runs by shortcut iteration and compares the block formula in multiplicative rational form, also on interior blocks with nonzero entry time. It checks prime-power return spacing, incoming-weight incidences, and exact depths and all pairwise gcds on 36 constructed chains. The prefixes cover the empty pool, the 1-cycle, initial even preambles, cuts inside waves and gaps, and singleton destinations. The block identity and spacing apply even to repeated states. The saturation proof uses nonrepetition and cannot be tested by simulating a divergent source.

| Command from the repository root | Result |
|---|---|
| `PYTHONPATH=src python results/phase5.16/verify.py` | All block, gap, incidence and lifted-chain checks passed |
| `PYTHONPATH=src python results/phase5.15/verify.py` | 6,144 source/horizon/pool checks and exact lift families passed |
| `PYTHONPATH=src python -m unittest discover -s tests -v` | 109 tests passed |

The missing estimate is an upper bound on the **uncapped** level, including the edges that a sparse set of deep visits can carry. The deterministic block identity exposes the positive entry and suffix contributions but supplies no sufficient negative charge. Return spacing controls the availability of deep marks from above. It cannot force enough depth at either end of a high-weight edge. The finite family shows why gcd compatibility at all distances, even supplemented by the drift of the block, does not bound the residuals uniformly in the source.

**Phase 5.17 recommendation.** Study the concentration of incoming weight at deep endpoint visits using the fixed positive source congruences of Phase 5.12. For a fixed candidate pool and $u=\epsilon\log(3N)$, order the marked times with $s(x_t)>u$, and at each record the lengths of its entering and leaving waves (zero for a missing or singleton edge). Compare their total, with duplicate edges counted only once, to the actual parity level left after capture. A first concrete milestone is an estimate on the mass with $k\ge\delta\log(3N)$, a deep endpoint, and $J_i\le\lambda\log(3N)$, uniform in the horizon for fixed $n,S,\delta,\epsilon,\lambda>0$. To obtain an upper budget, one must force sufficiently many such low-level edges **and** bound the complementary uncapped moment with the strict $C(S,n,c')$ margin. A count of marked times or a new finite lift would settle neither requirement. Divergence and nontrivial cycles remain open.
