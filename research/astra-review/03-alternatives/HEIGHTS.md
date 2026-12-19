# C3. What the odd proportion below a height would force

**Claim type.** Necessary consequences on a single hypothetical escaping positive orbit. The existence of a limiting odd proportion is an additional hypothesis only where specified. No random model or inverse-density result is assumed.

## 1. A classification question

Fix the source $x_0$ once. Suppose its shortcut states $x_i$ are all distinct. On positive integers this is equivalent to escape to infinity, by determinism and finiteness of bounded sets. Write

$$
F(t)=\#\{i\ge0:x_i\le e^t\},\quad O(t)=\#\{i\ge0:x_i\le e^t,\ x_i\ {\rm odd}\},\quad E=F-O.
$$

These counts cover **all time**, including any returns below the cutoff. Put $a=\ln 2$, $b=\ln(3/2)$, $c=a/(a+b)$ and $p(t)=O(t)/F(t)$ when defined. Here $c$ is the critical odd proportion, distinct from the wave constant in [5.22](../../../docs/phase5.22-report.md). Write $f(X)=F(\ln X)$.

**Theorem.** Unconditionally on this orbit, $\liminf p(t)\ge c$. If $p(t)\to p$, then exactly one of the following growth laws holds.

| Regime | Necessary relation |
| --- | --- |
| Logarithmic | $p>c$ and $F(t)\sim t/(p\ln 3-\ln 2)$ |
| Slowly varying above logarithmic | $p=c$, $F(t)/t\to\infty$ and $f(\lambda X)/f(X)\to1$ for every $\lambda>0$ |
| Positive index | $c<p<1$, $f(\lambda X)/f(X)\to\lambda^\delta$ for every $\lambda>0$, with $\delta>0$ determined by $(1-p)2^\delta+p(2/3)^\delta=1$ |

The positive-index case requires $\delta\le H_2(c)$, where $H_2$ is binary entropy, so $p\le (1-2^{-\delta_*})/(1-3^{-\delta_*})$ with $\delta_*=H_2(c)$. Conversely each listed growth law forces the indicated parity limit. No assertion that any regime occurs is intended.

## 2. Two identities and a power bound

Counting images and accounting for the one missing initial state gives

$$
F(t)=E(t+a)+\#\{i:x_i\text{ odd},\ 3x_i+1\le 2e^t\}
+\mathbf1_{x_0\le e^t}. \tag{6}
$$

The middle term differs from $O(t-b)$ by at most one. Replacing it by $O(t-b)$ overcounts for each odd $x_i$ on an interval of length $\ln(1+1/(3x_i))$. The sum of those lengths is finite by the following direct argument, refining the elementary iteration of [5.15 §4](../../../docs/phase5.15-report.md) and [5.24 §2](../../../docs/phase5.24-report.md).

Fix $1/2<z<c$ and write $j$ for a positive integer. Of the states at most $2^j$, at most $2^{j H_2(z)}$ have more than $zj$ odd inputs in their next $j$ steps. The first $j$ bits specify a unique residue modulo $2^j$ by affine differencing, and the number of such words is bounded by the binomial theorem with probabilities $z,1-z$. All other $j$-step images are at most $3^{zj}+(3/2)^j\le2\cdot3^{zj}$ by the affine formula. They are distinct members of the same orbit. Thus

$$
f(2^j)\le 2^{jH_2(z)}+f(2^{1+zj/c}).
$$

Round the last exponent up. For all sufficiently large $j$ the rounded exponent is at most $j-1$. Iteration and a geometric sum give $f(X)=O_z(X^{H_2(z)})$. This implies summable reciprocals and $\limsup\ln f(X)/\ln X\le H_2(c)$ by taking $z\uparrow c$. In the positive-index case, testing the limiting ratio at 2 and telescoping logarithms gives that limsup equal to $\delta$. Monotonicity of $(1-2^{-s})/(1-3^{-s})$ for $s>0$ follows, for example, by expressing it as the fraction of the integral of $e^{-sv}$ on $[0,\ln3]$ lying in $[0,\ln2]$.

