# Phase 5.24 — Fixed-source arithmetic and height at deep binary visits

**Outcome B — structural progress.** On each nonrepeating positive orbit, at the exact Phase 5.22 depth, only $O_{S,r}(N^{999/1000})$ marks have $x_t+1\le 2^{d_N}N^{25/24}$. This replaces the earlier cofactor cutoff $N^{1/\alpha}/\log(3N)$ by a strictly larger power. At finite normalized heights the joint empirical measures also satisfy an exact local parity balance. Neither result controls unrestricted heights. A finite construction shows why waiting for binary stabilization alone cannot supply a uniform bound.

## 1. Baseline and clocks

Fetched main at `0e6dfb67b6ee8d42afe15dc431daf8be6f35f5f2`, the merge of PR #27. First-parent history contains PRs #19–#27 in phase order. Fix $n\ge1$, a finite prime pool $S$ (possibly empty), and an integer $r\ge2$ independently of $N$. Put $x_t=T^t(n)$ for the shortcut map, $s_t=\sum_{j<t}\varepsilon_j$, $\varepsilon_t=x_t\bmod2$. Here $A_t$ denotes the **integer affine numerator**, whereas [5.22 §1](phase5.22-report.md) uses that letter for an adjusted log level.

With natural logarithms except where indicated, put $z=\log(3N)$, $c=2\log_3 2-1$, $m=|S\setminus\{2\}|$, $\alpha=H_2(3/5)$ (binary entropy), $\rho=\log_2(3/2)$ and
$$u_0=(1/\alpha-1)/4,\quad \delta=cu_0/[64(1+m^2)\log3],\quad
\epsilon=\min(u_0,\delta\log2/2),\quad b=4m^2\log3+2\log2,$$
$$\eta=\min(\epsilon/(4\log2),c\epsilon/(32b)),\quad
h=\lfloor\eta z\rfloor,\quad K=\lfloor c(h+1)/(8r^2)\rfloor,\quad D=d_N=\lfloor(K+1)/2\rfloor.$$
Write $H_D(N)=\#\{0\le t<N:2^D\mid x_t+1\}$. Depth zero marks everything and is only transient. Nonrepetition means all states on the infinite orbit are distinct, equivalent here to divergence to infinity. Periodic tails have bounded odd lengths and eventually no marks at this depth.

Phases 5.15–5.17 provide sparse orbit counting, summable log correction and depth estimates at run endpoints. Phases 5.18–5.20 turn residual excess into persistence and a crossing alternative. In the notation of 5.22, a good origin $t<N-h$ lies in a wave with both endpoint adjusted levels above $(1+\epsilon)z$ and all levels through $t+h$ above $(1+\epsilon/2)z$. The adjusted level is $\log n+s_t\log3-t\log2-\sum_{p\in S}v_p(x_t)\log p$. The endpoints are consecutive odd-run starts, including singleton destinations. $Q$ counts good origins with at least $r$ later wave starts in $(t,t+h]$; $W$ counts those with fewer and current full length $>K$. Phases 5.20–5.22 give eventually $Q\ge cN/4$ or $W\ge cN/8$, and $W\le2H_D(N)$. The requested strict upper density $<c/16$ would force the crossing conclusion. [5.23](phase5.23-report.md) gave a stronger sufficient fixed-depth atomic criterion and formal countermodels.

## 2. A power saving for marked inputs at increased height

**Theorem 1.** On one nonrepeating positive orbit, let $V$ count marks before $N$ with $x_t+1\le2^D Y$, for integer $D\ge1$ and real $Y\ge1$. Put $j=\lceil\log_2 Y\rceil$. For every $1/2<p<1$,
$$V\le 2^{jH_2(p)}+3\big[2(3^D3^{pj}+(3/2)^j)\big]^\alpha. \tag{1}$$
In particular, at $D=d_N$, $Y=N^{25/24}$ this is $O_{S,r}(N^{999/1000})$. The constant is effective and independent of $n$. On a concentration horizon at least $W/2-O_{S,r}(N^{999/1000})$ marks **in the waves supplying $W$** exceed this height.

