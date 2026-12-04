# Phase 5.10 — Fixed-prime capture of aligned 111 blocks

## Assessment and conclusion

An interval can consist almost entirely of complete aligned 111 triples and still have vanishing captured fraction, uniformly over **every** positive integer realization of its prescribed word. The example has many separate long waves, all intervening even steps are exact, and the sources can be chosen independently of the prime pool. More generally, repeated equal-length waves separated by one even input can be removed from a candidate positive margin at the explicit time cost in §3. These are finite interval theorems. The fixed-source occupation problem remains open.

At inspection, main was `53f1c3e` with [Phase 5.4](phase5.4-report.md) and [Phase 5.5](phase5.5-report.md). [PR 10](https://github.com/Polik9000/Collatz-conjecture/pull/10) and [PR 11](https://github.com/Polik9000/Collatz-conjecture/pull/11) were merged on the open [PR 8](https://github.com/Polik9000/Collatz-conjecture/pull/8) branch, at `00b0e48` and `806e30c` respectively. The [roadmap and Phase 5.6–5.9 reports at the latter tree](https://github.com/Polik9000/Collatz-conjecture/tree/806e30c632e6283e87bf56cddca094ec0d7278b2/docs) determine the conventions here. The proof in §2 uses elementary integer arithmetic.

Let $x_0=n\ge1$ and iterate by halving an even input and sending an odd input to $(3x+1)/2$. A wave starts at time $t=0$ or after an even input and consists of $k\ge2$ successive odd inputs ending immediately before an even input. For $z=x_t$, the identity $x_{t+i}+1=3^i(z+1)/2^i$ through the even endpoint gives $k=v_2(z+1)$. Write $[z]_S=\prod_{p\in S}p^{v_p(z)}$, $b_S(z)=z/[z]_S$. Eligibility means $\log b_S(z)\le\sqrt{\log z}$ with natural logarithms. The predicate applies to the **wave start** even when the counted triple is far inside the wave. In particular $z=2^k u-1$ with $u$ odd, and the interior states $2^{k-i}3^i u-1$ share the same eligibility label. For a prescribed $k$, $u$ ranges over positive odd integers. For each odd prime the start runs through every residue modulo every power of that prime. Long length alone gives no mandatory odd divisor.

$W_N$ sums $\min(k,N-t)$ at eligible starts $t<N$. Among blocks at $0,3,\ldots,3J-3$, let $E_J$ count words other than 110, $A_J$ count all 111 words, and $I_{J,S}$ count the latter wholly inside eligible waves. Each 111 word belongs to exactly one actual wave. Phase 5.8 uses $y_j=x_{3j}+5$, with $8y_{j+1}=9y_j$ on 110. Its multiplicative-window theorem implies $E_J/\log(2+J)\to\infty$ for **every** fixed positive source. On divergence, Phase 5.9 bounds eligible starts $H_J=o(E_J)$ and gives $0\le W_{3J}-3I_{J,S}\le4H_J$. Since $E_J\le J$ and adding two inputs changes clipped weight by at most two, the two normalized limsups agree. Phase 5.4 D already gives zero for each fixed $n,S$ on divergence. A positive converse would therefore exclude divergent orbits; exclusion of nontrivial cycles is separate. The repository allows $S$ to depend on $n$. The requested common-pool version places $\exists S$ before $\forall n$. Either would contradict D if a divergent orbit existed. No pool below is allowed to grow with the horizon.

## 1. Two separate density requirements

Even raw 111 density requires extra information. The positive cycle from 1 has $E_J=J$ and $A_J=0$. Expanding exact finite prefixes can also have $E_J=J$, wave share approaching $2/3$, and $A_J=0$: take $(011)^m$ with alignment at its first zero. Every wave has two odd inputs up to the last observed run (which may continue); the map per block is $(9x+10)/8>x$. Every finite word is realizable by Phase 5.6's residue bijection. The infinite repetition would require $8^m\mid n+10$ for every $m$, impossible for positive $n$. More generally if $Q$ inputs among the first $3J$ are odd, $A_J\ge Q-2J$. The divergence bound $\liminf Q/(3J)\ge\log_3 2<2/3$ cannot make this estimate positive. Even a positive lower bound for $A_J/J$ needs an additional arithmetic argument to give one for $I_{J,S}/J$.

## 2. Uniform obstruction for repeated waves

**Theorem.** Fix a finite prime pool $S$. There is an effective $M(S)$ such that for every $k\ge2$, $m\ge M(S)$, every positive realization of $(1^k0)^m$ contains at most $|S\setminus\{2\}|$ eligible starts among its $m$ cell beginnings. At an interior occurrence we require the predecessor to be even so these beginnings are actual starts. The arithmetic bound on the cell values holds without that requirement.

Write $a=3^k$, $b=2^{k+1}$, $c=3^k-2^k$, $D=a-b>0$, and $z_i=x_{t+i(k+1)}$ for $0\le i\le m$ (the last is the output). The $k$ odd transitions and one halving give $bz_{i+1}=az_i+c$. Hence
$$
 b^i(Dz_i+c)=a^i(Dz_0+c),\qquad b^m\mid Dz_0+c.
$$
The divisibility uses $\gcd(a,b)=1$. All $z_i$ increase at cell boundaries. For $m\ge8$, $c<a<b^m/2$ and $D<a$, so
$$
 \log z_i\ge m(k+1)\log2-k\log3-\log2\ge km\log2/2>4.
$$
Here $k\ge2$. Every eligible $z_i$ must therefore satisfy $\log[z_i]_S\ge\log z_i-\sqrt{\log z_i}\ge km\log2/4$.

For $0\le i<j<m$, $l=j-i$, the exact return is
$$
 b^l z_j-a^l z_i=c\,(a^l-b^l)/D.
$$
The quotient is an integer. For $p\ge5$, both bases are units. Put $e=\operatorname{ord}_p(a/b)$, a divisor of $p-1$. If $e\nmid l$ the difference is a unit. Otherwise its valuation is $v_p(a^e-b^e)+v_p(l/e)$. Indeed for $u=1+p^h v$, $h\ge1$, $v$ a unit, the binomial expansion preserves depth under a power prime to $p$ and adds exactly one under the $p$th power. This works for the unit ratio in the rationals localized at $p$. Also $a^e-b^e$ divides $a^{p-1}-b^{p-1}$. Dropping the nonnegative denominator valuation gives
$$
 \min(v_p(z_i),v_p(z_j))\log p
 \le \log c+\log(a^{p-1}-b^{p-1})+\log m
 \le pk\log3+\log m .
$$
This includes primes dividing $D$ or $c$, without inversion of either. The starts are odd. After the first odd step no state is divisible by 3 (halving preserves units and an odd step gives 2 modulo 3), so only $z_0$ can carry 3.

For each $p\in S$, $p\ge5$, discard one index of maximum valuation, breaking ties arbitrarily. If $3\in S$, also discard index zero. Every remaining index obeys
$$
 \log[z_i]_S\le k\log3\sum_{p\in S,\,p\ge5}p+s\log m,
 \quad s=|\{p\in S:p\ge5\}|.
$$
An explicit choice is the first integer $M\ge8$ with
$$
 (\log3)\sum_{p\ge5,\,p\in S}p+(s/2)\log M<M\log2/4.
$$
It exists and the inequality persists for $m\ge M$ because $1/m$ and $(\log m)/m$ decrease there. Using $k\ge2$ gives strict incompatibility with eligibility. This proves the theorem, uniformly in the source, the wave length, and the location. The exceptional indices may depend on all three. No bound of zero on their number is asserted.

**Exact realizers.** Since $D$ is odd, $Dz+c\equiv0\pmod{b^m}$ selects a unique residue, represented in $[1,b^m]$. This is precisely the source class: the finite parity bijection supplies a realizer, all realizers satisfy the congruence, and each word occupies one class modulo $2^{m(k+1)}=b^m$. Thus the theorem applies to the canonical realizer as well as every lift. For fixed $k$ the repeated infinite word would force $Dz+c=0$, with negative rational solution. For varying $k,m$ the displayed lower bound already excludes a common positive source at time zero as $m\to\infty$.

## 3. Consequences on the aligned clock

Set $k=3r+2$, $r\ge0$, and begin at zero. Each cell has $r$ aligned 111 triples and one 110 triple. For $J=m(r+1)$ there are exactly $m$ complete waves of length $k$, and
$$
 E_J=A_J=mr,\qquad I_{J,S}=rH_J,\qquad W_{3J}=kH_J.
$$
Thus $W_{3J}-3I_{J,S}=2H_J$. If $m\ge M(S)$ then $I_{J,S}/J\le |S\setminus\{2\}|/m$. Taking, for example, $r=m\to\infty$ and the canonical realizers produces a single family independent of $S$. Its raw density tends to one, its defect count is asymptotic to $J$, its total wave share tends to one, and its captured density tends to zero for each fixed pool. For fixed $r\ge1$ and $m\to\infty$ it instead has a fixed positive raw density and bounded captured triple count. For $r=0$ every cell is good. These finite realizations satisfy every exact transition in their respective intervals. Fixed-source asymptotic theorems have source-dependent thresholds and cannot simply be applied across this family.

**Localization on any one orbit.** Put $s'=|S\setminus\{2\}|$ and fix $M\ge M(S)$. In $[0,3J)$ select any pairwise disjoint complete intervals of the displayed word type, each with an actual wave at its beginning, at least $M$ cells, and its own common length $k\ge2$. No alignment of these intervals is required. The total number of eligible complete aligned triples inside their union is at most $s'J/M$: one interval contributes at most $s' k/3$ such triples against $m(k+1)$ elapsed inputs. Sum using disjointness. A 111 triple cannot straddle an interval edge since the last input is even and the first input has an even predecessor or is at zero. Thus if $I_{J,S}\ge\delta J$, at least $(\delta-s'/M)J$ eligible triples must lie outside the selected intervals. In particular one may fix $M>2s'/\delta$ as well as $M\ge M(S)$ before choosing horizons. Short runs of equal lengths, unequal lengths, longer even gaps, and partially observed intervals all remain in the complement. This bound applies also when no intervals qualify.