Integrate (6) from $-\infty$ to $t$. The bounded total correction just proved gives

$$
\int_{t-b}^t O(v)\,dv-\int_t^{t+a}E(v)\,dv=t+O_{x_0}(1). \tag{7}
$$

Monotonicity bounds the left side above by $bO(t)-aE(t)$. In particular

$$
p(t)\ge c+\frac{t-O_{x_0}(1)}{(a+b)F(t)}. \tag{8}
$$

This proves the unconditional assertion and $F(t)\ge(t-O(1))/b$. A closed cycle has no initial source term in (6). A finite path also loses its endpoint. Dropping that term in finite data can invalidate the reasoning.

## 3. Classifying local ratios when the proportion converges

First suppose $c\le p<1$. From (6), $F(t+a)\le 2F(t)/(1-p)$ eventually. Thus on every fixed bounded range of $v$, $F(t+v)/F(t)$ is bounded above and bounded away from zero. Along any $t_j\to\infty$ take a subsequence so $t_j/F(t_j)\to R$ and these monotone profiles converge at the continuity points of a positive finite nondecreasing function $g$. This follows by diagonal selection at rational $v$ and squeezing. At arguments where all three profiles are continuous, (6) gives

$$
g(v)=(1-p)g(v+a)+p\,g(v-b). \tag{9}
$$

Choosing the right-continuous version extends (9) everywhere by taking decreasing sequences outside the countable exceptional set. We include the classification argument to avoid assuming a bounded harmonic-function theorem for a possibly unbounded profile.

**Lemma.** For $p=c$ such a $g$ is constant. For $c<p<1$ it is $A+B e^{\delta v}$ for $A,B\ge0$ and the positive root in §1.

**Proof.** Write $q=1-p$ and fix a continuity point $v$. Assign to a particular ordered string of $k$ plus steps and $l$ minus steps the mass

$$
q^k p^l\,g(v+ka-lb)/g(v).
$$

These are consistent probability laws by (9) and depend only on the two counts. Consequently this mass equals $\int r^k(1-r)^l\,d\nu(r)$ for a probability on $[0,1]$. For completeness, take a weakly convergent subsequence of the distributions of the fraction of plus steps among the first $N$. Conditional on the count, drawing the first $k+l$ entries samples without replacement. Sampling with replacement differs by at most $\binom{k+l}{2}/N$ by coupling until the first index collision. Passing to the limit for each fixed $k,l$ gives the representation.

Take positive $k,l\to\infty$ with $ka-lb\to0$, possible since $a/b$ is irrational by unique factorization. Then

$$
\int (r/q)^k((1-r)/p)^l\,d\nu(r)\to1.
$$

In the open interval put $P(r)=\ln(r/q)+(a/b)\ln((1-r)/p)$. A set of positive measure with $P>0$ would force divergence by Fatou's lemma. Where $P\le0$, the integrand is uniformly bounded along this sequence. Indeed extract the power $\min(k,lb/a)$ of $e^{P(r)}$ and the remaining nonnegative exponents tend to zero, with bases bounded above. At the endpoints the integrand is zero. Dominated convergence therefore forces all mass onto $P=0$. Each root has $r=q e^{sa}$ and $1-r=p e^{-sb}$ with $q e^{sa}+p e^{-sb}=1$. Strict convexity and the derivative $a-p(a+b)\le0$ at zero give exactly the claimed possibilities. The formula for $g$ follows first on the dense set $v+ka-lb$ for nonnegative $k,l$ (irrational rotation, or the arbitrarily small positive and negative differences from continued fractions), then everywhere by monotonicity. $\square$

In particular the profile is continuous, so $g(0)=1$. Set $d=p(a+b)-a$. When $p=c$, (8) gives $R=0$ and all profiles equal one. This proves the slowly varying case. For $p>c$, (7) divided by $F(t_j)$ gives $R=dA$ because the exponential part integrates to zero in that difference by the root equation. Thus $0\le R\le d$ and the profile is uniquely specified by $R$.

