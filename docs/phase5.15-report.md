# Phase 5.15 — The junction cocycle and a cumulative outside-cofactor budget

**B — PROVED STRUCTURAL PROGRESS.** On any one nonrepeating positive orbit, the full incoming-weight energy equals an explicit expression in prefix parity counts and endpoint valuations at the fixed pool, up to a nonnegative error of at most a constant times the wave mass. The constant has an absolute effective bound. Thus the accumulated affine corrections can be removed at the scale of the proposed contradiction. The remaining expression has no proved subcritical upper estimate. A second decomposition identifies exactly the part of the energy missed by prime-power return charges.

Baseline: PR [#18](https://github.com/Polik9000/Collatz-conjecture/pull/18) merged its audited head `98588f19e7e11acdc2dab76f7c994092e7e30c31` into main at `97180a9e00e6d3e40824de1dcbb4a5aeaa31e144`. Logs are natural unless a base is displayed.

## 1. All odd runs and the two clocks

Fix a positive integer $n$ and a finite prime pool $S$ before varying the horizon. Set $x_0=n$, with $T(x)=x/2$ for even inputs and $(3x+1)/2$ for odd ones. Index **all** maximal runs of odd inputs from zero. The initial even preamble has $t_0=v_2(n)$ inputs and $\rho_0=n/2^{t_0}$. Put $\rho_i=x_{t_i}$, $k=\ell_i=v_2(\rho_i+1)$, $w_i=(\rho_i+1)/2^k$. For $0\le j\le k$ one has $x_{t_i+j}+1=3^j2^{k-j}w_i$ by induction. The inputs for $j<k$ are odd and the output at $k$ is the positive even integer $3^kw_i-1$. Hence $g=g_i=v_2(3^kw_i-1)\ge1$, $t_{i+1}=t_i+k+g$ and $y=\rho_{i+1}=(3^kw_i-1)/2^g$. A singleton has $k=1$ and a wave has $k\ge2$. At 1 the edge is $(k,g,w,y)=(1,1,1,1)$. These finite rules always produce a next edge.

A length-$N$ prefix observes inputs at $0,\ldots,N-1$. If $N\le t_0$ it sees no starts. Write $I_N=\{i:t_i<N,\ \ell_i\ge2\}$, $M_N=\sum_{I_N}\ell_i$. Cutting inside a wave retains the whole length, cutting in its gap retains the same destination, and cutting exactly at the destination excludes that destination as a new start. Singleton destinations still enter the preceding summand. In a block of consecutive completed edges $[a,b)$ in **run indices**, write $K=\sum\ell_i$, $G=\sum g_i$, $m=b-a$. Then $K+G=t_b-t_a$. For all edges starting before $N$, including singletons, the same disjoint-interval sum is at most
$$H=4(N+\lceil\log_2(n+1)\rceil+1).$$
Indeed $x_t\le2^tn$, $k\le\log_2(x_{t_i}+1)$, $g\le\log_2 x_{t_i+k}\le t_i+k+\log_2 n$. Only the last edge can cross $N$. This bound pays the whole last interval once. It also gives $M_N\le H$ without a distinctness assumption.

## 2. Exact cocycles

Write $x=\rho_i$, $j=\ell_{i+1}$. Substituting $y=2^jw_{i+1}-1$ into $2^gy+1=3^kw_i$ gives the classical chain equation
$$2^{g+j}w_{i+1}=3^kw_i+2^g-1.\tag{A}$$
For $h_i=\log(x+1)$ set $d_i=k\log(3/2)-g\log2$ and
$$\epsilon_i=\log\left(1+\frac{2^g-1}{3^kw_i}\right)
=\log\left(1+\frac{2^g-1}{2^gy+1}\right).$$
Division in (A) gives $\Delta h_i=d_i+\epsilon_i$ where $\Delta F_i=F_{i+1}-F_i$. Precisely,
$$0<\epsilon_i<\log(1+1/y)\le\log2.$$
Both universal endpoints are sharp and unattained. Fixed $k,g=1$ with $w_i\to\infty$ approaches zero. For $y=1$, take $k=1$, odd $g\to\infty$, $w_i=(2^g+1)/3$ odd. This realizes the supremum. The exact values are discrete parameters as given in the displayed formula.

Summing gives $h_b-h_a=K\log(3/2)-G\log2+\sum_{a\le i<b}\epsilon_i$. The last sum lies between zero and $m\log2$ for a nonempty block. In particular the positive and negative variations of $h$ are separately at most $K\log(3/2)+m\log2$ and $G\log2$. These bounds follow from the one-step signs. The signed telescope alone would give neither. They control changes of height, while (B) charges its outside **level** once for every incoming odd input.

For the unshifted height the second exact form is
$$2^{k+g}y=3^kx+D_k,\qquad D_k=3^k-2^k>0,\qquad
\Delta\log x=d_i+\eta_i,\quad \eta_i=\log(1+(1-(2/3)^k)/x).\tag{1}$$
Thus $0<\eta_i<1/x$. Equivalently $\epsilon_i-\eta_i=\Delta\log(1+1/x)$. Passing from a shifted height to the cofactor of an unshifted integer also requires tracking its actual prime valuations.

## 3. Lower bound on the same incoming weights

Put $s(z)=\log[z]_S=\sum_{p\in S}v_p(z)\log p$, $B_i=\log\rho_i-s(\rho_i)$, and
$$E_N(S)=\sum_{i\in I_N}\ell_i\min(B_i,B_{i+1}).\tag{B}$$
At odd endpoints 2 contributes zero, including for $S=\{2\}$. Put $r_S(z)=\log b_S(z)/\sqrt{\log z}$ for $z>1$ and take $r_S(1)=0$ at the destination. [Phase 5.14, joint distribution theorem](phase5.14-report.md) gives an effective $D^*(S,n)\ge1$ simultaneously for **every** $N\ge2$ with distinct observed inputs and every real $t\ge1$. The sum of full incoming lengths on edges with minimum endpoint ratio at most $t$ is at most $D^*t^2N/\log(3N)$. This also bounds the selected weight in any subfamily. For a subfamily of mass $M$ with $M\log(3N)/N\ge2D^*$, at least $M/2$ has both ratios strictly greater than $t=\sqrt{M\log(3N)/(2D^*N)}$. No distinctness beyond the prefix is required for this theorem.

Since $0\le\log b_S(z)\le\log z$, $r_S(z)^2\le\log b_S(z)$, also at 1 with the convention above. Taking all waves gives $E_N(S)\ge M_N^2\log(3N)/(4D^*N)$ whenever that threshold applies. On divergence all prefixes are distinct. For each fixed $0<c'<2\log_3 2-1$, [Phase 5.4, §2](phase5.4-report.md) gives clipped wave weight at least $c'N$ eventually, hence the same lower bound for $M_N$. The threshold eventually exceeds one. Consequently at every sufficiently large integer $N$,
$$E_N(S)\ge C N\log(3N),\qquad C=\frac{(c')^2}{4D^*(S,n)}>0.\tag{2}$$
This specifies the coefficient in terms of the effective constant of the cited theorem. The divergent-orbit eventuality is not a numerical detection algorithm for divergence.

## 4. Removing the accumulated affine error on a fixed orbit

Let $q_t$ count odd inputs at times strictly less than $t$, and put
$$L_t=\log n+q_t\log3-t\log2,\qquad
A_t=L_t-s(x_t).$$
The following estimates use only the deterministic map. For **any nonrepeating positive orbit**, for every fixed $S$ and every $N$, put
$$P_N(S)=\sum_{i\in I_N}\ell_i\min(A_{t_i},A_{t_{i+1}}).$$
Then, with an absolute effective $U$ given below,
$$P_N(S)\le E_N(S)\le P_N(S)+U M_N.\tag{3}$$
The surrogate can be negative. It requires the prefix parity counts and the actual depths at the fixed primes at both ends, including the final look-ahead. There is no outside factorization in its definition. This is an upper comparison for the entire energy with a linear additive error.

**Proof of the uniform summability used in (3).** Let $F(X)$ count the distinct orbit values at most $X$. Set $a=3/5$, $H_2(a)=-a\log_2a-(1-a)\log_2(1-a)$ and $\alpha=\max(H_2(a),a\log_2 3,\log_2(3/2))<1$. For $X=2^m$ we have $F(X)\le3X^\alpha$. Indeed the first $m$ parity bits distinguish the $2^m$ integers in $[1,X]$. Two with the same word have final difference $3^q(x-x')/2^m$, so agree modulo $2^m$ initially. The number of words with $q>am$ is at most $2^{mH_2(a)}$: in the binomial expansion of $(a+1-a)^m$ each such word has weight at least $a^{am}(1-a)^{(1-a)m}$. For the others,
$$T^m(x)=(3^qx+R)/2^m\le 3^{am}+(3/2)^m.$$
Here $0\le R\le3^m-2^m$ by induction (append an even input or replace $R$ by $3R+2^m$ at the next odd input). On one nonrepeating orbit the map from its states to their $m$-step images is injective, so the number of these low-count starts is at most the displayed height bound. This proves the claim, also trivially at $m=0$. No assertion about a typical parity word on the selected orbit is involved.

Per original input,
$$\log x_t=L_t+c_t,\qquad c_t=\sum_{u<t,\ x_u\ {\rm odd}}\log(1+1/(3x_u)).$$
Group positive states into $[2^j,2^{j+1})$. Each occurs at most once and the group contains at most $3\cdot2^{(j+1)\alpha}$ states. Therefore
$$0\le c_t\uparrow c_\infty(n)\le\tfrac13\sum_u x_u^{-1}
\le U:=\frac{2^\alpha}{1-2^{\alpha-1}}.$$
Each endpoint log cofactor is exactly $A_t+c_t$. The minimum is increasing and changes by at most the maximum coordinate error, proving (3). In fact
$$E_N(S)=P_N(S)+c_\infty(n)M_N+o_n(N).\tag{4}$$
For any $\delta>0$ the two endpoint corrections are within $\delta$ of the limit after a fixed time. Earlier starts have fixed finite total weight. The error in (4) is at most this early weight times $U$ plus $\delta H$. Divide by $N$ and then let $\delta$ tend to zero. This argument supplies an effective bound in (3), without an effective time for convergence to the orbit-specific limit in (4).

The same dyadic proof gives $\sum_i\epsilon_i\le3U$ on a nonrepeating orbit, since the destinations are distinct, and $\sum_i\ell_i\eta_i<\infty$ since $\ell_i\le\log_2(x+1)$. Explicitly the latter sum is bounded by $3\cdot2^\alpha\sum_{j\ge0}(j+2)2^{-(1-\alpha)j}$. These are positive-error budgets. The weighted shifted error has the different denominator $y$. For example, on nonrepetition, (3) of Phase 5.14 with the empty pool gives $k\le C_n(1+\log y)\log(3N)$ on every observed wave. The same dyadic sum at destinations gives $\sum_{I_N}k\epsilon_i=O_n(\log(3N))$ effectively. None of these estimates bounds the time integral of the level $A_t$.

Equations (2) and (3) imply that $P_N/(N\log(3N))$ and $E_N/(N\log(3N))$ differ by $o(1)$ on divergence. A sufficient extra hypothesis, now entirely in prefix parity surplus and fixed-pool depths, is $P_N=o(N\log N)$ for all sufficiently large horizons in the asymptotic sense. The cocycle imposes no sign making this follow. The elementary unconditional numerical upper bound for the energy itself is
$$0\le E_N\le M_N\max_{I_N}\log\rho_i\le M_N(\log n+N\log2)\le H(\log n+N\log2),\tag{5}$$
with zero energy for an empty sample. Estimate (3) is sharper when the parity and depth data make its right side small. A nonnegative upper envelope for $P_N$ is $\sum_{I_N}k\min(L_{t_i},L_{t_{i+1}})_+$, by dropping $s\ge0$. Bounding it at the required scale would itself need proof.

## 5. One-step tests of the candidate potentials

In the table $s_i=s(\rho_i)$, $u_i=s(w_i)$, $z_i=B_{i+1}-B_i=d_i+\eta_i-\Delta s_i$ and $z^- =\max(0,-z)$. The last potential is an edge level $J_i=\min(B_i,B_{i+1})=B_i-z_i^-$. Each formula applies to every run, regardless of its incoming or outgoing length.

| Potential | Exact forward increment | Signs and size |
|---|---|---|
| $h_i$ | $d_i+\epsilon_i$ | Growth from odd inputs, loss from the even gap, positive correction less than $\log2$ |
| $\log w_i$ | $k\log3-(g+j)\log2+\epsilon_i$ | Follows from (A). The next length $j$ can be large. |
| $\log b_S(w_i)$ | $k\log3-(g+j)\log2+\epsilon_i-\Delta u_i$ | Gains from valuations lost, losses from valuations gained. There is no absolute per-edge bound on the depth transfer for general fixed pools. |
| $B_i$ | $d_i+\eta_i-\Delta s_i$ | Positive affine correction less than $1/x$. The signed pool transfer can have either sign and unbounded size. |
| $J_i$ | $z_i+z_i^- -z_{i+1}^-$ | Equivalently $\max(z_i,0)-z_{i+1}^-$. At least three consecutive starts enter. Neither positive rises nor negative falls are uniformly bounded. |

For a consecutive block the second row sums to $h_b-h_a-(\ell_b-\ell_a)\log2$. The third subtracts $u_b-u_a$ from this, the fourth sums to $K\log(3/2)-G\log2+\sum\eta_i-(s_b-s_a)$, and the fifth to $B_b-B_a+z_a^--z_b^-$. All are signed endpoint differences. For example $w_i$ and $x$ are coprime since $x=2^kw_i-1$; removing $S$ from one cannot determine what was removed from the other. Already $x=31$, $w_i=1$ allows outside parts 31 and 1 for the empty pool.

To see unbounded depth changes even with the two lengths $k=2,g=1$ fixed, set $x=11+16j$, $y=13+18j$, $w=3+4j$. One can impose $5^m\mid x$ or $5^m\mid y$ by CRT. For $m>1$ the other endpoint then has depth exactly one by (1), since $D_2=5$. For the shifted quotients impose $5^m\mid w$ or $5^m\mid9w+1$ and fix $w\equiv3\pmod {16}$, which fixes $g$ and $\ell_{i+1}$; (A) makes the other quotient a 5-adic unit. By taking $S=\{5\}$ these give both signs. With the empty pool or $\{2\}$ all these depth increments vanish; large levels persist. For $J_i$, even with empty pool, the fixed finite shape $31,121,91,103$ alone permits large levels under lifts, though its ratios of neighboring heights stay bounded. Unbounded jumps in $J$ itself are also possible: choose an odd positive $w$ with $3^kw\equiv3\pmod 4$, then fix enough further binary digits so the **next** edge has $g'=1$, $\ell_{i+1}\ge2$ (equivalently prescribe the finite parity word $1^k0\,1101$). The latter word has positive realizers by the parity bijection in §4. For fixed $k$ lift the source arbitrarily high. The ratio $y/x$ approaches $(3/2)^k/2$ and the next ratio approaches $9/8$. Thus $J_{i+1}-J_i$ can be arbitrarily positive as $k$ varies. For negative jumps prescribe $110\,11\,0^g1$; the first ratio approaches $9/8$, the second $(3/2)^2/2^g$. These tests vary sources, and assume no monotonicity on one infinite orbit.

Even for a consecutive block, weighting an increment by $k_i=\ell_i$ gives
$$\sum_{a\le i<b}k_i\Delta F_i=k_{b-1}F_b-k_aF_a+
\sum_{a<i<b}(k_{i-1}-k_i)F_i.$$
For a wave-only sum set the singleton weights to zero in this identity. The interior level terms have unrestricted signs. Even a bound on total positive variation would still require an argument converting levels to increments. A lifted fixed word can have uniformly bounded unshifted height changes and arbitrarily high levels at *every* mark.

There is also a bounded-error *local* upper comparison retaining the exact starting level. Define
$$F_N=\sum_{I_N}k\big(B_i-(-d_i+\Delta s_i)_+\big),\qquad
U_1=3\cdot2^\alpha\sum_{j\ge0}(j+2)2^{-(1-\alpha)j}.$$
On every nonrepeating orbit, at every horizon,
$$F_N\le E_N\le F_N+U_1.$$
Indeed $J_i=B_i+\min(0,d_i-\Delta s_i+\eta_i)$, and adding $\eta_i$ inside this minimum increases it by between zero and $\eta_i$. Sum with full weights and use the explicit source-side bound in §4. This error is bounded even over the whole infinite orbit. Unlike (3), $F_N$ still retains $B_i$ itself. Neither comparison bounds the size of its principal term.

## 6. Return costs and exactly what the gcd misses

For $p\ge5$ both coefficients of the states in (1) are units. Write $e=v_p(x), f=v_p(y), d=v_p(D_k)$. The full congruence modulo any $p^h$ is $2^{k+g}y\equiv3^kx+D_k\pmod{p^h}$. In particular $f\ge h$ iff $x\equiv-3^{-k}D_k\pmod{p^h}$, and exact depth excludes the same class at depth $h+1$. If $e<d$ then $f=e$, if $e>d$ then $f=d$, and if $e=d$ then $f\ge d$ with the excess determined by the unit sum in (1). The inverse implications follow by solving for $x$. Unequal positive depths have smaller depth exactly $d$. A prime only on the first or only on the second endpoint has $d=0$ and earns no common cost. A shared prime with extra valuation at one end earns only the smaller depth. At 3 every destination is a unit; only the initial odd start could be divisible by 3. At 2 all endpoints are units.

In particular for prescribed lower depths $e_0,f_0>0$, $m=\min(e_0,f_0)$ gives $(3/2)^k\equiv1\pmod{p^m}$, hence $\operatorname{ord}_{p^m}(3/2)\mid k$. With $h=\operatorname{ord}_p(3/2)$ and $h\mid k$ one even has $d=v_p(3^h-2^h)+v_p(k/h)$. This follows by factoring a unit power minus one: raising a unit congruent to 1 modulo odd $p$ to a prime-to-$p$ power preserves its depth, and raising to $p$ adds exactly one by the binomial expansion. Orders for several prime powers constrain $k$ by their **lcm**, not their sum. Conversely a modulus dividing $D_k$ forces exactly the same divisibility at both ends up to that modulus, but divisibility of $D_k$ alone does not force either endpoint into the zero class.

For $b=b_S(x),c=b_S(y)$ set $d_i^*=\gcd(b,c)$, $u=b/d_i^*$, $v=c/d_i^*$. Equation (1) gives
$$\gcd(x,y)=\gcd(x,D_k)=\gcd(y,D_k),\qquad
J_i=\log d_i^*+\log\min(u,v),\quad\gcd(u,v)=1.\tag{6}$$
The gcd identities use oddness and $3\nmid D_k$. In particular $d_i^*\mid D_k$. The common support costs $\log d_i^*<k\log3$, even when the primes change on every edge. Across a block its unweighted log sum is bounded by $K\log3$. With the actual incoming weights the corresponding bound is $(\log3)\sum_{I_N}k^2$, not $(\log3)H$. On $k\le L$ the common contribution is at most $L M_N\log3$. In particular for $L=o(\log N)$ it is negligible at the target scale. If common support dominates on longer waves one needs the observed length distribution or a sharper charge. The order and log-size costs both count the same odd inputs. Neither is an additional disjoint gap payment.

More precisely, define $V_N=\sum_{I_N}k\log\min(u,v)$. Equations (5)–(6) give the complementary upper estimate $E_N\le V_N+(\log3)\sum_{I_N}k^2$. If both terms on the right are $o(N\log N)$ on one source and pool, (2) excludes its divergence. Neither hypothesis has been derived. Disjoint supports at the two ends carry no local order cost, even though each may have arbitrarily large prime-to-$S$ mass. This is the missing second branch of a return-cost proof.

## 7. Exact stress tests and their scope

* **One edge.** For any $k\ge2$ take odd $w_0>0$ with $3^kw_0\equiv3\pmod4$. Set $w=w_0+4j\prod_{p\in S,p>2}p^{E_p}$, where $E_p$ exceeds both initial endpoint depths. The endpoints $2^kw-1,(3^kw-1)/2$ have fixed exact depths and $g=1$ for every $j\ge0$. Both cofactors tend to infinity. More generally, an already realized fixed $g$ is preserved by adding multiples of $2^{g+1}\prod p^{E_p}$ to $w$. Thus a gap chosen long in advance does not cap either level.
* **Entire multi-edge segment.** From 31 the starts are $31,121,91,103$ at times $0,6,8,11$, shapes $(5,1),(1,1),(2,1)$. Fix $h=12$ and any finite pool. Lift $31$ by $j2^h\prod_{p\in S,p>2}p^{1+\max v_p(\rho)}$ over the four marks. The first $h$ bits agree because the difference at time $a<h$ is $3^{q_a}$ times the source difference divided by $2^a$, an even integer. All exact depths persist at every mark, so all four outside cofactors grow. This is the [Phase 5.13 finite-word lift](phase5.13-report.md), applicable to any fixed word extended through the marks. A singleton at time 6 is the destination of weight five even at $N=1$ or $N=5$. At $N=6$ its incoming weight still counts. Within each finite experiment the source is common to all marks; increasing the lift changes it.
* **Coprime and asymmetric endpoints.** The $k=2,g=1$ family $11+16j,13+18j$ has gcd exactly 1 for $5\mid j$. Choosing $j$ also divisible by sufficiently high initial pool powers keeps any fixed pool depths unchanged. Both residuals in (6) grow with exactly zero common charge. Conversely fix the *same* pool $S=\{3\}$ for two families. For $x=3^m$, $m\equiv3\pmod4$, one has $x\equiv11\pmod{16}$ and hence $k=2,g=1$: $b_S(x)=1$ while $b_S(y)=y\to\infty$. For $g\equiv9\pmod{18}$ positive put $x=(2^{g+2}-5)/9$. Then $k=2$, $w=(2^g+1)/9$ is odd, $y=1$ and $x\equiv2\pmod3$ by reducing the numerator modulo 27. Thus $b_S(x)=x\to\infty$ while $b_S(y)=1$.
* **Long even gaps and changes of quotient.** The edge $151\to1$ has $(k,g)=(3,9)$ and $w:19\to1$. From $2^{32}-1$ the edge has $(32,7)$ and $w:1\to7238360112703$. Even the empty pool sees both directions. The first edge out of 27 sends $w:7\to1$ and $27\to31$. The next sends $w:1\to61$ and $31\to121$. For $S=\{31\}$ the middle endpoint has outside part one. Runs with $w=1$, long gaps and singleton destinations all occur in actual positive arithmetic.
* **Near and exact repetitions.** The small edge $11\to13$ has coprime endpoints. Relative proximity can be arbitrarily strong even at large heights: by irrationality of $\log_2(3/2)$ choose $k\ge2$ with $k\log_2(3/2)$ arbitrarily close to a positive integer $g$. Force $3^kw\equiv1+2^g\pmod{2^{g+1}}$, then lift odd $w$ in that class. By (1), $y/x$ approaches $(3/2)^k/2^g$, while the gcd divides the fixed $D_k$. These varying-source approximations assert no recurrence. For $n=1$, $T(1)=2,T(2)=1$ and all $E_N=0$; for any eventually periodic orbit the finitely many endpoint levels are bounded and $E_N=O_n(N)$. The distinct-prefix conclusion (2) does not apply at arbitrarily large horizons there. The correction sum in §4 would grow on a repeated cycle, which explains the nonrepetition hypothesis.
* **Direct finite checks.** Run `PYTHONPATH=src python results/phase5.15/verify.py` from the repository root. The verifier reads maximal runs by direct shortcut iteration, tests 6,144 combinations of source, horizon and pool (including even preambles, cuts, repetitions and the empty pool), checks the multiplicative forms of the cumulative identities, enumerates binary words through length ten, and exercises the exact lifts with arbitrary-size integers. These checks do not certify an asymptotic estimate. Run the existing suite with `PYTHONPATH=src python -m unittest discover -s tests -v`.

## 8. Prior work and dependencies

Simons and de Weger's §2.1 gives exactly (A) with $a_i,k_i,l_i$ and imposes closure to study cycles. The local computation applies to an open segment. Hercher's Theorem 16 bounds the global odd/even step ratio using reciprocal odd heights on a nontrivial cycle. These logarithmic corrections motivate checking summability with the proper boundary conditions. [Simons–de Weger (2005)](https://doi.org/10.4064/aa117-1-3) · [Hercher (2023)](https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.pdf)

Tao's almost-bounded-minimum theorem quantifies over starting integers in logarithmic density for each function tending to infinity. Its Syracuse transport and drift estimates do not give a Lyapunov decrease on each positive trajectory. The rStation manuscript on prime-power returns charges common affine numerators in (10)–(11) and states visit and cofactor estimates for distinct odd-state segments (Theorems 1 and 7). The related interval-compression manuscript treats sparsity of individual orbits in §8.1. Our elementary, weaker dyadic exponent suffices and was proved in §4 to keep the cumulative comparison independent of those manuscripts. The contribution here is its use to remove the affine correction from the full incoming-weight minimum on the same trajectory. [Tao (2022)](https://doi.org/10.1017/fmp.2022.8) · [Prime-power returns, v1](https://rstation.ai/problems/collatz/papers/138) · [Interval compression, v3](https://rstation.ai/problems/collatz/papers/28/v3)

Verger-Gaugry's Theorem 1.2 studies a set of primes generated by waves under divergence, including infinitude under bounded wave heights. Evertse–Schlickewei–Schmidt bound the number of nondegenerate solutions of a linear equation in a multiplicative group of **fixed finite rank** over characteristic zero. In (A), dividing by a term to normalize the equation does not place the varying quotients in such a group. Nor does a count of solutions in a fixed group charge the incoming weights of edges outside it. None of these applications supplies an upper bound for $V_N$. This is a limited comparison with primary sources, without a global priority claim. [Verger-Gaugry (2026)](https://doi.org/10.66833/UDT-2026-0001) · [Evertse–Schlickewei–Schmidt (2002)](https://annals.math.princeton.edu/2002/155-3/p04)

| Statement | Status and dependency | Scope |
|---|---|---|
| All-run identities and (1) | Exact, shortcut iteration; (A) has a classical precedent | Every positive orbit, including cycles |
| (2), coefficient $(c')^2/(4D^*)$ | Proved implication of merged Phases 5.4 and 5.14 | Conditional on divergence, every sufficiently large horizon |
| (3) and (4) | Proved in §4 by parity-word counting, injectivity on one orbit and summability | Every nonrepeating positive orbit, fixed $S$, full incoming weights |
| Gcd and residual split (6), truncated common budget | Exact, from (1) | All actual edges, irrespective of shared support at other times |
| Local and multi-junction counterfamilies | Proved algebraically, with finite integer checks | Disprove source-uniform local bounds; no infinite-source counterexample |
| Enumerated prefixes and words | Finite computation | Regression checks only |
| $P_N=o(N\log N)$ or an equivalent upper budget | Open | Must hold on one source and one fixed pool as $N\to\infty$ |

**Phase 5.16.** Test whether the time integral of the prefix parity surplus $L_t$ on the two ends of heavy incoming waves is paid for by $s(x_t)$ at at least one end, for one pool fixed before the limit. A concrete success criterion is a proof, independent of (2), of $\limsup P_N/(N\log(3N))< (c')^2/(4D^*)$ on a putative divergent source for some admissible $c'$. By (3) this would contradict (2). The absolute affine-error estimate removes any need to revisit local rounding or increase the number of finite realizers. The unresolved quantity is the persistent surplus after the actual fixed-prime depths are subtracted. Neither divergence nor nontrivial cycles have been excluded.