## 4. Remaining proof attempt and adversarial checks

A candidate positive proof needs two estimates on the **same** horizons. For a fixed integer cutoff $B\ge2$ use $S_B=\{p:p\le B\}$, which can contain any proposed finite witness by monotonicity. Let $U_J$ be aligned 111 triples outside a selected union as in §3, and let $z(u)$ denote the unique wave start of triple $u$. A sufficient lemma would give a single $B$ and constants $\alpha,\epsilon>0$ with arbitrarily large $J$ on each divergent orbit such that
$$
 |U_J|\ge\alpha J,\qquad
 \sum_{u\in U_J}\sum_{p>B}
 \frac{v_p(z(u))\log p}{\sqrt{\log z(u)}}\le (1-\epsilon)|U_J|.
$$
For the common-pool target $B$ must work across all these sources; the horizons and positive margins may depend on the source. The inner sum is exactly the normalized log outside cofactor. Every ineligible triple contributes strictly more than one, and all terms are nonnegative. Subtraction gives $I_{J,S_B}\ge\epsilon\alpha J$. This is a sufficient moment estimate; a few very large summands could prevent it even if some positive fraction were captured. The localization estimate is an upper bound and does not prove either hypothesis.

The most promising place to test this lemma is at *varying* odd and even run lengths. Between two successive maximal odd runs of lengths $h,h'$ (including singletons), with $g\ge1$ intervening even inputs, the exact junction is
$$
 2^{h+g}z'=3^h(z+1)-2^h,\qquad v_2(z'+1)=h'.
