# Phase 5.11 — Fixed-source arithmetic at varying run junctions

A large eligible wave start forces a growing number of subsequent parity runs to pass before another eligible wave can begin. Their lengths, their even gaps and their alignment are unrestricted. Moreover, on any one divergent positive orbit the union of these forward intervals from eligible starts occupies zero time density. This gives a restriction on where capture can recur. It supplies no positive lower bound for capture.

## 1. Baseline and clocks

At inspection main was `efa6b496dc811885ea7abfd3a8762bf6e1c02a9b`. PR #13 merged into #12, then #12 merged into main. Phases 5.4, 5.5 and 5.10 and the independent 5.10 audit are on main. PRs #9, #10 and #11 merged into the branch of open PR #8, whose head is `806e30c632e6283e87bf56cddca094ec0d7278b2`. Their Phase 5.6–5.9 reports are present there. This phase starts from main and uses no unmerged code. [Stacked reports and roadmap](https://github.com/Polik9000/Collatz-conjecture/tree/806e30c632e6283e87bf56cddca094ec0d7278b2/docs) · [Phase 5.4](phase5.4-report.md) · [Phase 5.10](phase5.10-report.md)

Fix a positive integer source. Each even input is halved and each odd input maps to $(3x+1)/2$. A wave is a maximal run of at least two odd inputs, starting at time zero or after an even input. For its start $\mu$, the run length is $v_2(\mu+1)$, by the identity $T^i(\mu)+1=(3/2)^i(\mu+1)$ through the first even state. A **parity run** below is a maximal string of equal input bits, and includes even runs and singleton odd runs. From a wave start, $t_j$ counts inputs consumed by the first $j$ full parity runs, with $t_0=0$. Every such run terminates: at an even state its length is $v_2(x)$, and at an odd state it is $v_2(x+1)$. Write $[x]_S=\prod_{p\in S}p^{v_p(x)}$, $b_S(x)=x/[x]_S$. Eligibility means $\log b_S(x)\le\sqrt{\log x}$ at a wave start. All logarithms are natural. $W_N$ counts wave inputs in $[0,N)$, clipping the last wave.

## 2. What a fixed source actually transmits

For $t$ steps from $\mu$ let $I\subset[0,t)$ be the set of odd input offsets and $Q=|I|$. Then
$$2^t x_t=A+R,\qquad A=3^Q\mu,\qquad R=\sum_{a\in I}2^a3^{|\{b\in I:b>a\}|},$$
where time is local to $\mu$. Initially $R=0$. A zero leaves $R$ unchanged and a one replaces it by $3R+2^t$, proving the formula and $0\le R\le3^t-2^t$ by induction. At successive wave starts use the entire intervening word, including its initial wave and all singleton odd runs. Its terminal output is excluded. At successive *odd-run* starts with word $1^h0^g$, the specialization is $2^{h+g}\nu=3^h\mu+(3^h-2^h)$ for $h,g\ge1$. The two types of successive starts can differ.

For odd $p$, $p^e\mid\mu$ implies $p^e\mid x_t$ iff $p^e\mid R$. In particular the greatest common divisor of an odd $\mu$ and $x_t$ is exactly $\gcd(\mu,R)$. This also applies from the original source $n$ by taking odd parts on both sides of the gcd identity. At 3 the first odd step produces a unit and every subsequent step preserves nondivisibility. At every odd prime, unequal valuations of $A$ and $R$ give their minimum at the output, while equal depths can produce extra cancellation. From 55 the word 11100 reaches 47, losing 5 and acquiring the prime 47. From 155 the word 110 reaches 175, retaining 5 and increasing its valuation. From 31 the next wave begins at 91 after 11111010, which contains a singleton. All three are direct positive trajectories. Thus neither inheritance nor universal loss of a source prime is valid. Even exact inheritance of one divisor gives no sufficient lower bound for the whole prime part.

## 3. A uniform estimate from one anchor

**Lemma.** Let $S$ be a fixed finite prime set and $p$ any fixed prime, possibly outside $S$. Anchor at an odd $\mu\ge3$, put $L=\log\mu$ and $b=b_S(\mu)$. For either $u=0$ or $1$, put $C=R+u2^t$. Whenever $C>0$,
$$
 v_p(2^t(x_t+u))\log p
 \ll_{S,p}(1+\log b+t)\log(2+L+t). \tag{1}
$$
This includes $t=0,u=1$ and every $t>0$ for both shifts since the first input is odd. The constant is effective and independent of the word. The omission of $t=0,u=0$ matters: the anchor itself may be a prime power.