There can be no persistent alternation between the constant and exponential profiles. Put $r(t)=t/F(t)$. Along every sequence with $r(t)\to R$,

$$
r(t+1)\to \Phi(R)=\frac{R}{R/d+(1-R/d)e^\delta}.
$$

Subsequence compactness just proved gives this implication without further selection, and $\Phi(R)<R$ for $0<R<d$. The liminf $l$ obeys $l\le\Phi(l)$, hence is 0 or $d$. In the latter case the limit is $d$ by (8). If $l=0$, fix $0<\eta<d$. Eventually $r(t)\le\eta$ implies $r(t+1)\le\eta$, since $\Phi$ increases on $[0,\eta]$ and $\Phi(\eta)<\eta$. Start at arbitrarily late such times and iterate. Between consecutive sample times monotonicity bounds $r(t+v)\le(1+1/t)r(t)$ for $0\le v\le1$. Letting $\eta\downarrow0$ gives the zero limit. This proves the dichotomy and the stated ratios.

For $p=1$, if $F(t)\ge(1+\epsilon)t/b$ at arbitrarily large times, apply (7) at $t+b$. It gives $aE(t+a+b)\ge bO(t)-t-O(1)\ge c_\epsilon F(t)$ there, for some $c_\epsilon>0$. Since $E=o(F)$, this forces $F(t+a+b)\ge K F(t)$ for any fixed $K>e^{a+b}$ at all sufficiently large such times. The inequality triggering the argument persists at the next time by this very growth. Iteration contradicts $F(s)\le e^s$. Combined with (8) this proves $F(t)\sim t/b$.

## 4. Converses and a Dirichlet check

If $F(t+v)/F(t)\to1$ for each fixed $v$, monotonicity bounds the variation in $O,E$ over bounded shifts by $o(F(t))$. Equation (7) gives $p(t)=(a+t/F(t))/(a+b)+o(1)$, proving both zero-index converses. For positive index, (6) at $t-a$ yields $O(t)=F(t)-F(t-a)+O(t-a-b)+O(1)$, where the third term is the odd counting function and the last is a bounded error. Iterate a fixed $k$ times and divide by $F(t)$. The limiting finite sum is $(1-2^{-\delta})\sum_{j<k}3^{-j\delta}$, with remaining limsup error at most $3^{-k\delta}$. Let $k\to\infty$.

For an independent check let $Z(s)=\sum x_i^{-s}$ and $Z_o(s)$ its odd subseries for real $s>0$ in the convergence range. Summing over the same successor set gives

$$
2^s(1-3^{-s})Z_o(s)=(2^s-1)Z(s)+x_0^{-s}
 -(2/3)^s\sum_{x_i\ {\rm odd}} x_i^{-s}\big[1-(1+1/(3x_i))^{-s}\big].
$$

The last sum is bounded on bounded positive $s$ by summable reciprocals. If the series blows up at a positive abscissa, the limiting weighted fraction follows at once. This calculation alone cannot assume blowup on the boundary or replace weighted counts by raw counts. The proof above needs neither step.

## 5. Checks and open issue

[experiments.py](experiments.py) takes the first path down to 1 from each of 8,192 starts. In 98,304 cuts with $Y\ge1$ the endpoint correction is required in every case. A separate seven-step control includes 1,856 endpoints above the tested cutoff, where subtracting one would instead be wrong. The rounded odd-count recurrence was iterated in 21,000 finite cases. All these paths are finite. They test exact accounting and say nothing empirical about an infinite escaping path.

The result concerns all-time height cutoffs. The time-normalized occupation law of [5.24](../../../docs/phase5.24-report.md) and [Tao's logarithmic-density theorem](https://doi.org/10.1017/fmp.2022.8) have different quantifiers. The harmonic classification uses the classical exchangeability principle, with its elementary derivation above. **Next test.** Can one either control the oscillation of $p(t)$ or use growing congruence data to exclude the positive-index profile? A constant limit by itself still leaves all three alternatives. The equations do not prove that the parity limit exists.
