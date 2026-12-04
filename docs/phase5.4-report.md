# Phase 5.4 — Time spent in rising waves with restricted prime factors

**4 December 2026.** Theorems A–C give necessary conditions on a divergent positive Collatz orbit. Theorem D gives an effective estimate for finite prefixes with distinct inputs, including the full length of the last eligible wave. Its denominator improves the proposed square root of a logarithm to a logarithm. A nontrivial cycle and an orbit escaping through large outside cofactors both remain possible.

## 1. Definitions and statements

Fix a positive integer $n$. Write $x_0=n$, $x_{t+1}=T(x_t)$, where $T(x)=x/2$ on even inputs and $T(x)=(3x+1)/2$ on odd inputs. Here $\log$ denotes the natural logarithm, $\log_a b=\log b/\log a$, and $v_p(p)=1$. All times count shortcut inputs, including even ones.

A wave is a maximal interval of consecutive odd inputs of length $k\ge2$ in the one-sided orbit. Its start $t$ satisfies $t=0$ or $x_{t-1}$ even. Write $\mu=x_t$. For any odd input $\mu$, let $k=v_2(\mu+1)$. Through $j=k$ the repeated odd formula gives

$$
x_{t+j}+1=3^j(\mu+1)/2^j.
$$

Indeed the right side is even for $0\le j<k$, so the corresponding inputs are odd and the induction can continue. At $j=k$ it is odd and the orbit value is even. Thus at a start, $k$ is exactly the length of the odd block. A singleton has $k=1$ and is excluded. In particular $\mu=1$ is never a wave start. The $k$ input indices are $t,\ldots,t+k-1$; the even endpoint $t+k$ is excluded.

For a predicate $P$ of wave starts and integer $N\ge1$, define two sums

$$
W_N(P)=\sum_{t<N,\ P(\mu)}\min(k,N-t),\qquad
F_N(P)=\sum_{t<N,\ P(\mu)} k ,
$$

where both sums range only over wave starts. A wave starting at $N-1$ contributes one to $W_N$ even if its second odd input is outside the observation interval. Write $W_N(*)$ for all wave time. Lower density means $\liminf_{N\to\infty}W_N(P)/N$ for one fixed orbit.

A repeated state forces eventual periodicity by determinism. A bounded positive orbit repeats. Conversely, in an orbit with no repeated state every finite set is visited only finitely often, hence $x_t\to\infty$. We call the latter orbit divergent. A counterexample avoiding 1 either enters a nontrivial cycle or diverges. Merely avoiding 1 does not by itself imply divergence.

For a fixed finite set $S$ of primes put $[\mu]_S=\prod_{p\in S}p^{v_p(\mu)}$, $b=b_S(\mu)=\mu/[\mu]_S$, and $s=|S\setminus\{2\}|$. Empty products are 1. The factor 2 can be omitted from $S$ at an odd start. Set $c=2\log_3 2-1=0.2618595\ldots$.

| Result | Hypothesis | Conclusion |
|---|---|---|
| A | Divergent orbit, fixed $S$ | $W_N(b=1)/N\to0$. |
| B | Same | $\liminf W_N(b>1)/N\ge c$. |
| C | Same | $\liminf W_N(b>\mu^{\eta_S})/N\ge c/2=0.1309297\ldots$. Take $\eta_S=c/[2s(1+2s\log_2 3)]$ for $s\ge1$, and $1/2$ for $s=0$. |
| D | Fixed $n,S$; $N\ge2$; $x_0,\ldots,x_{N-1}$ pairwise distinct | $F_N(\log b\le\sqrt{\log\mu})\ll_{S,n} N\log\log(3N)/\log(3N)$ with an effectively computable constant. |

## 2. How much time must a divergent orbit spend in waves?

Let $q_N$ count odd inputs at times $0\le t<N$. Multiply the exact step ratios, using $(3+1/x_t)/2$ at odd inputs. Then

$$
\log x_N=\log n-N\log2+q_N\log3+
\sum_{\substack{t<N\\x_t\ {\mathrm{odd}}}}\log(1+1/(3x_t)).
$$

On a divergent orbit the summands, extended by zero at even inputs, tend to zero. Their Cesàro average therefore tends to zero. More explicitly, on a distinct prefix the sum is at most $H_N/3$, where $H_N=\sum_{i=1}^N1/i$: use $\log(1+y)\le y$ and order the distinct positive inputs by size. Since $\log x_N\ge0$, this gives $\liminf q_N/N\ge\log_3 2$ on a divergent orbit. This is a lower limit; convergence of the odd fraction is unnecessary.

