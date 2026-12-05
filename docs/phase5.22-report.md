# Phase 5.22 — Growing binary residue-class visits on a fixed orbit

**Outcome B — STRUCTURAL PROGRESS.** A height-restricted visit bound gains the factor corresponding to the prescribed binary digits in the sparse-state estimate of Phase 5.15. On the concentration branch, at least $(c/16-o(1))N$ distinct marked inputs in the long waves have adjusted level above $d_N\log2+\alpha^{-1}\log N-2\log\log(3N)-U$. The upper density of visits at unrestricted heights remains open.

## 1. Baseline and clocks

| Phase | PR | Verified merge into main |
|---|---:|---|
| 5.18 | 22 | `4108d58467de92c34e1e812c9af5b46dec8be039` |
| 5.19 | 23 | `8595bd9810be9eba463cd44e67134e1009e08a38` |
| 5.20 | 24 | `115d09ce75f2891ea458f837f11e670a6fd51fe2` |
| 5.21 | 25 | `baf529f216007993222873d87d661ab314a0f795` |

Fix $n\ge1$, a finite prime pool $S$ (possibly empty), and an integer $r\ge2$ before varying integer $N\ge2$. Use the shortcut trajectory $x_0=n$, $T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd inputs. Let $q_t$ count odd inputs strictly before $t$. Write $L_t=\log n+q_t\log3-t\log2$, $s_t=\sum_{p\in S}v_p(x_t)\log p$, $A_t=L_t-s_t$. All unbased logs are natural. Index every maximal odd run from $t_0=v_2(n)$, with full odd length $k_i=v_2(x_{t_i}+1)$, ensuing even length $g_i$ and $t_{i+1}=t_i+k_i+g_i$. A wave has $k_i\ge2$. Use the next actual odd start in $J_i=\min(A_{t_i},A_{t_{i+1}})$ even beyond the horizon and even if it starts a singleton.

Put $z=\log(3N)$, $c=2\log_3 2-1$, $m=|S\setminus\{2\}|$, $p=3/5$, $a=H_2(p)=-p\log_2 p-(1-p)\log_2(1-p)$, $\beta=p\log_2 3$, $\rho=\log_2(3/2)$ and $\alpha=\max(a,\beta,\rho)=a$. Indeed $2^{5a}=3125/108>27=2^{5\beta}>(3/2)^5$. The inherited constants are
$$
u_0=(1/\alpha-1)/4,\quad \delta=cu_0/[64(1+m^2)\log3],\quad
\epsilon=\min(u_0,\delta\log2/2),\quad b=4m^2\log3+2\log2,
$$
$$
\eta=\min(\epsilon/(4\log2),c\epsilon/(32b)),\quad
h=h_N=\lfloor\eta z\rfloor,\quad K=K_N=\lfloor c(h+1)/(8r^2)\rfloor,\quad d=d_N=\lfloor(K+1)/2\rfloor .
$$
A good origin is an integer $0\le t<N-h$ in a wave $i$ with $J_i>(1+\epsilon)z$ and $A_v>(1+\epsilon/2)z$ at every integer $t\le v\le t+h$. Their set is $G_N$. Count later **wave** starts in $(t,t+h]$ by $B(t)$. Let $Q=\#\{t\in G_N:B(t)\ge r\}$ and $W=\#\{t\in G_N:B(t)<r,\ k_{i(t)}>K\}$. Both are counts of physical inputs. The earlier excess uses full lengths $\sum_{t_i<N,k_i\ge2} k_i(J_i-z)_+$.