**Proof.** Write $x_t=2^Dv-1$, $1\le v\le Y$. After $D$ odd steps the actual state is $3^Dv-1$. Its next $j$ parities determine $v$ modulo $2^j$ by Terras and invertibility of $3^D$. The range and distinctness give at most one time per word. Words with more than $pj$ odd inputs number at most $2^{jH_2(p)}$ by weighting them with Bernoulli parameter $p$ (a binomial identity, with no orbit probability assumption). For every remaining word the common-time image $x_{t+D+j}$ is at most $B=3^D3^{pj}+(3/2)^j$, by the affine remainder bound $0\le A_j\le3^j-2^j$ and $Y\le2^j$. The images are distinct even across different words. Phase 5.22 counted integers in this last interval. Its occupants here all belong to **the original orbit**. By [5.15 §4](phase5.15-report.md), dyadic rounding gives $F(B)\le3(2B)^\alpha$ for the number of its states there. This second application of sparsity proves (1), including $j=0$. Look-ahead beyond $N$ is legitimate precisely because nonrepetition concerns the whole orbit.

Take $p=31/50$. Then $H_2(p)<959/1000$, $24/25<\alpha<243/250$ and $\log_2 3<127/80$ (integer-power certificates in the verifier). The floors give $3^D=O_{S,r}(N^\gamma)$ with $\gamma=c\eta\log3/(16r^2)<1/1024$ by $\eta<1/32$, $c<1$, $r\ge2$, $\log3<2$. The exponents in (1) are bounded above by
$$\tfrac{25}{24}\tfrac{959}{1000},\qquad
\tfrac1{1024}+\tfrac{243}{250}\tfrac{25}{24}\tfrac{31}{50}\tfrac{127}{80},\qquad
\tfrac{243}{250}\tfrac{25}{24}\tfrac{47}{80},$$
each below $999/1000$. The first is strictly below by $1/24000$. Rounding $j$ costs only constants. Since $25/24>1/\alpha$, the cutoff improves by a power even before the former log divisor. The clipped wave count follows from the per-wave half-mark argument of 5.22, including its final crossing. No upper bound on the complementary population follows. ∎

## 3. Lift arithmetic and a finite obstruction after stabilization

Start with $r_0=1$, and use representatives in $[1,2^t]$. Write $y=T^t(r_t)$. The standard transport formula gives $T^t(r_t+2^tB)=y+3^{s_t}B$ for nonnegative integer $B$. Therefore $b_t=(\varepsilon_t-y)\bmod2$. For a prescribed extension word $w$ of length $k$, let $r(w)$ be its representative. Then
$$r_{t+k}=r_t+2^t B,\quad B=[3^{-s_t}(r(w)-y)]_{2^k},$$
where brackets take residues from zero. This also handles the zero residue, $k=0$, repeated returns and intervening gaps by concatenation. An all-odd extension uses $r(w)\equiv-1$; it requires no new bits exactly when $2^k\mid y+1$. The lift bits encode $n-1$ in this representative convention. A mismatch between the actual continuing word of the current representative and the prescribed word forces a lift; infinitely many disjoint mismatching blocks force infinitely many lifts. Run lengths alone give no such mismatch criterion.

In particular an all-odd extension gives $B\ge(2^k-1-y)/3^{s_t}$ by positivity. Also $r_{t+k}+1\ge2^k(2/3)^t$ by applying $T(x)+1\le(3/2)(x+1)$ to its orbit up to the block. Thus $k-\rho t$ unbounded above along odd blocks forces unbounded representatives and infinitely many nonzero lifts, even after deleting any fixed prefix (the time index changes by a constant). In the dispersed 5.23 schedule $k=O(\sqrt{t+1})$ and the test supplies no contradiction.

**Theorem 2 (finite realization after stabilization).** For any length-$L$ word and any integer reserve $a\ge0$, there exist $n\ge1$ and an anchor $t$ with $n\le2^{t-a}$ such that the word starts at $t$. One can take $t\le4\lceil\log_3(2^{L+1+a})\rceil$. In particular the representative is already permanently constant at least $a$ steps before that anchor.