**Proof.** $1\le C\le3^t$. If $v_p(A)\ne v_p(C)$ then $v_p(A+C)\log p\le\log C$. For equal depths $e$, factor out $p^e$; its logarithmic cost is at most $\log C$. If $A=C$, the remaining cost is $v_p(2)\log p$. Otherwise $A/C$ is a positive $p$-unit different from one. The valuation of $A/C+1$ is at most that of $(A/C)^2-1$. Express the latter product before subtracting one using the fixed primes in $(S\cup\{3\})\setminus\{p\}$ and the **one** moving rational base
$$
 \frac{b/p^{v_p(b)}}{C/p^{v_p(C)}}.
$$
Indeed in $A=3^Q[\mu]_S b$ one strips all powers of $p$ from numerator and denominator, which cancel at equal depth. Double the exponents to square the ratio, combining repeated fixed primes. The moving base can contain 3 if $3\notin S$. This factorization remains exact. Its logarithmic height after reduction is at most $\max(\log b,\log C)$. Omit bases equal to one and zero exponents. At least one base remains since $A\ne C$.

For rational $p$-unit bases $a_i$, exponents $d_i$ and a product different from one, Yu's estimate bounds its difference-from-one valuation by $K(p,m)\prod_i\max(1,h(a_i))\log B$, where $m$ is the number of bases and $B\ge\max(3,|d_i|)$. Here $h(r/s)=\log\max(|r|,s)$ in lowest terms with $s>0$. This is Theorem G in Bugeaud's exposition with field degree one and enlarged height factors. It allows dependent bases. There are finitely many choices of fixed bases, their heights are constant, and $B=O(2+L+t)$ since $Q\le t$ and $v_q(\mu)\le L/\log2$. This gives (1), including $p=2$. Keeping the cofactor and the offset in a single rational base is essential to this estimate. [Bugeaud, §2, equation (2.1) and Theorem G, p. 6](https://www.birs.ca/workshops/2012/12ss131/files/bugeaud_LFL.pdf#page=6)

Kunrui Yu's [*p-adic logarithmic forms and group varieties II*, Acta Arithmetica 89 (1999), 337–378](https://doi.org/10.4064/aa-89-4-337-378), Theorem 1, equations (1.2), (1.5), (1.8)–(1.10), also gives the stated estimate. To satisfy (1.2), take $K=\mathbb Q(\zeta_3)$ for $p=2$ and $K=\mathbb Q(i)$ for odd $p$. At any prime $\mathfrak p$ of $K$ above $p$, the rational bases are local units as required by (1.9): each fixed prime base differs from $p$, and both numerator and denominator of the moving base have had all powers of $p$ removed. On rationals, $\operatorname{ord}_{\mathfrak p}=e_{\mathfrak p}v_p$, and the height floor in (1.5) is fixed for this field and prime. Theorem 1 allows one or more bases, so it applies even when only one remains after the omissions above.

## 4. A growing number of varying runs

**Theorem.** Fix finite prime pools $S,P$ and $0<c<1/2$. For sufficiently large $S$-eligible wave starts $\mu$, put
$$ j=\left\lfloor c\frac{\log L}{\log\log L}\right\rfloor,\qquad L=\log\mu.$$
Then $t_j\le L^{1/2+c+o(1)}$. Uniformly for every integer $1\le t\le t_j$,
$$
 \log[x_t]_P\le L^{1/2+c+o(1)},\qquad \log x_t=L+o(L).
$$
Thus the outside cofactor $b_P(x_t)$ has logarithm $(1-o(1))\log x_t$ throughout, including the terminal output. Every later $P$-eligible wave start must occur strictly after $t_j$. If two adjacent waves in the full chronological list of actual waves are both eligible for the same fixed pool and the first start is sufficiently large, the $s$ intervening singleton odd runs satisfy $s\ge\lfloor j/2\rfloor$. Indeed, the second wave starts at $t_{2(s+1)}>t_j$: the gap consumes the first wave, the $s$ singleton runs and $s+1$ even runs. For adjacent members of the eligible-wave subsequence with $w$ intervening ineligible waves, the second start is at $t_{2(s+w+1)}>t_j$, giving $s+w\ge\lfloor j/2\rfloor$. No lower bound on $s$ alone is asserted in this case. Uniformity here is across all positive realizations with the stated anchor. Thresholds may depend on the fixed pools and $c$.

**Proof.** At $t_i$ choose $u=1$ for an odd state and $u=0$ for an even one. The next full run length is exactly $v_2(x_{t_i}+u)$. Apply (1) at 2; retaining or dropping the additional $t_i$ in the valuation on its left both give upper bounds for the run length. With $H=1+\sqrt L$ and $t_i\le L$, this yields
$$ H+t_{i+1}\le K_S\log(2+L)(H+t_i) $$
for a fixed $K_S\ge2$. The putative bound $H(K_S\log(2+L))^j$ is $L^{1/2+c+o(1)}<L$: take logs and use $\log(K_S\log(2+L))=\log\log L+O_S(1)$. Starting with zero, induction now justifies $t_i\le L$ at every application, including the last output bound. For $1\le t\le t_j$ apply (1) with $u=0$ and sum over $P$. The extra logarithmic factor is $L^{o(1)}$. Each step lies between halving and doubling, so $|\log x_t-L|\le t\log2=o(L)$. Subtraction gives the cofactor claim, which eventually violates the eligibility inequality at every such position. The empty pool obeys the same conclusion directly. ∎

For example, the result excludes two large eligible endpoints of an arbitrary single odd run followed by an arbitrary even gap. The next odd run may have any length. Bounded elapsed time, bounded aligned defect count and repeated identical cells are each unnecessary. If the number of intervening singletons is unbounded, the theorem gives only the displayed quantitative restriction; a gap between successive waves need not consist of just two parity runs.

## 5. What can be charged to a single positive source

**Corollary.** Fix $n,S,c$ and suppose the orbit of $n$ diverges. From each eligible start at time $a$, mark the interval $[a,a+t_j)$ on that same orbit. Use $j=1$ at heights too small for the large-height formula, and at least one run elsewhere. The union of these intervals occupies $o(N)$ inputs in $[0,N)$. Consequently wave inputs outside this union have lower limiting share at least $2\log_3 2-1$.

Indeed large eligible starts have $[\mu]_S\ge\mu^{1/2}$. The colored return-gap budget in Phase 5.4 §3, (2), bounds the sum of their $\log\mu$ for $a<N$ by $O_S(N+\log n)$, charging the first visit of each prime to the same $n$. With no odd primes in $S$ there are no large eligible starts. By §4 the *full* marked length is $o(\log\mu)$ uniformly. Given $\epsilon>0$, all sufficiently large marked lengths cost at most $\epsilon\log\mu$ each. The finitely many smaller starts on a divergent orbit contribute a fixed finite total. Summing, dividing by $N$ and letting $\epsilon$ tend to zero proves the union estimate, even with overlaps and terminal clipping. Subtract it from Phase 5.4's total wave-time lower bound. This extends zero density to whole following intervals containing a growing number of parity runs, including even inputs and waves whose own starts fail eligibility.

**What remains open.** Phase 5.7 distinguishes compatible prefixes with a positive source from changing positive realizers; Phase 5.8 forces frequent deviations from aligned 110; Phase 5.9 separates two nearly smooth starts across boundedly many defective triples; Phase 5.10 bounds capture on long identical cells. A single long odd run can contain arbitrarily many defective 111 triples, whereas many consecutive 110 cells have two parity runs per cell and zero defects. The run-count conclusion therefore treats a different class of intervals. The underlying affine identity, colored budget and valuation theorem are prior tools. We claim the quantitative varying-run and fixed-orbit interval conclusions relative to these repository results; global priority has not been established.

There is no lower bound here for the number of eligible anchors. With finitely many such anchors the corollary still holds. Applying (1) directly from a fixed odd source with $t$ arbitrarily large costs $O_{n,S,p}(t\log(2+t))$, already exceeding the elementary linear bound for the log height. Restarting at an eligible state restores a small cofactor but requires finding that state. Neither operation forces capture. Phase 5.4 D already implies that **if** a divergent positive orbit exists, every fixed finite pool has zero eligible time density there. Existence of an indefinitely avoiding divergent orbit, positive fixed-pool occupation on divergence, and exclusion of nontrivial cycles remain unresolved.

## Verification

Run `python3 results/phase5.11/verify.py` and `PYTHONPATH=src python3 -m unittest discover -s tests`. The finite checks compare direct iteration with the odd-offset sum, gcd transport, the rational factorization used at equal valuation, and both definitions of a full parity-run endpoint. They test the algebra and indexing. Asymptotic bounds and existence statements require the arguments above.