In the observed binary string there are at most $N-q_N+1$ odd runs, since separate runs need an intervening even input. Every odd input after the first in its observed run belongs to a true wave. Hence

$$
W_N(*)\ge q_N-(N-q_N+1)=2q_N-N-1.
$$

Runs at the left endpoint are included, and a final incomplete run can only make this lower bound conservative. Thus $\liminf W_N(*)/N\ge c$.

## 3. A return gap with an explicit constant

Suppose $x$ is an odd wave start, $d\ge1$, and $y=T^d(x)$ is another wave start. Let $q$ count odd inputs on this intervening segment. The affine identity is $2^d y=3^q x+R_d$. From $R_0=0$, an even step preserves $R_i$ and an odd step gives $R_{i+1}=3R_i+2^i$. The first step is odd, so $R_d>0$. Induction, with the all-odd recurrence as upper bound, gives $R_d\le3^d-2^d$. These facts allow arbitrary intermediate parities.

Suppose that an odd prime $p$ satisfies $p^{v_p(x)}\ge x^\alpha$ and $p^{v_p(y)}\ge y^\alpha$ for some $\alpha>0$. Then $p^{\min(v_p(x),v_p(y))}$ divides the positive $R_d$. Since $T(z)\le2z$ for positive $z$, $\min(x,y)\ge y/2^d$. Consequently

$$
(y/2^d)^\alpha\le p^{\min(v_p(x),v_p(y))}\le R_d<3^d,\qquad
\log y<dD_\alpha,\quad D_\alpha=\log2+\alpha^{-1}\log3. \tag{1}
$$

For $s\ge1$, select any set of wave starts before $N$ with $[\mu]_S\ge\mu^\gamma$, $\gamma>0$. One of the $s$ odd prime powers must be at least $\mu^{\gamma/s}$. Assign each start to one such prime, choosing the least in a tie. Apply (1) between consecutive starts *in each list*. If the first and last times in a list are $u,v$, the sum of its logarithms is at most

$$
\log n+u\log2+D_{\gamma/s}(v-u)\le\log n+D_{\gamma/s}N.
$$

The first occurrence uses $x_u\le 2^u n$. Empty lists contribute zero. Adding gives the effective bound

$$
\sum_{\mathrm{selected}}\log\mu\le s\log n+sD_{\gamma/s}N. \tag{2}
$$

The powers witnessing membership can vary at each visit. The list construction uses exactly one prime per start, and the sum of its gaps telescopes in elapsed time.

## 4. Proofs of A, B and C

Bugeaud–Evertse–Győry, Theorem 2.1(i), states that for a squarefree $f\in\mathbb Z[X]$ of degree $m\ge2$, a fixed nonempty finite set $U$ of primes, and each $\epsilon>0$, one has $[f(x)]_U\ll_{f,U,\epsilon}|f(x)|^{1/m+\epsilon}$ at integers $x$ with $f(x)\ne0$. Its constant is ineffective. Use $f(X)=X(X+1)$ with distinct roots $0,-1$, and $U=S\cup\{2\}$. Every wave start is odd and at least 3. The $U$-part contains both $[\mu]_S$ and $2^k$ as relatively prime factors. Thus for each $\epsilon>0$, since $\mu+1\le2\mu$,

$$
 k\log2\le\log b+2\epsilon\log\mu+O_{S,\epsilon}(1). \tag{3}
$$

**A.** For $b=1$, divide (3) by $\log\mu$ and let $\epsilon$ decrease to zero. This proves $k=o_S(\log\mu)$ along smooth starts tending to infinity. For any $\delta>0$, split off finitely many starts with $k>\delta\log\mu$ on the fixed divergent orbit. The rest contribute at most $\delta(s\log n+sD_{1/s}N)$ by (2). Divide by $N$ and send $\delta$ to zero. This proves A even for full lengths. If $s=0$ there are no smooth wave starts.

**B.** Subtract the clipped smooth contribution in A from $W_N(*)$ in §2. The complement is exactly $b>1$.

