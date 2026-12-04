# Independent referee audit of Phase 5.10

**A. PROVED — the complete argument is valid as written.** For each finite prime pool $S$, the stated effective $M(S)$ works for every $k\ge2$, every $m\ge M(S)$, and every positive realization. The count concerns the $m$ cell beginnings. At an interior occurrence the initial even-predecessor condition makes the first beginning an actual wave start. The density and localization conclusions have the stated scope. No correction is required at any location below.

## Audited revisions

Line numbers refer to the [report at the audited head](https://github.com/Polik9000/Collatz-conjecture/blob/a14edb7278f87cea8e604489e17446ac6f057c36/docs/phase5.10-report.md). [PR #12](https://github.com/Polik9000/Collatz-conjecture/pull/12) was open from that commit onto main at 53f1c3e7cb80669b12cf3a42fd4606626cb96b6c. Its four-file diff contains the report, roadmap entry, standalone verifier and three regression tests. Main contains Phases 5.4–5.5. [PR #8](https://github.com/Polik9000/Collatz-conjecture/pull/8) was open at 806e30c632e6283e87bf56cddca094ec0d7278b2. [PR #10](https://github.com/Polik9000/Collatz-conjecture/pull/10) and [PR #11](https://github.com/Polik9000/Collatz-conjecture/pull/11) were merged into its branch as 00b0e48d2ca77a8235c2bec386ca6ca904dd6982 and 806e30c632e6283e87bf56cddca094ec0d7278b2 respectively. I checked the definitions and cited conclusions against the [combined Phase 5.4–5.9 reports](https://github.com/Polik9000/Collatz-conjecture/tree/806e30c632e6283e87bf56cddca094ec0d7278b2/docs). The repeated-wave proof below is independent of their Diophantine estimates.

## Cell dynamics and height (§2, lines 19–29)

An odd step multiplies $x+1$ by $3/2$. Exactly $k$ successive odd inputs followed by an even input are equivalent to $v_2(z+1)=k$. Halving the even endpoint gives $2^{k+1}z'=3^k(z+1)-2^k$. Thus $a=3^k$, $b=2^{k+1}$, $c=a-2^k$, and $D=a-b>0$ since $(3/2)^k>2$. With $Y=Dz+c$, the recurrence is $bY'=aY$. Consequently $b^iY_i=a^iY_0$ up to and including output $i=m$. Coprimality gives $b^m\mid Y_0$. Positivity gives $Y_0\ge b^m$, and $b(z'-z)=Dz+c>0$.

For $m\ge8$, $c<a<2^{2k}<b^m/2$ and $0<D<a$. Hence each start exceeds $b^m/(2a)$. Its log exceeds $km\log 2/2$: after subtraction the available margin is $k((m/2)\log2-\log3)+(m-1)\log2>0$. This lower bound exceeds 4 already at $k=2,m=8$. Writing $L=\log z$, eligibility means $\log[z]_S\ge L-\sqrt L\ge L/2$. Thus an eligible start needs at least $km\log2/4$ of log prime part.

## Pairwise valuation (§2, lines 31–41)

Take $l=j-i>0$, $j<m$. Telescoping the affine recurrence gives
$$
R=b^l z_j-a^l z_i=c\sum_{t=0}^{l-1}a^{l-1-t}b^t=c(a^l-b^l)/D>0.
$$
For $p\ge5$, both bases are units, and $d=\min(v_p(z_i),v_p(z_j))\le v_p(R)$. Write $e=\operatorname{ord}_{\mathbb F_p^\times}(a/b)$, so $e\mid p-1$. The exact expression is
$$
v_p(R)=v_p(c)-v_p(D)+
\begin{cases}
0,& e\nmid l,\\
v_p(a^e-b^e)+v_p(l/e),& e\mid l.
\end{cases}
$$

* If $e\nmid l$, it is $a^l-b^l$ that is a unit. Here $p\nmid D$; a factor of $c$ still contributes to $R$.
* If $e\mid l$, write $(a/b)^e=1+p^h u$ with $u$ a unit in the rationals localized at $p$. Then $h=v_p(a^e-b^e)$ because $b$ is a unit. In the binomial expansion a power prime to $p$ has a unique term of least positive depth $h$ after subtracting one. For power $p$ the linear term has depth $h+1$, every intermediate term has depth at least $2h+1$, and the final term has depth $ph>h+1$. Iteration gives the displayed formula.
* If $p\mid D$, then $e=1$, and the denominator cancels $v_p(a-b)$ exactly. In fact $c-D=2^k$ implies $p\nmid c$ in this case. If $p\mid c$, the factor $v_p(c)$ is retained. The only primes dividing either base are 2 and 3, dealt with separately below.

Because $(p-1)/e$ is a positive integer, factoring a difference of powers proves $a^e-b^e\mid a^{p-1}-b^{p-1}$. Both differences are positive. Omitting $-v_p(D)$ increases the upper bound. In either order case we obtain
$$
p^d\le c(a^{p-1}-b^{p-1})\,m < a^p m .
$$
Here $p^{v_p(c)}\le c$, and in the divisible case $p^{v_p(l/e)}\le l/e<m$. Taking logs yields the claimed $pk\log3+\log m$. This derivation permits arbitrarily large individual valuations and ties.

## Exceptional indices and threshold (§2, lines 41–52)

At every start $v_2(z_i)=0$. Every odd transition has output 2 modulo 3, and halving thereafter preserves nondivisibility by 3. Thus only index zero could carry 3. For each distinct $p\in S$ with $p\ge5$, choose a maximum-valuation index. At every other index the smaller valuation in the pair with this chosen index is its own, including in a tie. Take the union of the chosen indices and, if $3\in S$, index zero. Its cardinality is at most $|S\setminus\{2\}|$. Repeated entries in a representation of a set count once. Coincident maxima can reduce this cardinality.

Write $P=S\cap[5,\infty)$ and $s=|P|$. Outside the union, the log prime part is at most $k\log3\sum_{p\in P}p+s\log m$. The first $M\ge8$ with $3^{4\sum_{p\in P}p} M^{2s}<2^M$ can be found with integer arithmetic. After taking logs and dividing by $M$, both $1/M$ and $(\log M)/M$ decrease to zero on this range. The strict inequality therefore persists. Since $s/k\le s/2$, the upper bound is strictly below the eligibility requirement. For $S=\varnothing$ or $\{2\}$ no index is discarded and $M=8$ suffices. Adding only 3 to either pool discards at most index zero.

## Positive realizations (§2, line 54)

Independently, if the source for a suffix must be $y\bmod 2^h$, prepend a zero by taking $x=2y\bmod 2^{h+1}$, or a one by taking $x=(2y-1)3^{-1}\bmod 2^{h+1}$. Each prescription forces its own first parity and maps back to the required suffix class. Beginning with the empty word proves existence and uniqueness modulo $q=2^{m(k+1)}$ for the complete word. The necessary congruence $Dz+c=0\bmod q$ also has one class because $D$ is odd. The nonempty word class must equal it. The canonical source is $1+((-cD^{-1}-1)\bmod q)$, and adding any nonnegative multiple of $q$ preserves every prescribed input, including the final zero. The parity of output $z_m$ is free. Neither construction uses $S$. An infinite repetition at fixed $k$ would require the positive integer $Dz+c$ to be divisible by unbounded powers of two. Even for varying $k$, the height estimate precludes a common source at time zero as $m$ grows.

## Clocks, density and boundaries (§1 line 15, §3 lines 58–64)

The cycle starting at 1 alternates parity and has only singleton odd runs. The rotated word $(011)^m$ has no aligned 111, and the clipped odd wave inputs occupy $2m$ of $3m$ positions. Its map satisfies $8(x'+10)=9(x+10)$, so an infinite repetition cannot begin at a positive integer. With $A_J$ all-one triples, at most $2J+A_J$ inputs can be odd. The divergent-orbit lower bound $\log_3 2<2/3$ does not force raw 111 density by this inequality.

For $k=3r+2$ at zero, a cell consists of $r$ aligned 111 blocks followed by 110. Its even input both terminates the wave and completes the last triple. Thus $J=m(r+1)$, $E_J=A_J=mr$, $I_{J,S}=rH_J$, and $W_{3J}=kH_J$, with $H_J$ the eligible starts strictly before $3J$. The output at $3J$ contributes zero. Raw density is $r/(r+1)$, total wave fraction is $k/(k+1)$, and captured density is at most $r|S\setminus\{2\}|/[m(r+1)]$ past the threshold. This proves every limit claimed for $r=m$, the bounded captured count for fixed $r$, and the all-good case $r=0$.

For an unaligned selected interval, each eligible wave of $k$ odd inputs contains at most $\lfloor k/3\rfloor$ complete aligned triples. Write $s'=|S\setminus\{2\}|$. The interval's contribution is at most $s'k/3\le s'm(k+1)/(3M)$ since $m\ge M$. The denominator uses elapsed inputs, including the $m$ zeros. Disjoint intervals have total elapsed length at most $3J$. At a left edge any crossing triple would contain the even predecessor (or the edge is time zero). At a right edge it would contain the final even input. This also handles touching intervals and intervals ending at $3J$. Hence the outside count is at least $I_{J,S}-s'J/M$, including an empty selection. The estimate applies to complete intervals with at least $M$ cells.

## Dependencies and remaining claim (lines 9–15, 68–82)

Phase 5.8 counts all defects and gives superlogarithmic growth at each fixed source. Phase 5.9 gives separation for a fixed defect budget and, on divergence, $H_J=o(E_J)$. Between two starts the budget of complete intervening defects need not be bounded uniformly in $k$ here. The proof in §2 instead uses the common cell return. On a divergent orbit the Phase 5.9 bound $0\le W_{3J}-3I_{J,S}\le4H_J$ and $E_J\le J$ give an $o(J)$ error. Clipping adds at most one unit per extra input, so the normalized limsups agree also over unrestricted horizons. Phase 5.4 D bounds the full eligible mass on distinct prefixes of fixed $n$, hence the clipped share tends to zero on divergence for every fixed $S$.

The §4 moment condition would give at most $(1-\epsilon)|U_J|$ ineligible triples, since each has normalized outside logarithm greater than one and all summands are nonnegative. Every underlying start is at least 3. The junction identity follows by $h$ odd steps and $g$ halvings. Neither identity proves the moment hypothesis. Phase 5.5's target permits $\forall n\,\exists S$ over divergent sources, while the common-pool version asks for $\exists S\,\forall n$. The latter implies the former. Given D, either would exclude divergence, and absence of divergent orbits would make both conditions vacuous. The finite family establishes neither positive occupation assertion and decides nothing about nontrivial cycles.

## Independent finite challenges

I ran the submitted standalone verifier (105 prefixes, 12 threshold cases) and all three PR-specific tests. Separate temporary Python calculations used backward bit-by-bit inversion, forward shortcut iteration and exact integer comparisons, without importing that verifier.

* For $k\in\{2,3,4,5,6,8,11,14,20\}$ and $m\in\{1,2,7,8,13,26,41\}$, I compared the two canonical-source constructions and checked complete parities of 630 realizations. Besides lifts 0, 1 and 13, I chose 441 lifts forcing $p^6$ at a chosen start for primes 3 through 19 (index zero for 3). Adding $t b^m$ to the source shifts start $i$ by $ta^ib^{m-i}$, enabling this test.
* Across 1,031,130 index-pair/prime comparisons for primes 5 through 31, the valuation of the actual affine remainder agreed with the exact formula above and the common depth satisfied the integer collision bound. Cases include $11\mid D$ at $k=3$ and $5\mid c$ at $k=4$.
* The first thresholds for the pools empty, $\{2\}$, $\{3\}$, a duplicate-entry representation of $\{2,3\}$, $\{5\}$, $\{7,11\}$ and $\{2,3,5,7,11\}$ were respectively 8, 8, 8, 8, 43, 143 and 192. I checked persistence through $M+500$ and the stronger necessary test $[z]_S^2\ge z$ at $M,M+1$, for $k=2,5,12$ and two lifts.
* Direct scans at 847 aligned horizons checked crossing triples with adjacent complete intervals of differing or equal lengths and initial offsets 0, 1 and 2. These finite checks support the proof above.
