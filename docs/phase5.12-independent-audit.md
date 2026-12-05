# Independent referee audit of Phase 5.12

**Verdict A — PROVED. I recommend merging [PR #15](https://github.com/Polik9000/Collatz-conjecture/pull/15) at the audited revision.** Both distinct-prefix estimates and the following-interval estimate hold. The sparse clock demonstrates a limitation of the numerical conditions. The existence of a suitable recurrence lower bound on a divergent positive orbit remains open.

| Audit item | Revision or result |
|---|---|
| Base | `main` at `d7e22e0ffd547fe5190abcd14c7a49e58449cff8` |
| Research branch | `research/phase-5-12-quantitative-recurrence` at `3436b1ba82a6950cf844db837debdb6dc90cd8cf` |
| Earlier stacked text used for comparison | Phases 5.8 and 5.9 at `806e30c632e6283e87bf56cddca094ec0d7278b2` |
| Scope | The report, its inherited mathematical inputs, the roadmap entry, the submitted verifier and tests. Proof reconstruction preceded inspection of the verifier. |

## 1. Statement and endpoint conventions

Fix a positive integer $n$ and a finite set of primes $S$. Start with $x_0=n$, halve an even input, and replace an odd input by $(3x+1)/2$. At time zero or after an even input, take the entire ensuing odd run if it has at least two inputs. At its start $a$ let $\mu=x_a$, $L=\log\mu$, $u=\prod_{p\in S}p^{v_p(\mu)}$, $b=\mu/u$. During the run $x_{a+h}+1=3^h(\mu+1)/2^h$. This is even for $h<k=v_2(\mu+1)$ and odd at $h=k$, which proves the run length and gives $\mu\ge3$. The starting time is eligible if $\log b\le\sqrt L$.

For every $N\ge2$ for which $x_0,\ldots,x_{N-1}$ are pairwise distinct, the eligible starts $a<N$ satisfy
$$
 H=\sum 1\ll_{S,n}\frac{N}{\log^2(3N)},\qquad
 F=\sum k\ll_{S,n}\frac{N}{\log(3N)}
$$
with effective constants. The clipped mass is $W=\sum\min(k,N-a)$. In particular $a=N-1$ contributes $1$ to $W$ and $k$ to $F$. All the weight estimates below use full lengths.

## 2. Two arithmetic inputs

**Return cost.** For a word of length $d$ with $q$ odd inputs, induction gives $2^d y=3^q x+R_d$. A zero preserves the numerator remainder. A one at offset $h$ replaces $R_h$ by $3R_h+2^h$. The all-ones sequence has remainder $3^h-2^h$ and bounds every word from above at every step. Between wave starts the first bit is one, so $0<R_d\le3^d-2^d$. For any prime $p$, its common endpoint power divides the difference $2^dy-3^qx$. If both endpoint powers are at least the endpoint raised to $\alpha>0$, then
$$
 (y/2^d)^\alpha\le\min(x,y)^\alpha
 \le p^{\min(v_p(x),v_p(y))}\le R_d<3^d.
$$
Here $T(w)\le2w$ on positive integers. Thus $\log y<dD_\alpha$ with $D_\alpha=\log2+\log3/\alpha$. This implication starts with actual divisibility at both endpoints. It never predicts a shared prime.

Put $s=|S\setminus\{2\}|$. For $s>0$ and $u\ge\mu^{1/2}$ at least one of the $s$ prime powers is $\ge\mu^{1/(2s)}$, by multiplication. Choose the least qualifying prime. In one nonempty color list with first and last times $f,l$, the first log costs at most $\log n+f\log2$. Successive later logs cost at most $D_{1/(2s)}(l-f)$ in total, by telescoping the elapsed gaps. Adding the lists bounds the selected height sum by $s(\log n+D_{1/(2s)}N)$. Overlapping time spans between different colors cost at most this fixed factor $s$. Repeated values would cause no problem for this gap argument. Distinctness matters in the subsequent enumeration. For $s=0$, $u=1$, and $L\ge\log3>1$ makes $L\le\sqrt L$ impossible. Including 2 in a mixed pool changes no exponent at an odd start.

**Pointwise length.** In Yu (1999), Theorem 1, use $K=\mathbb Q(\zeta_3)$ at 2. The quadratic cyclotomic polynomial is irreducible modulo 2, the discriminant is odd, and $(d,e,f)=(2,1,2)$. Condition (1.2) holds and the ideal valuation on rationals is $v_2$. In (1.9) the local units are the active odd primes in $S$, with exponents $2v_p(\mu)$, and the single odd integer $b$ with exponent 2 when $b>1$. Their product is $\mu^2\ne1$. Omit inactive primes and the base 1. At least one base remains, including when $u=1$ or $b=1$. The theorem allows one base and only requires unit bases and a nonzero difference from 1 here. Its extra field-degree condition (1.11) concerns an optional better constant.

The height floor in (1.5) is $f\log2/d=\log2$. The product of height factors is at most a fixed $S$-constant times $1+\log b$, even for a composite moving cofactor. Take the exponent bound $U=\max(3,2L/\log2)$. By (1.8)–(1.10), maximizing the explicit constant over the finitely many base counts $1,\ldots,s+1$ gives
$$
 k\le v_2(\mu^2-1)\ll_S(1+\log b)\log U
 \ll_S(1+\log b)\log(L+\log3).
$$
All these constants are effective. Bugeaud's Theorem G independently gives the same height product and $\log U$ dependence for rational bases. See the references in §8.

## 3. Count and full mass

Write $z=\log N$, $A=z^2/4$, $B=z^4$. Take $N$ large enough that $A>4$ and $B>e^2$. For eligible $L>A$, $\log b\le\sqrt L\le L/2$. Consequently the colored budget bounds their total $L$ by $O_{S,n}(N)$.

* **Small, $L\le A$.** Each exponent of an odd $p\in S$ is at most $A/\log p$, giving at most $\prod_p(1+A/\log p)=O_S((1+A)^s)$ choices of $u$ (product over the odd primes). There are at most $\lfloor\sqrt N\rfloor$ cofactors since $b\le e^{\sqrt A}$. A pair determines a unique integer and the distinct observed inputs give it at most one time. Each full length costs at most $(A+\log2)/\log2$. Thus even the mass is $O_S(\sqrt N(1+A)^{s+1})=o(N/z^2)$.
* **Count above $A$.** Each start uses more than $A$ of the total log height. Their number is $O_{S,n}(N/A)$. Together with the small range this proves the estimate for $H$.
* **Intermediate, $A<L\le B$.** If $k\log2\le\sqrt L$, then $k\le L/(\sqrt A\log2)$ and summing gives $O_{S,n}(N/z)$. Otherwise $1\le b\le e^{\sqrt L}<2^k$, with strictness coming from the strict exceptional condition. For fixed $(u,k)$, oddness gives an inverse for $u$ modulo $2^k$. The divisibility $2^k\mid ub+1$ selects the residue $-u^{-1}$. Its least nonnegative representative is odd and lies in $[1,2^k-1]$. Two representatives in that interval would differ in absolute value by less than their modulus. Exact valuation, coprimality with $S$ and eligibility can only remove this candidate. There are $O_S((1+B)^s)$ smooth parts and $O(1+B)$ lengths since $k\le(B+\log2)/\log2$. Each pair costs $O(1+B)$ in full weight, once at most by distinctness. The exceptional mass is $O_S((1+B)^{s+2})=o(N/z^2)$. Relaxing divisibility does not give a new qualifying wave.
* **Large, $L>B$.** From §2 and eligibility, $k/L\ll_S(\log L)/\sqrt L$. The derivative of the last function is $L^{-3/2}(1-\tfrac12\log L)$, negative above $e^2$. At $B$ its value is $4\log z/z^2$. Summing against the colored height budget gives $O_{S,n}(N\log z/z^2)$.

These three mass contributions prove the estimate for $F$ independently of any inference from $H$ alone. The fixed-degree polynomial absorptions are effective, for instance by maximizing $z^j e^{-z/2}$. The cutoff for $N$ can be chosen explicitly. For the bounded remaining horizons use $H\le N$, $F\le N\log_2(1+2^N n)$. The ratio of $\log(3N)$ to $\log N$ is bounded for $N\ge2$. No step enumerated future states or required their distinctness.

## 4. The following parity runs

Fix $0<c<1/2$ and $0<\eta<1-2c$. From every eligible start take the first $j$ full runs, with $j=\lfloor c\log L/\log\log L\rfloor$ at large heights, at least one elsewhere, and the stipulated one-run convention at small heights. Let $t_j$ be their total duration. On the same distinct prefix,
$$
 \sum_{a<N,\,a\text{ eligible}} t_j(a)
 \ll_{n,S,c,\eta}N/(\log(3N))^{1-2c-\eta}.
$$

To reconstruct the needed Phase 5.11 input, at elapsed time $t$ write $2^t(x_t'+v)=3^Q\mu+C$ in local coordinates, where $C=R_t+v2^t$ and $v=1$ for an odd state, zero for an even one. Then $1\le C\le3^t$, including $t=0$ at the odd anchor. Unequal 2-adic depths of the summands give valuation at most $\log_2 C$. At equal depths the left summand $3^Q\mu$ is odd, so $C$ is odd. If the summands coincide the extra depth is one. Otherwise bound the depth of $3^Q\mu/C+1$ using the squared ratio minus one. Its fixed bases are the active primes of $S\cup\{3\}$ other than 2, and the single moving rational base $b/C$ has height at most $\max(\log b,\log C)$. Omit units equal to one, combine the fixed exponents, and apply Yu with doubled exponents $O(1+L+t)$. Multiplicative dependence is allowed. This bounds the next full run length by $O_S((1+\sqrt L+t)\log(2+L+t))$.

With $h=1+\sqrt L$, as long as $t_i\le L$ we therefore have $h+t_{i+1}\le K_S\log(2+L)(h+t_i)$. The putative bound $h(K_S\log(2+L))^j=L^{1/2+c+o(1)}$ is less than $L$ eventually, justifying every iteration by induction. The error is uniform over the eligible starts for fixed $S,c$. For $\beta=1/2+c+\eta/2<1$ we get $t_j\ll_{S,c,\eta}L^\beta$. Bounded heights involve finitely many integer starts, each with a determined future and finite runs (lengths given by valuations). Enlarging the constant covers them.

Below or at $A$ the pair count of §3 costs at most $O_{S,c,\eta}(\sqrt N(1+A)^{s+1})$ including the interval weights. Above $A$, $L^{\beta}\le L A^{\beta-1}$, so the colored bound costs $O_{S,n,c,\eta}(N A^{\beta-1})$. Substituting $A$ gives precisely $2(1-\beta)=1-2c-\eta$ in the denominator. The clipped union is bounded by the sum of full lengths even for overlapping intervals extending beyond $N$. Uniformity is in the prefix for fixed parameters. No uniformity as $c$ or $\eta$ approach their boundary is claimed.

## 5. Multiple anchors on one specified source

For a fixed realized word let $Q_i,R_i$ be the prefix odd count and remainder at time $i$. Use the local remainder $R_{ij}$ for the entire half-open word $[i,j)$, starting its powers of 2 at offset zero. With $q=Q_j-Q_i$, composition gives $R_j=3^qR_i+2^iR_{ij}$. For $p\ge5$, both 2 and 3 are units, so $p^e\mid x_i$ is equivalent to $n\equiv r_i=-3^{-Q_i}R_i\pmod{p^e}$. Substitution gives $r_j-r_i=-2^i3^{-Q_j}R_{ij}$. The sign corresponds to later minus earlier.

For each prime choose any deepest mark $h$, $E=e_h$. All divisibilities hold exactly when the specified source belongs to $r_h\bmod p^E$ and $p^{e_i}$ divides the chronological local remainder between $i$ and $h$ for every other mark. This follows by reduction of the deepest residue modulo each shallower power. Equal maxima must agree modulo the full power, zero depths impose nothing, and depths never add. This tests lower bounds on valuations. Exact depths would require an additional failure of divisibility one level higher.

Across primes CRT gives a class modulo $\prod p^{E_p}$. A length-$d$ parity word gives a class modulo $2^d$: successive binary lifts differ at their first unconstrained bit because after $t$ common steps an initial difference $2^t$ gives odd difference $3^{Q_t}$. Thus the simultaneous residue conditions can produce positive realizers, but for a given $n$ its membership is indispensable. For example $155$ and $187$ realize the same first five bits $11011$. At times 0 and 3 the conditions $5\mid x_0$, $25\mid x_3$ hold for $155$ (later value $175$) and fail for $187$. The local consistency test sees the same word. At 2 all marked starts have valuation zero. At 3 all states after the first odd step are units: its output is $2\bmod3$, and halving a unit preserves nondivisibility. Before that step initial halvings preserve the source's 3-depth. This handles the possible first odd wave and explains both prime exclusions.

## 6. The sparse schedule and the fixed-source obstruction

The seven bits $1101110$ have two maximal waves, of lengths 2 and 3, with one even input after each. Their limiting clipped share is $5/7$. Marks $a_i=7\cdot2^i$, $i\ge4$, are length-two starts. Since $11^{2i+1}\equiv3\pmod8$, their labels have exactly depth 2 after adding one. Remaining labels $p\equiv3\pmod8$, excluding 11, and $p\equiv7\pmod{16}$ give exactly depths 2 and 3. Their progressions are reduced and disjoint, and the increasing prime lists exist by Dirichlet. Each prime label occurs once. Outside a fixed pool its cofactor is itself and $\log p>1$ excludes eligibility. The marked powers qualify exactly for pools containing 11. Thus for $S=\{11\}$ exactly $H=\#\{i\ge4:a_i<N\}$ qualify and $F=2H=O(\log(3N))$. At $N=a_i+1$ the clipped mass is $F-1$. Other fixed pools add at most finitely many prime-label hits.

* For $0<\gamma\le1$, labels with $[\mu]_S\ge\mu^\gamma$ contribute a pool-dependent finite sum plus at most $\sum_{a_i<N}(2i+1)\log11=O(\log^2(3N))$. Complementary waves retain limiting share $5/7$. The numerical inequality for recurring color 11 holds even at $\alpha=1$: at $i=5$, $11\log11<112\log6$, and the right side doubles each time while the left grows by $2\log11$. This verifies the height–gap conclusion only. Neither this calculation nor the roadmap asserts actual affine returns for the labels.
* Aligned starts $3j\bmod7$ traverse all residues. Exactly offsets 0 and 4 read $110$, giving $E_J=5J/7+O(1)$ with bounded discrepancy also on translated windows. This yields the Phase 5.8 multiplicative-window lower bound for each fixed defect budget. The number of complete defective triples between late successive marks tends to infinity, and $H(3J)=o(E_J)$. For the stronger Phase 5.9 endpoint interpretation, every late nonmarked prime outside the pool has log-cofactor ratio one. Hence a bounded-defect pair at sufficiently large heights cannot have two small ratios. Finite exceptional labels can be passed since such gaps have bounded duration on this clock.
* Actual wave beginnings alternate between two and three ones. No two identical full $1^k0$ cells concatenate from such a beginning. The Phase 5.10 long-cell constraint is vacuous here. For a late marked start $L=(2i+1)\log11$, the first $j$ runs cost at most $3j=O_c(\log i)$, strictly less than the next marked gap $7\cdot2^i$. Their full sum is $O_c(\log(3N)\log\log(3N))$. Other fixed pools give only finite additions or omit the marked sequence. These are Phase 5.11's projected separation and interval conclusions. No intermediate integer heights have been assigned.

For the period the odd offsets are $0,1,3,4,5$. Their affine contributions sum to $R=81+54+72+48+32=287$. Let $D=128-243=-115$. Then $128x'=243x+287$ implies $128(Dx'-287)=243(Dx-287)$. Iterating yields
$$128^m(Dx_{7m}-287)=243^m(Dn-287).$$
Coprimality forces $128^m\mid Dn-287$ for every repeated prefix. For fixed positive $n$ the integer $-115n-287$ is strictly negative. It cannot be divisible by all these powers. This excludes the bare infinite parity clock itself. Every finite word having some positive realizer is fully consistent with this argument. The example gives no counterexample on a positive trajectory.

## 7. Which lower bounds would contradict the estimates?

Write $\ell=\log(3N)$. On divergence every prefix is distinct by determinism. For each fixed $S$ the new theorem gives
$$0\le F\ell/(N\log\ell)\ll_{S,n}1/\log\ell\longrightarrow0,\qquad F\ell/N=O_{S,n}(1).$$
The second formula gives no zero limit at the new normalization. For example the numerical sequences $F=2\lfloor N/(2\ell)\rfloor$, $H=\lfloor N/\ell^2\rfloor$ at large $N$ satisfy both orders and $F\ge2H$, with $F\ell/N\to1$. This is a counterexample to an inference from orders of growth alone. The actual-orbit little-$o$ question is not decided by this proof.

| Hypothetical conclusion on unbounded horizons of one orbit, for one fixed pool | Implication |
|---|---|
| $H\ell^2/N$ unbounded, or $F\ell/N$ unbounded | Contradicts its respective finite upper bound. An unbounded nonnegative sequence has a subsequence tending to infinity. |
| Positive limsup of the original $F\ell/(N\log\ell)$ | Contradicts its zero limit. |
| $H\ge dN/\ell^{1-\epsilon}$ infinitely often for fixed $d>0,\epsilon>0$ | Already contradicts the count estimate. |
| Infinitely many hits, or bounded positive limsup of the new weight ratio | Compatible with the stated orders. A separately known lower constant exceeding a valid upper constant would of course suffice. |

A pool may be chosen after fixing $n$ and before passing to unbounded horizons. Changing $S$ with $N$ loses the fixed implied constant. In the proposed moment test, write $M_N$ for total full weight on the candidate set. Ineligible waves alone contribute at least their weight to the normalized outside-factor sum. The hypothesized bound $(1-\delta)M_N$ therefore leaves eligible weight at least $\delta M_N$ on the same horizons. If $M_N\ell/N\to\infty$, this contradicts the weight estimate. Such a forced recurrence on every divergent orbit would exclude divergence, and would hold vacuously in its absence. An eventually periodic orbit fails the all-prefix distinctness hypothesis. The argument does not exclude nontrivial cycles.

## 8. Sources and priority

* Yu, Theorem 1, pp. 337–339, supplies an effective single-value valuation bound. Theorem G in Bugeaud's exposition is a separate simplified formulation attributed there to Yu (2007), p. 190. Its dependence on the product of heights and the log of an exponent bound agrees with §2. The primary 1999 theorem suffices without the 2007 original. [Yu (1999)](https://doi.org/10.4064/aa-89-4-337-378) · [Bugeaud, §2](https://www.birs.ca/workshops/2012/12ss131/files/bugeaud_LFL.pdf#page=6)
* Bugeaud–Evertse–Győry, Theorem 2.1(i), applies to a squarefree integer polynomial of degree at least two at nonzero polynomial values, with exponent $1/\deg f+\epsilon$ and an ineffective constant. In Phase 5.4 take $f(X)=X(X+1)$ and the nonempty set $S\cup\{2\}$. The prime part contains $u2^k$. This gives the earlier qualitative inequality. It is not the source of the effective constant here. The two-author Bugeaud–Evertse paper in Phase 5.12 concerns fixed linear recurrences, a separate setting. [Polynomial theorem](https://irma.math.unistra.fr/~bugeaud/travaux/BuEvGy-AAdef.pdf) · [Linear recurrence paper](https://arxiv.org/abs/1611.00485)
* I recovered Yang's deposited TeX. Theorem 1.2 bounds visits to cosets on a simple segment of odd states using the summed division cost. Theorem 6.1 bounds counts with outside part at most $N^{1/2-\epsilon}$ on divergence and gives a density-one escape statement. Theorem 6.2 concerns complete support in a suitably small pool chosen after observation. This agrees with the distinctions in Phases 5.4–5.5. The November manuscript's Theorem 1 bounds the count using actual edge cost $V$, and its Corollary 4 treats time-dependent cofactor thresholds. These are genuine precedents for return counting. Weighting selected unshifted starts by subsequent full wave lengths requires an additional argument. [Yang, deposited source](https://zenodo.org/api/records/22554650/files/main.tex/content) · [November manuscript](https://rstation.ai/problems/collatz/papers/138)
* Verger-Gaugry, Theorem 1.2, supplies wave heights, infinitely many waves under divergence and prime infinitude for the collection generated by waves under bounded heights. That collection includes shifted or subsequent values. It gives no frequently revisited finite pool for the unshifted starts. [Theorem 1.2](https://doi.org/10.66833/UDT-2026-0001)

Relative to Phase 5.4, the count bound follows by dividing the colored budget above the original height cutoff. The intermediate cofactor count supplies the improvement to the full-weight estimate. The anchor criterion is affine transport and elementary congruence compatibility. These comparisons establish the scope of the contribution within the repository. No exhaustive bibliographic priority judgment or independent certification of every theorem of the cited preprints is intended.

## 9. Independent computation and comparison

I wrote a temporary standard-library Python verifier outside the checkout. It used direct shortcut iteration, constructed words by binary residues, and calculated local remainders by an odd-offset sum. It imported no project code. Eligibility decisions for nonsmooth small inputs compared rational bounds on $(\log b)^2$ and $\log\mu$ obtained by bracketing correctly rounded decimal logarithms with adjacent decimal values. Every tested comparison separated. All divisibilities and residue calculations used integers.

| Independent check | Result |
|---|---|
| Positive sources 1–400, at most 120 inputs, stopping the observed prefix before a repeat. Pools empty, $\{2\}$, $\{3,5,11\}$, $\{2,3,5,11\}$. | 55,596 pool/horizon cases. Checked clipped coverage and full overhang. 1,302 cases included an eligible first-position start and 526 an eligible last-position start. |
| Closed remainder versus actual endpoint transport and common divisor | 4,830 wave-start pairs passed. |
| At least three marks, first/middle/last chosen, primes 5, 7, 11, every depth vector in $\{0,1,2\}^3$, every maximizing pivot | 23,688 comparisons with direct divisibility. Included 26 true cases with a positive maximum-depth tie and 4,921 locally consistent tests rejected by the source residue. |
| All length-ten words, using $-3^{-Q}R\bmod 2^{10}$ and direct iteration | All 1,024 words recovered. |
| All odd $u<160$, depths 2 through 11, enumerate every $1\le b<2^k$ | All 800 cells had exactly the predicted relaxed residue. In 432 cells the candidate had strictly greater valuation than the tested depth. |
| Genuine intermediate exception | $n=95$, $N=60$, $S=\{19\}$, all 60 observed inputs distinct. At time zero $u=19,b=5,k=5$ satisfy $A<L<B$, eligibility, and $\sqrt L<k\log2$. Indeed $19\cdot5+1=96$. |
| Full intervals and clipping | From 19 with $S=\{11,19\}$, $c=0.49$, use the large-height rule from 19 upwards and one run below. The first six runs take 10 inputs. The wave at time 4 (value 11) takes two inputs. The full intervals $[0,10)$ and $[4,6)$ have total length 12 and clipped union length 5 at $N=5$. This exercises a permissible finite-height convention. |
| CRT and repeated clock | Among the 175 lifts $155+32t$, $0\le t<175$, exactly 155 satisfies the specified initial factor 5 and later factors 25 and 7 at time 3. Checked all 1–16 period lengths using $Dn\equiv287\pmod{128^m}$ and direct iteration. |

The author's program independently implements its checks with the repository parity and valuation routines. I inspected it after reconstruction and reran it: 675 cofactor cells, 20,124 source comparisons, 1,799 sparse horizons. It tests relaxed divisibility and clips the sparse mass at each horizon. The complete suite, run with `PYTHONPATH=src python -m unittest discover -s tests -v`, passed all 103 tests on the audited tree. The finite computations check indexing and arithmetic. The asymptotic verdict rests on §§2–4.

## 10. Findings and disposition

**CRITICAL: none. MAJOR: none.** No original proof needed replacement.

**MINOR — specify the normalization in §2, line 33 of the audited report.** The phrase “the original nonnegative normalized $F$ tends to zero” refers to the earlier prompt without displaying its denominator. Under the intended reading it is correct. Reading it as $F\log(3N)/N\to0$ would be an unjustified implication, as the numerical example in §7 shows. The minimal editorial improvement is to display both ratios as in §7. This is a clarity issue and does not block merging.

The revised §4, line 59, expressly limits its comparison to the numerical height–gap conclusion. The affine argument on line 63 independently rules out the infinite positive realization. **PR #15 is safe to merge at the pinned head.**