On a hypothetical divergent positive orbit the states are distinct (a repeat gives a periodic tail). [5.18](phase5.18-report.md) bounds low-$J$ full weight, and the clipped count and forward-loss estimate of [5.19 §3](phase5.19-report.md) give $\liminf |G_N|/N\ge5c/8$, hence eventually $|G_N|\ge cN/2$. [5.20 (3)](phase5.20-report.md) bounds the remaining short low-crossing mass by $r^2KN/(h+1)\le cN/8$. Thus eventually $Q\ge cN/4$ or $W\ge cN/8$, inclusively. Its finite counting lemma uses $0\le h<N$, $K\ge1$. Here $K\ge1$ exactly when $c(h+1)\ge8r^2$; initially $h$ may be zero and $d=0$ gives the trivial class of all integers. Use the growing class only once $0\le h<N$ and $K\ge1$, both eventual since $\eta>0$. The exponent agrees with [5.21 §5](phase5.21-report.md) and satisfies $d=c\eta z/(16r^2)+O(1)$ by the three floors, for fixed $S,r$.

## 2. Finite visit and return identities

For every positive orbit and integer $d\ge1$, a marked input has $2^d\mid x_t+1$. Its next $d$ input parities, including its own, are odd. In fact write $x_{t_i}+1=2^kw$ with $w$ positive odd. At each odd step $T(x)+1=3(x+1)/2$. Induction therefore gives
$$x_{t_i+j}+1=2^{k-j}3^jw\quad(0\le j\le k).$$
For $j<k$ the valuation is exactly $k-j$, validating the induction and the full length. At $j=k$ the state is even. This proves the parity characterization in both directions, also from an arbitrary odd input with $k$ replaced by its remaining length. Modulo $2^d$ the next state is determined only modulo $2^{d-1}$ in general: the two lifts differing by $2^d$ change the output by $2^{d-1}$ times an odd factor.

For a run starting before $N$, observe $l=\min(k,N-t_i)$ inputs. Exactly $\min(l,(k-d+1)_+)$ are marked, in offsets starting at zero. This includes offset $l-1$ precisely when $l\le k-d+1$. An empty prefix contributes zero. If $k>K$ for the above cutoff then $2d\le K+1\le k$, and the full marked count $k-d+1\ge k/2$. Taking the first $l$ preserves at least $l/2$, whether the cut comes inside the wave, at its end, or in its gap. The initial even preamble and all even gaps have no marks. The first run obeys the same identity; singleton marks at $d=1$ only enlarge the total. Summing over the disjoint waves supplying $W$ proves $W\le2H_d(N)$, where $H_d(N)$ counts all marked times $0\le t<N$. The selected good inputs themselves need not be marked.

If a mark has $e=v_2(x_t+1)$, the consecutive marks from it end at $t+e-d$. The first subsequent mark in another run cannot precede $t+e+g$, with $g=v_2(3^e((x_t+1)/2^e)-1)\ge1$; it occurs there exactly when the next run has length at least $d$ (otherwise continue searching). Thus adjacent clusters have at least $d$ unmarked inputs between them. The elapsed time to leave a cluster depends on actual height through $e\le\log_2(x_t+1)$. For two distinct marked times at lag $s$ on a nonrepeating orbit, also
$$2^d\le |x_{t+s}-x_t|\le ((3/2)^s-1)(x_t+1).$$
The lower bound uses distinct integers in one class. For an increase iterate $T(x)+1\le(3/2)(x+1)$; for a decrease use $T(x)\ge x/2$ and $1-2^{-s}\le(3/2)^s-1$ (equivalently $3^s+1\ge2^{s+1}$, by convexity). These bounds allow consecutive visits at arbitrarily large heights. A clipped last cluster has no charge for a gap beyond the observation interval.