**C.** For $s\ge1$, temporarily fix $0<\eta\le1/2$. On the complementary set $b\le\mu^\eta$, (3) gives $\limsup k/\log\mu\le\eta/\log2$ as the selected $\mu$ tend to infinity. If there are only finitely many, their total is fixed. Otherwise the same finite-exception argument as in A and (2) with $\gamma=1-\eta$ give

$$
\limsup F_N(b\le\mu^\eta)/N
 \le \eta s\left(1+\frac{s\log_2 3}{1-\eta}\right)
 \le \eta s(1+2s\log_2 3).
$$

The stated $\eta_S$ lies in $(0,1/2)$ and makes the last expression $c/2$. Subtract this upper bound from the lower bound in §2 using $W_N\le F_N$ for the complementary waves. For $s=0$, every wave has $b=\mu>\sqrt\mu$, giving the stronger $c$. The exponent $\eta_S$ is explicit and computable. The use of (3) supplies no effective convergence threshold for C.

## 5. An effective valuation bound

For every odd $\mu\ge3$ we claim

$$
v_2(\mu+1)\le v_2(\mu^2-1)
 \ll_S(1+\log b)\log\log(3\mu). \tag{4}
$$

**Primary theorem.** Yu's *p-adic logarithmic forms and group varieties II*, Theorem 1, equations (1.2), (1.5), (1.8)–(1.10), gives the following instance. Use $K=\mathbb Q(\zeta_3)$, where the prime over 2 has ramification index 1 and residue degree 2 because $X^2+X+1$ is irreducible modulo 2 and its discriminant is odd. This field meets (1.2). For $m\ge1$ positive odd integer bases $a_i>1$, integer exponents $u_i$, $\prod a_i^{u_i}\ne1$ and $B\ge\max(3,|u_1|,\ldots,|u_m|)$, the bound is

$$
v_2\left(\prod_i a_i^{u_i}-1\right)
 < C(m,2,\mathfrak p)\prod_i\max(\log a_i,\log2)\,\log B .
$$