$$
Products of these maps must give $2^t x_t=3^{Q_t}n+R_t$ with the **same ordinary integer** $n$ at every time. This retains a constraint lost by choosing a new source via CRT in each interval. The equal-length, $g=1$ case has just been quantitatively excluded as the source of a margin. For varying lengths the additive remainder changes at each junction, and the fixed difference of powers used in §2 disappears. We have no upper bound for the displayed weighted sum of outside prime powers on any divergent source. A useful next test is whether the fixed numerator constraint bounds this sum on a positive share of triples near changes in run length or gap size. No positive raw share of that region is currently known.

The avoidance contrapositive offers no independent contradiction from Phase 5.9: since the ratios are nonnegative, zero upper density for every fixed pool is already a consequence of D on divergence. Choosing $B$ after seeing $J$ can capture every observed start by taking its prime divisors. Increasing $B$ only after taking a fixed-pool limit is a different operation. A defect lower bound, even $E_J=J$, cannot supply the missing estimate. The finite family in §3 excludes any source-uniform inference from a large raw proportion and equal-wave junction arithmetic alone. It leaves open arguments using the entire infinite orbit and its fixed positive source. No case of the Collatz conjecture concerning divergence or nontrivial cycles is decided here.

## Reproduction

Run `python3 results/phase5.10/verify.py` and `PYTHONPATH=src python3 -m unittest discover -s tests` from the repository root. The verifier iterates the original branches, compares complete aligned triple counts and clipped weights to wave-by-wave counts, and checks divisibility and collision valuations. Arbitrary eligibility masks exercise the combinatorial identities without numerical logarithms; prime parts and the conservative sufficient threshold are checked with integers. The uniform estimates above follow from the proof.