**Proof.** Choose the least positive representative of the word or that representative plus $2^L$ so the chosen $y\le2^{L+1}$ is prime to 3. From any positive 3-unit $y$ choose $1\le e\le4$ with $2^ey\equiv4$ or $7\pmod9$. Indeed the first exponent giving $1\bmod3$ is 1 or 2, and adding two multiplies its residue by 4, so the two residues cannot both be 1 modulo 9. Then $u=(2^e y-1)/3$ is a positive odd 3-unit, and $T^e(u)=y$ (one odd input then $e-1$ even inputs). Iterate backwards $q=\lceil\log_3(2^{L+1+a})\rceil$ times. For total length $t=\sum e\le4q$, the resulting source satisfies $n<2^t y/3^q\le2^{t-a}$. The representative of an integer $n\le2^j$ equals $n$ at every depth from $j$ on. ∎

**Uniform density consequence.** For odd $k\to\infty$, take $y=2^k-1$ (a 3-unit), $a=\lfloor\sqrt k\rfloor$, $q=\lceil(k+a)\log_3 2\rceil$. The same construction gives $N=t+k\le4q+k$. From the anchor there are exactly $k$ odd inputs followed by an even input. For any fixed $S,r$, $d_N=O(\log N)$, and at least $k-d_N+1$ post-stabilization marks occur before $N$ for large $k$. Their fraction has liminf at least $1/(1+4\log_3 2)>c/16$. The sources actually escape: each backward step has $u+1\ge(2/3)(y+1)$, hence $n+1\ge(2/3)^q2^k\to\infty$. This defeats a source-uniform estimate even after arbitrarily many consecutive zero lift bits, with the original preamble charged in the denominator. It does not give a single source violating the asymptotic target. For arbitrary dispersed finite schedules Theorem 2 embeds the whole word; append enough look-ahead bits when testing marks at its right edge. For example take a length-$L$ prefix of the 5.23 dispersed schedule and reserve $\lfloor\sqrt L\rfloor$. Up to $O(\sqrt L)$ runs meet it, so even discarding the last $d_N$ positions and at most $d_N+2$ positions per run loses only $O(\sqrt L\log L)$ of its marks at $N=t+L$. The same lower limiting fraction follows with an increasing number of separated runs. Removing any fixed number $l$ of initial steps also preserves this construction's conclusion: $T^l(n)+1\le(3/2)^l(n+1)$ and the reserve tends to infinity, so the shifted source is stabilized by its shifted anchor; the same block is still observed at logarithmic depth. For a general fixed orbit shifting $l$ changes the count at a **common depth** by at most $l$; the moving-depth upper density is likewise unchanged. Indeed $H_D-H_{D+1}$ counts exactly one possible position per run of full length at least $D$, hence at most $N/D+1$ including the clipped run. At horizons differing by fixed $l$ the depths differ by $O_{S,r,l}(1)$ by the floor formula and both tend to infinity. Summing this bound across those depths costs $o(N)$.

## 4. What eliminating the source retains

Induction gives $2^tx_t=3^{s_t}n+A_t$, $A_0=0$, $A_{t+1}=3^{\varepsilon_t}A_t+\varepsilon_t2^t$ and
$$A_t=\sum_{j<t}\varepsilon_j2^j3^{s_t-s_{j+1}}.$$
A depth-$D$ mark satisfies $3^{s_t}n+A_t+2^t=2^{t+D}u_t$, with a positive integer $u_t$. For two such marks at lag $l$, let $q,R$ be the odd count and affine numerator of their intervening word. Substitution gives
$$2^D(2^l u_{t+l}-3^q u_t)=R+2^l-3^q.$$
Thus divisibility of the right-hand side is necessary. After division, reduction modulo $3^q$ determines the later cofactor class (and reduction modulo $2^l$ the earlier one). The identity at a third mark is obtained by composition, using $R_{vw}=3^{q_w}R_v+2^{|v|}R_w$. In an uninterrupted odd block the right side is zero. Mixed blocks need not give zero. Positivity supplies $u_t\ge1$, and actual endpoint size supplies $u_t\le Y$ in (1). Eliminating $n$ alone supplies neither an upper height nor fresh independent trials.