Indeed each base is a positive odd integer and hence a local unit at the prime above 2; its absolute logarithmic height is $\log a_i$, and the ideal valuation restricts to ordinary $v_2$. In the specialization below the bases are pairwise coprime: distinct active primes are coprime, and $b$ is coprime to every prime in $S$. Thus they are multiplicatively independent: taking a prime valuation in the support of each base forces its exponent in any multiplicative relation to vanish. This is an explicit consistency check; the quoted form of Yu's theorem does not require an independence hypothesis. The constant is explicitly defined by Yu's (1.10), with the $p=2$ choices $a=32,c=58$ there. [Original paper, pp. 337–339](https://bibliotekanauki.pl/articles/1390501.pdf) · [Journal record and DOI](https://doi.org/10.4064/aa-89-4-337-378)

**Check on the strategy's 2007 citation.** Bugeaud's *Estimates for linear forms in logarithms*, Theorem G, explicitly attributes its simplified estimate to Yu (2007), p. 190. In the rational, $p=2$ case its coefficient on $\prod_i\log A_i\,\log B$ is $2(16e)^{2(m+1)}m^{5/2}(\log(2m))^2/(\log2)^2$, with $\log A_i\ge\max(h(a_i),1/(16e^2))$. Taking $\log A_i=\max(1,\log a_i)$ suffices. We checked this statement in Bugeaud. The 2007 publisher provides publication metadata but gates the original theorem pages; the independent primary proof above uses Yu (1999) directly. [Bugeaud, §2, equation (2.1) and Theorem G](https://www.birs.ca/workshops/2012/12ss131/files/bugeaud_LFL.pdf) · [Yu, *Forum Mathematicum* 19 (2007), 187–280](https://doi.org/10.1515/FORUM.2007.009)

**Specialization.** Use the active odd $p\in S$ as bases with exponents $2v_p(\mu)$ and, if $b>1$, the single additional base $b$ with exponent 2. The product is $\mu^2>1$. In particular a composite $b$ uses only one height factor, regardless of its factorization. For $b=1$ omit that base. There is at least one base, and at most $s+1$. The product of height factors is at most $(1+\log b)\prod_{p\in S,\ p>2}\max(1,\log p)$. Take $B=\max(3,2\log\mu/\log 2)$, which bounds all exponents. Then $\log B\ll\log\log(3\mu)$ with an absolute effective constant. Maximizing Yu's displayed field constant over $1\le m\le s+1$ proves (4), including the one-base cases.

## 6. Proof of D with the stronger denominator

Assume only that the inputs before $N$ are distinct. All contributions below count full lengths. We separate two ranges of **logarithmic height** at $L=(\log N)^2/4$, initially for sufficiently large $N$ with $L\ge e^4$. For an eligible start let $u=\log\mu$.

* If $u\le L$, then $b\le e^{\sqrt L}=\sqrt N$ and each $p$-exponent is at most $L/\log p$. Thus the number of eligible starts in this range is at most $\sqrt N\prod_{p\in S,\ p>2}(1+L/\log p)$. This counts integer factorizations; distinctness allows one occurrence per integer. Each contributes at most $\log_2(\mu+1)\le (L+\log2)/\log2$. Total cost is $O_S(\sqrt N(1+L)^{s+1})$.
* If $u>L$, then $\log b\le\sqrt u\le u/2$. Hence $[\mu]_S\ge\mu^{1/2}$. For $s=0$ this range is empty. Otherwise (4) gives $k/u\ll_S(\log u)/\sqrt u$, using $1+\sqrt u\le2\sqrt u$ and $\log\log(3\mu)=\log(u+\log3)\ll\log u$. The function $(\log u)/\sqrt u$ decreases for $u>e^2$. Therefore $k/u\ll_S(\log L)/\sqrt L\ll\log\log(3N)/\log(3N)$ throughout the range. Apply (2) with $\gamma=1/2$ to the sum of $u$ over these selected starts.

The first cost is absorbed by the second rate since $\sqrt N$ dominates every fixed power of $\log N$. All constants are effective: for instance bound $z^j e^{-z/2}$ by $(2j/e)^j$ for $z=\log N$ and fixed integer $j>0$. For the bounded range of small $N$, the number of starts is at most $N$ and each full length at most $\log_2(1+2^N n)$, an effective bound. Thus D holds for every $N\ge2$. The denominator $\log(3N)$ implies the requested estimate with $\sqrt{\log(3N)}$.

No lower bound of order $\log N$ on each $\log\mu$ has been used. Its general bounds are $\log3\le\log\mu\le\log n+t\log2$. The split estimates the number of small heights and the *sum* of large heights. A final wave may continue arbitrarily far beyond the observed distinct inputs: inequalities (3) and (4) bound its whole future length using its starting value alone.

**Why distinctness matters.** A nontrivial cycle would have a wave. If each odd input $z>1$ in the cycle were followed by an even input, then $T^2(z)=(3z+1)/4<z$ and all subsequent halvings down to the next odd state would decrease it further. The odd states could not close up. Take $S$ to contain the factors of one wave start in such a cycle. Its repeated occurrences contribute linearly in $N$, contradicting any unrestricted sublinear estimate. The unrestricted assertion for every $n,S$ would therefore exclude nontrivial cycles. Conversely, if no nontrivial cycles exist, orbits either have distinct inputs or eventually enter $1,2$, where all odd runs are singletons; each convergent orbit has finite total wave mass. This converse is an asymptotic statement and does not provide an effective convergence test. Theorem D as stated is unconditional.

## 7. Literature, adversarial checks and the remaining problem

| Source | Scope and overlap |
|---|---|
| Bugeaud, Evertse & Győry, *Acta Arithmetica* 184 (2018), 151–185 | Theorem 2.1(i) is the squarefree-polynomial estimate used in (3). The effective Theorem 2.2 has a different exponent. Neither statement weights orbit time. [Original theorem](https://irma.math.unistra.fr/~bugeaud/travaux/BuEvGy-AAdef.pdf) |
| Yu (1999, 2007), cited in §5 | Published 2-adic bounds for individual values. The finite colored-gap sum and count of eligible small heights are additional steps. |
| Verger-Gaugry, *Uniform Distribution Theory* 21 (2026), 1–9 | Theorem 1.2(ii) gives the wave height and infinitely many waves on a divergent orbit. Part (iii) gives infinitude of the primes generated by waves under bounded heights. Its pool includes factors of $\mu+1$ and subsequent wave states through the first even value. Our pool is tested on the unshifted $\mu$, weighted by $k$. [Journal article](https://doi.org/10.66833/UDT-2026-0001) |
| Yueer Yang, *Multiplicative Rank and Quantitative Return Bounds for Collatz Orbits*, preprint (6 September 2026) | Direct prior work: local rank-two termination, finite-rank eventual periodicity, logarithmic rank growth on positive-proportion samples, quantitative returns to unions of multiplicative cosets, and fixed-pool prime-to-$S$ cofactor escape at density-one times. The later manuscript below explicitly identifies Yang as its direct predecessor and reports stronger quantitative consequences. These are prior results, not claims of Phase 5.4. The distinction here is the full-length sum for maximal multi-odd waves selected by the factorization of their unshifted starts; no priority claim is made. [Yang, DOI](https://doi.org/10.5281/zenodo.22554650) |
| *Prime-power returns and multiplicative complexity of Collatz orbits*, public manuscript, 13 November 2026 | This later manuscript explicitly credits Yang's September 2026 preprint as direct prior work. Its results strengthen several return, rank-growth and prime-to-$S$ cofactor-escape estimates, including power-saving coset visits and stronger cofactor thresholds. Its stated estimates concern odd-state selections and cofactor thresholds; the specific full-length sum over maximal waves conditioned on the factorization of each unshifted start in Theorem D is a different weighted observable. Prime-power return charging and cofactor escape are therefore prior art, not claimed as new here. [Manuscript, §§1–4](https://rstation.ai/problems/collatz/papers/138) |
| Rozier & Terracol, *Discrete Mathematics* 349 (2026), 115167 | Corollary 3.3 deduces Collatz from finiteness of paradoxical prefixes. A–D control a different observable on distinct trajectories. They leave the cycle case and paradoxical-prefix finiteness open. [Corollary 3.3](https://arxiv.org/html/2502.00948v5) |
| Tao, *Forum of Mathematics, Pi* 10 (2022), e12 | Theorem 1.3 bounds minima for logarithmically almost all starts. One exceptional divergent orbit could satisfy all our lower bounds. [Theorem 1.3 and Remark 1.4](https://doi.org/10.1017/fmp.2022.8) |

The discovery search covered wave minima, smooth starts, $S$-parts, cofactor escape, prime-power returns and weighted occupation, including the cited journal articles and public manuscripts. The specific full-length sum at the unshifted starts was not found there. This is a distinction between the statements inspected; priority is unverified. Phases 2–5.3 treat parity words, run realization, census ratios or displacement cuts. Here the factorization of the actual starts at successive visits enters (1), and the height of each visit enters (3) or (4).

**Independent review.** Three reviewers worked from the proposed statements. The proof reconstruction checked the harmonic correction, singleton count and endpoint costs. The source review checked the squarefree-polynomial hypotheses, 2-adic unit condition, finite number of bases and moving cofactor. The adversarial review identified the cycle obstruction and obtained the stronger cutoff in §6. The estimates use the fixed source to pay the first visit per prime. A source-independent sublinear bound on all finite observations would actually fail: for $j\ge3$ there exists $h$ with $3\cdot5^h\equiv-1\bmod 2^j$. Indeed 5 has order $2^{j-2}$ by $v_2(5^{2^r}-1)=r+2$, and generates all units congruent to 1 modulo 4, including $-1/3$. Thus a start supported on $\{3,5\}$ can occupy the first $j$ steps in one wave, with distinct increasing inputs. No mathematical objection remains to the fixed-source, distinct-prefix statements. Direct access to the theorem pages of Yu (2007) and exhaustive novelty verification remain limitations of the literature audit.

As finite indexing checks, exact integer iteration from each start 1 through 500 up to the first repeat verified the remainder and common-divisor inequalities on 6,330 ordered pairs of wave starts and the wave-time counting inequality on 18,028 cutoffs. The proofs above are independent of these checks.

**What would bridge the gap?** For example, prove that on every orbit tending to infinity there exists a *fixed* finite $S$ such that $\limsup W_N(\log b_S(\mu)\le\sqrt{\log\mu})/N>0$. D would contradict this and exclude divergence. A–C instead require a positive time share at starts with large outside cofactors, for each fixed $S$ separately. A single large prime is unnecessary: the cofactor can be a product of smaller prime powers. None of the sources gives the proposed positive limsup. There is no credible mechanism here for forcing it, and cycle exclusion would still be needed to prove Collatz.

**Decision: GO.** The qualitative occupation theorems and an effective finite-prefix estimate survive independent review. The bridge to universal convergence is open.