**Separated returns with the same odd cofactor and gap.** Fix an odd $w\ge1$, gap $g\ge1$ and visit depth $d\ge1$ with $g+d\ge3$. At run starts $x=2^kw-1$ whose immediate next odd start is marked and lies before $N$, the lengths $k$ belong to at most one class modulo $M=2^{g+d-2}$ when the intervening gap is $g$. Their count $b_*$ on one nonrepeating orbit satisfies
$$ b_*+M b_*(b_*-1)/2\le N. $$
Indeed $2^g x_{\rm next}=3^k w-1$, so $3^kw\equiv1-2^g\pmod{2^{g+d}}$. Conversely this congruence ensures precisely the gap $g$ and a marked next start, since $(3^kw-1)/2^g\equiv-1\pmod{2^d}$. Two such lengths differ by a multiple of the order of 3 modulo $2^{g+d}$. For any positive odd exponent $b$, $3^b-1$ has binary depth one. For even $b=2^s u$ with $u$ odd the depth is $s+2$: $3^2-1=8$, each further squaring multiplies the difference by a number congruent to 2 modulo 8, and raising to odd $u$ preserves the depth. Thus the order is exactly $M$. On a nonrepeating orbit these lengths are distinct for fixed $w$, as equal lengths give the same start. Sort them and sum the lower bounds $1,1+M,\ldots$; all these completed odd portions lie disjointly before $N$. For $g+d=2$ the same count is valid with the actual order $M=2$. This length restriction applies at arbitrary heights. Summing it over an unrestricted set of cofactors or multiplying it by an uncontrolled successor length gives no useful upper bound for $H_d$.

## 3. Sparse marked states below a moving height

**Theorem.** On any one nonrepeating positive shortcut orbit let $V_d(N,X)$ count the marks before $N$ with $x_t\le X$, for any real $X\ge1$, integer $d\ge1$, $N\ge1$. Set $Y=\lfloor(X+1)/2^d\rfloor$. If $Y=0$ the count vanishes. Otherwise put $j=\lceil\log_2 Y\rceil$. Uniformly in all these parameters,
$$
V_d(N,X)\le 2^{ja}+3^d 2^{j\beta}+2^{j\rho}
\le 2(2Y)^a+3^d(2Y)^\beta. \tag{1}
$$
In particular for the specified moving exponent, $X_N=2^{d_N}N^{1/a}/z-1$ gives $V_{d_N}(N,X_N)=o(N)$. This strengthens the separate low-height filters $O(X^a)$ and $\lfloor(X+1)/2^d\rfloor$ at this scale. The statement concerns the same orbit at every horizon.

**Proof.** Write $x_t=2^d v-1$, $1\le v\le Y$. After the forced segment the state is $u=3^d v-1$. Partition the selected times by the next $j$ parity bits starting at $u$, even if these lie beyond $N$. A prescribed word with $q$ odd inputs has image $(3^qu+R)/2^j$. The numerator remainder starts at zero; appending an even step preserves it, appending an odd one replaces it by $3R+2^i$ at length $i$. Induction gives $0\le R\le3^j-2^j$. Hence the word determines $u$ modulo $2^j$ by integrality, and determines $v$ modulo $2^j$ since $3^d$ is odd. As $Y\le2^j$ and states are distinct, it accounts for at most one time. Words with $q>pj$ number at most $2^{ja}$: their weights $p^q(1-p)^{j-q}$ are at least $p^{pj}(1-p)^{(1-p)j}$ and all word weights sum to one by the binomial theorem.

For $q\le pj$, the final positive integer is at most $3^{pj}3^dY/2^j+(3/2)^j\le3^d2^{j\beta}+2^{j\rho}$. All these images are distinct: they are on the same nonrepeating trajectory at times $t+d+j$ with one common shift. Counting integers up to this height proves (1), including $j=0$. No distribution of the selected words was assumed.

At $X_N$, $Y\le N^{1/a}/z$. In (1) the first term of the second bound is at most $2^{1+a}N/z^a$. For the other, $3^d=O_{S,r}(N^{\gamma})$, $\gamma=c\eta\log3/(16r^2)$. We check the exponent margin explicitly. We have $0<c<1$, $a>1/2$, $\epsilon<1$, $b\ge2\log2>1$, so $\eta<1/32$ and $\gamma<\log3/2048$. But $a-\beta=\log(3125/2916)/(5\log2)>1/80$, by $\log x\ge1-1/x$ at that ratio. Since $a<1$, $1-\beta/a>1/80>\gamma$. The second term is $O_{S,r}(N^{\gamma+\beta/a}/z^\beta)=o(N)$. All estimates used the actual $d_N$ at the same $N$. ∎