The normalized sum $A_t/3^{s_t}$ tends to $-n$ in $\mathbb Z_2$, since $2^t x_t/3^{s_t}$ tends to zero there. In the reals $n+A_t/3^{s_t}=n\exp(c_t)$ with $c_t=\sum_{j<t,\,\varepsilon_j=1}\log(1+1/(3x_j))$. On a nonrepeating orbit 5.15 gives $0\le c_t\uparrow c_\infty\le U=2^\alpha/(1-2^{\alpha-1})$. These limits in distinct completions need not agree. The finite identities hold formally for every 2-adic realization; the size and summability arguments use positive distinct integer states.

## 5. Joint real and 2-adic occupation

**Theorem 3 (height-resolved drift).** Fix a nonrepeating positive orbit. For $b_N=\log(3N)$ let $\nu$ be any subsequential joint empirical limit of $(x_t, h_t)$ for $t<N$, with $h_t=\log x_t/b_N$, in $\mathbb Z_2\times[0,\infty]$. It is invariant under $(T,\mathrm{id})$. For every Borel set $E\subset[0,\infty)$,
$$\nu((1+2\mathbb Z_2)\times E)=(\log_3 2)\nu(\mathbb Z_2\times E). \tag{2}$$
In particular above $-1$ the mass at these heights is at most this fraction of the height marginal. If the binary marginal is $\delta_{-1}$, the joint limit must be $\delta_{(-1,\infty)}$.

For $b_N=N$, along a joint limit extract also $\log x_N/N\to L$; then the signed height measure obtained by weighting $\nu$ by $\varphi(x)=\varepsilon(x)\log3-\log2$ and projecting to height is **Lebesgue measure restricted to $[0,L]$**. Here $0\le L\le\log(3/2)$ and the limit gives no mass to infinity. In particular with binary marginal $\delta_{-1}$ the height marginal is uniform on $[0,\log(3/2)]$.

**Proof.** Compactness gives limit points. Write $y_t=\log x_t$ and $\Delta_t=y_{t+1}-y_t=\varphi(x_t)+c_{t+1}-c_t$. Each $|\Delta_t|\le\log2$. Under the bounded metric induced by $h\mapsto h/(1+h)$ the single-step discrepancy in height is at most $\log2/b_N$. Uniform continuity of each test function, continuity of $T$, and the two boundary observations with total error at most $2\|f\|_\infty/N$ prove invariance for either normalization. The denominator stays fixed throughout each row of the triangular array.

For Lipschitz $g$ of compact support on $[0,\infty)$ put $G(h)=\int_0^h g(v)\,dv$. Taylor's inequality and 5.15 give the effective budget
$$\left|\frac1N\sum_{t<N}g(h_t)\varphi(x_t)-\frac{b_N}{N}\{G(h_N)-G(h_0)\}\right|
\le \frac{\mathrm{Lip}(g)(\log2)^2}{2b_N}+\frac{\|g\|_\infty U}{N}.$$
When $b_N=\log(3N)$ the boundary term tends to zero since $G$ is bounded even when $h_N$ escapes. Such $g$ determine finite signed measures on the half-line, including at zero. This proves (2); it gives no identity on the singleton at infinity. For $b_N=N$, $x_t+1\le(3/2)^t(n+1)$ gives a common compact height range. Now $h_0\to0$ and the boundary term tends to $\int_0^L g$. If the binary marginal is $\delta_{-1}$ the weight is the constant $\log(3/2)$, so taking total masses gives $L=\log(3/2)$. ∎

At growing depth the marked subprobabilities $N^{-1}\sum_{t<N,\,2^{d_N}\mid x_t+1}\delta_{(x_t,h_t)}$ have subsequential limits dominated by the corresponding joint limit. They are supported over $-1$ by eventual inclusion in every fixed clopen cylinder. For logarithmic scaling Theorem 1 places their height support in $[25/24+c\eta\log2/(16r^2),\infty]$: any compact interval strictly below the endpoint eventually lies below the cutoff up to the harmless $+1$. There is no converse support implication. Even the full joint limit forgets the depth rate. Nor does (2) force a small enough share: compensating even steps at the same finite heights are allowed, and height infinity carries no such compensation requirement.

## 6. Adversarial referee pass and open problem

| Test or proposed inference | Resolution |
|---|---|
| An initial run from $2^k-1$ contradicts the height bound | The bound requires a nonrepeating *infinite* orbit. Moreover these initial marks can have exponentially large heights relative to a horizon of order $k$. Theorem 2 puts the same phenomenon after stabilization. |
| Dispersed and slow diagonal schedules of 5.23 | Both lack a positive fixed source by construction and have no positive real states. In the first the moving marks have density one. In the slow schedule they eventually vanish despite the same binary limit. Either schedule's finite prefix can now occur after stabilization. |
| Every finite word embeds, hence one integer realizes all blocks | The backward source and preamble depend on the entire requested word. The construction imposes no nesting on the sources. A bounded number of lifts in a specified observed suffix does not control its marked fraction. |
| Infinite dispersed runs force infinitely many lifts for a positive source | Diagonal disagreement does so for the constructed schedules. No argument here obtains such disagreement solely from dispersion, gaps or growing marked mass. |
| Negative periodic orbits, e.g. $-1$ or the cycle through $-5$ | Affine transport holds there. Real log height of a positive state and counting positive distinct images do not apply. On a positive periodic tail, (2) with the correction discarded need not hold either. |
| Irregular gaps and horizon-crossing blocks | (1) uses a common shift at the chosen depth and height cutoff, regardless of preceding gaps or run boundaries. Variable shifts could lose injectivity. Theorem 3 keeps the actual terminal height; dropping it at linear scale would give a false zero-current law. |
| All heights can be treated by taking bigger test intervals in (2) | Compact support cannot detect an atom at infinity. Theorem 1 removes a polynomial range even when the binary marginal has other components. Neither theorem bounds all remaining visits. |
| S-unit finiteness after eliminating $n$ | The two cofactors may acquire arbitrary new odd primes, and the intervening word and its remainder vary. Fixed rank, coefficients and dimension have not been obtained. |

The sparse bound counts all low inputs on one orbit, so no independence or cycle classification is used. It restricts the missing population more than 5.22 by a power; the Phase 5.23 no-go had no real heights. Theorem 2 explains a further finite obstruction, and Theorem 3 gives restrictions even at finite heights above the cutoff. The exact Phase 5.22 bound, its stronger atomic version, divergence and nontrivial cycles remain open.

**Next direction.** Test an arithmetic property of *successive completed* marked runs rather than another cutoff exponent. At a run start write $x+1=2^kw$ with $w$ odd. Across a gap of $g$ even inputs, $2^g(x_{\rm next}+1)=3^kw+2^g-1$. Thus $2^g(x_{\rm next}+1)\equiv2^g-1\pmod{3^k}$. Seek a cumulative bound on the number or total length of *distinct* high-cofactor returns using these ternary residues at consecutive junctions, allowing $w$ to change. A useful first test is whether such a charge telescopes with an error depending on the initial integer and sublinear in the horizon. Theorem 2 rules out charging only fresh binary source digits in each observed run.

## 7. Verification

The [verifier](../results/phase5.24/verify.py) checks finite affine/lift identities, both modulus projections, inverse constructions, exact entropy and exponent certificates, low/high-word counting and the height boundary term. The tests of sparse images use finite samples distinct through the required look-ahead; they do not assume any known example of an infinite nonrepeating positive orbit. Tests of the finite budget use exact clipped products of rational heights. The analytic passage to a weak limit is proved above. See the [literature audit](phase5.24-literature-audit.md).

Local run: all 4,095 words through length 11, 81 all-odd examples, 26,299 marked pairs, 13,398 sparse partitions, 20 exact height flux cases and both dispersed and slow finite schedules passed. All repository phase5 verifier scripts present from 5.10 through 5.23 and all 109 unit tests passed.