**Adjusted height and payoff.** Set $U=2^a/(1-2^{a-1})$. On this orbit [5.15 (3) and its proof](phase5.15-report.md) give $\log x_t\le L_t+U$. Among odd times $t<N$, at most $m+m^2N\log3/v$ have $s_t>v>0$. Indeed assign each to an odd prime contributing $>v/m$ (none if $m=0$). Between successive assigned times of one color at distance $b'$ the word starts odd and its positive remainder is at most $3^{b'}-2^{b'}$. The smaller endpoint prime power divides that remainder, so $b'\log3>v/m$. Sum the disjoint separations for each color. Take $v=\log z$ eventually; the exceptional count is $o(N)$ for fixed $S$. To avoid even a rounding loss use (1) also at $X=2^{d_N}N^{1/a}/z$; increasing the preceding $X_N$ by one adds at most one distinct state. Outside these two exceptional sets every mark satisfies
$$ A_t>d_N\log2+a^{-1}\log N-2\log z-U. \tag{2}$$
In particular at least $W/2-o(N)$ marked times **in the waves supplying $W$** satisfy (2). The error is uniform over this choice of waves. Thus concentration forces the claimed positive high-level population on every horizon where it occurs. There is no upper count here on the population satisfying (2); arbitrarily large states are allowed. The chronological ceiling of 5.21 contains earlier good mass and can be linear in $N$. Its error alone exceeds the logarithmic scale of (2).

There is also a fixed-margin version of (2). For $0<\lambda\le1$ and $v>0$ fixed, the upper limiting fraction of marks with
$$ A_t\le d_N\log2+a^{-1}\log N+\log\lambda-v-U $$
is at most $2^{1+a}\lambda^a+m^2\log3/v$. In fact, for $s_t\le v$ such a mark has $x_t\le \lambda 2^{d_N}N^{1/a}$, so (1) with $Y\le\lambda N^{1/a}+1$ gives the first term after division by $N$; the $3^d$ term vanishes by the same strict exponent margin. The odd-time count gives the second term. For example take $\lambda=(c/(128\cdot2^{1+a}))^{1/a}$ and $v=1+128m^2\log3/c$. On every sufficiently large concentration horizon, at least $cN/32$ marks in the waves supplying $W$ exceed $d_N\log2+a^{-1}\log N-C_S$, with $C_S=U+v-\log\lambda$. Indeed their lower limiting fraction along such horizons is at least $c/16-c/64>c/32$.

If $\limsup H_{d_N}(N)/N<c/16$, eventually $W<cN/8$ and $Q\ge cN/4$. For $h\ge1$ the first $r-1$ later waves in each such window have their immediate run successor in the window, so at least $(r-1)Q/h$ distinct later wave edges have $J_i>(1+\epsilon/2)z$ (each start is seen from at most $h$ origins). The last later edge need not be certified. More quantitatively, 5.20 (3) gives $Q\ge |G_N|-cN/8-2H_{d_N}(N)$, hence $\liminf Q/N\ge c/2-2\limsup H_{d_N}(N)/N$. A strict deficit on a subsequence excludes concentration on that subsequence. Neither (1) nor (2) proves the strict deficit, and repeated crossings alone would leave the upper-excess obstruction open.

## 4. Fixed-source compatibility and falsification

At a specified time $t$ with preceding parity word of odd count $q$ and remainder $R$, a visit requires $3^q n+R+2^t\equiv0\pmod {2^{t+d}}$, by the same affine identity. Conversely on that prefix this suffices. Equivalently append $d$ ones. Each finite parity word is one binary class: it determines a class by the affine argument, and induction gives existence since adding $2^t$ keeps the first $t$ bits and toggles bit $t$ by changing its state by $3^q$. Multiple such tests along one word are nested congruences; they cannot be multiplied as independent constraints. To represent an infinite compatible family by a positive integer the least positive representatives modulo the growing powers must eventually stabilize: necessity holds once the modulus exceeds the integer, and sufficiency follows by nesting.

* For any admissible $N,d$, $n=2^{N+d}-1$ gives $H_d(N)=N$ by the identity. All-ones prefixes are nested, but their least positive representatives $2^j-1$ grow without bound. The limiting binary integer is $-1$.
* For a schedule obeying the numerical energy and good-window constraints, take the dispersed schedule of [5.21 §4](phase5.21-report.md), $k_i=i+2$ with gaps one or two chosen by the stated diagonal rule. To recall the rule, at stage $i$ choose the second bit after the odd run (after the first even input) to disagree with source $i+1$ if that source still matches. Every finite word lifts and every positive source eventually disagrees. Through $N$ there are $O(\sqrt N)$ runs by summing their lengths. At most $d-1$ odd inputs of each run fail the $d$-future-ones test, also after clipping, and at most two gap inputs per run are lost. Thus the formal marked fraction tends to one at $d=d_N=O(\log N)$. With empty pool, raw level is $t\log(3/2)-O(\sqrt{t+1})+O(1)$ and is above the good thresholds beyond a sufficiently large multiple of $z$. A run starting before that multiple ends within $O(z)$; terminal window loss is at most $h$. At most $O(h\sqrt N)$ origins see a later start and lengths $\le K$ occupy $O((K+1)^2)$ sites. Consequently $W/N\to1$ and the largest wave has $O(\sqrt N)$ inputs, consistent with the earlier share bounds. These are formal parities and levels; the proof of (1) uses actual integer images.
* Odd-prime depth tests can be retained in finite realizations. Given a positive representative of a word of length $j$, add a multiple of $2^j\prod_{p'\in S}(p')^{1+\max_{t\le j}v_{p'}(x_t)}$. The change at time $t\le j$ is $3^{q_t}$ times the source change divided by $2^t$, so every tested depth stays exact. Complete a terminal run and its destination before prescribing levels if needed. This changes the source and establishes no all-horizon counterexample.

The missing estimate can now be restricted to the marks satisfying (2): deleting the complementary $o(N)$ changes neither upper density nor the strict $c/16$ test. A fixed-$d$ time-density estimate with arbitrary finite-time errors is not used. If separately proved upper *asymptotic* densities for fixed classes tended to zero, nesting would in fact suffice: for each fixed $D$, eventually $H_{d_N}(N)\le H_D(N)$; take limsup first and then an infimum over $D$. No such decay on the fixed positive orbit is established here.

## 5. Verification

The [exact verifier](../results/phase5.22/verify.py) uses direct shortcut traces, integer powers, and rational comparisons. It checks full runs, every clipped prefix in its run samples, both floors of the cutoff after fixing the integer window width, the return bounds, the affine source congruence, and both counting cases in (1). The asymptotic conclusion uses the proofs above.

From the repository root with `PYTHONPATH=src` and assertions enabled, the following commands were executed successfully.

| Command | Observed result |
|---|---|
| `python results/phase5.22/verify.py` | 192 full runs with every clip, 12,003 window/crossing pairs, 148 return traces, 126 successor classes and 8,140 sparse-count cases passed. |
| `python results/phase5.21/verify.py` | 408 trace cases and 1,024 ordered mass vectors passed. |
| `python results/phase5.20/verify.py` | 296 cases including eight lifted words, plus 12 endpoint CRT cases passed. |
| `python results/phase5.19/verify.py` | 1,656 cases, a long successor and 24 loss depths passed. |
| `python results/phase5.18/verify.py` | 1,920 prefixes and eight lifted families passed. |
| `python results/phase5.12/verify.py` through `python results/phase5.17/verify.py` | All six predecessor scripts passed. |
| `python -m unittest discover -s tests` | 109 tests passed. |
