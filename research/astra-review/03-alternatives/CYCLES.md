# C1. A uniform separation bound for cyclic shortcut words

**Claim type.** The alignment inequality is elementary. Its numerical corollaries use the explicit inputs below. They concern necessary conditions on a hypothetical cycle. They do not increase the repository's bound on the number of local minima.

## 1. Target and conventions

Let $x_i$ be a positive cycle of least period $n>1$ of the shortcut map $T$, indexed modulo $n$. Let $w_i=x_i\bmod 2$, $u=\sum w_i$, $\alpha=\log_2 3$, $M=\min x_i$ and

$$
\Delta=n\ln 2-u\ln 3
=\sum_{i:w_i=1}\ln(1+1/(3x_i))>0.
$$

This follows by multiplying the $n$ step ratios. Distinct indices have distinct values by minimality. Our first target is a lower bound tending to infinity on $s(h)=\#\{i:w_i\ne w_{i+h}\}$ simultaneously for **every** $0<h<n$, with no condition on $n/\gcd(h,n)$.

We prove more. Compare two traversals of the same lap, starting at any two indices. An alignment is a walk in pairs of indices with increments $(1,1),(1,0),(0,1)$, total increment $(n,n)$, and **no vertex with equal indices modulo $n$**, including both ends. Charge one for each single-coordinate advance and one for each double advance with unequal input bits. Write $e$ for the charge and $L$ for the number of columns. A fixed nonzero shift has $L=n$ and $e=s(h)$. Ordinary unrestricted edit distance is unsuitable, since deleting and reinserting a short prefix can synchronize a word with its rotation for free on almost the entire lap.

## 2. Elementary inequality

Put $G_e(a)=1+a+\cdots+a^e$. Then

$$
n+1\le L+1\le (B+1)G_e(\alpha),\qquad
B=\log_2(M+1)+\alpha e/4+\Delta/(2\ln 2). \tag{1}
$$

**Proof.** Track $D=\log_2(y/x)$ around the closed walk of actual compared states $x,y$. The binary-log increment of one advancing coordinate has main term $-1$ or $\alpha-1$ and a nonnegative correction. The difference of main terms has absolute value zero on an uncharged column, at most $\alpha$ otherwise, including gaps. Each traversal spends total correction $\Delta/\ln 2$. Thus the total variation of $D$ is at most $\alpha e+2\Delta/\ln 2$.

At a vertex with $x=M$ we have $D=A\ge0$. At one with $y=M$ we have $D=-C\le0$. Both vertices exist since neither traversal skips a state. Both connecting arcs in the closed walk cost at least $A+C$ in variation. So $\min(A,C)\le\alpha e/4+\Delta/(2\ln 2)$. Cut the walk at the better vertex. The initial maximum plus one is at most $(M+1)2^{\min(A,C)}$.

After $t$ columns the maximum plus one is at most $2^B(3/2)^t$, since $T(x)+1\le(3/2)(x+1)$, also valid for an idle coordinate. For any run of $r$ uncharged columns beginning there, both coordinates use the same branches. Their terminal difference equals $3^k(x-y)/2^r$ for some $k$. Integrality and $x\ne y$ give $2^r\le|x-y|<2^B(3/2)^t$. This works for $r=0$ too. Consequently

$$
t+r+1\le\alpha t+B+1.
$$

There are $e+1$ runs after cutting, allowing empty ones, with a single charged step after every run except the last. Add one fictitious terminal step. Iterating from $t=0$ proves (1). In particular no assumption about the lengths, orientation or spacing of the gaps was needed. $\square$

The same argument works on primitive positive rational cycles with common odd denominator $q$ by using their integer numerators $z$. The odd step is $(3z+q)/2$, the shift is $z+q$, and the numerator version of $B$ has $\log_2(\min z+q)$ in place of $\log_2(M+1)$. The correction total remains $\Delta/\ln 2$ in base two. We apply the following numerical conclusions **only** to positive integers.

## 3. Numerical corollaries and dependency ledger

For a nontrivial positive cycle (excluding $1,2$), the following bounds hold with the indicated published inputs.

| Shortcut length | No-diagonal alignment charge | Fixed-shift Hamming distance |
| --- | ---: | ---: |
| Any, using Bařina and Hercher as well as (2) | at least 45 | at least 46 |
| $n\ge 2^{42}$, using (2) | at least 47 | at least 48 |
| $n\ge 2^{100}$, using (2) | at least 133 | at least 134 |

[Bařina, 2025, §6](https://doi.org/10.1007/s11227-025-07337-0) reports convergence below $2^{71}$. Hence $M\ge2^{71}$ and the cutoff $1536\cdot2^{60}$ of [Hercher, Corollary 29](https://arxiv.org/pdf/2201.00406) is covered. The latter uses a computer calculation and gives $u>137500000000$. The even and odd counts there use the shortcut convention. Thus $n>\alpha u>217932000000$. We did not rerun these external computations.

The other input is [Lagarias, Lemma 2.2(1), equation (2.4)](https://arxiv.org/pdf/math/0512006), based on Simons–de Weger and Rhin. Applied to $\log_3 2-u/n$ it gives

$$
\Delta\ge(\ln 3)n^{-13.3}/1200. \tag{2}
$$

Since $\Delta\le u/(3M)$, we have $M<400n^{14.3}$. Also $\Delta\le(1+\ln n)/3$ by the distinct positive integer bound on the harmonic sum. Hence in (1) we may replace $B$ by $10+15\log_2 n+\alpha e/4$. For each fixed $e$, the resulting right hand side divided by $n$ decreases for $n\ge2^{42}$ by differentiation. With $a=317/200>\alpha$, exact substitution at $2^{42}$ for $e=46$ and at $2^{100}$ for $e=132$ gives ratios below one. This excludes every smaller cost as well. In general (1) gives

$$
e\ \ge\ \log_\alpha n-\log_\alpha\log_2 n-O(1)
$$

uniformly over alignments. Indeed if $e\le\log_\alpha n$, the prefactor is $O(\log n)$, and otherwise the assertion is immediate.

For the remaining range $n<2^{42}$, use the neighbors

$$
\frac{1193652440098}{753110839881}<\alpha<
\frac{6186238995107}{3903082244717}.
$$

Their cross determinant is one and their denominators sum to more than $2^{42}$. Any strict intermediate fraction has denominator at least that sum, by expressing its numerator-denominator vector in the unimodular basis with positive integer coefficients. Thus $n/u$ is at least the upper fraction, which exceeds $\alpha$ by more than $2^{-83}$. Hence $\Delta/u>2^{-83}\ln 2$ and $M<2^{83}$. We also have $\Delta<1$ by Bařina and $n<2^{42}$. Use $B\le85+ae/4$ at $e=44$. The right side in (1) is then less than $177348960466$, below the required length. Finally, a fixed rotation preserves total weight, so its Hamming distance is even. This last rounding need not hold for a gapped comparison.

## 4. Falsification tests and scope

[cycles.py](cycles.py) encloses $\ln 2,\ln 3$ by 60 terms of the positive atanh series and a rational geometric tail. It checks all substitutions with exact fractions. It separately generates every primitive binary word of lengths 2 through 12 with positive rational cycle, counting rotations separately. At lengths through 6 it enumerates all gapped walks with the first index starting at zero. The test checks the pivot inequality to the fourth power, branch parity, noncollision and every agreement-run inequality. Among 6,315 words only the two rotations of the trivial cycle had denominator one. The 63,382 shifts and 806,784 gapped paths include 379,260 gapped paths of odd cost. Thus it would be unsafe to infer the extra unit of cost from equal total weights for all alignments.

[Wren, paper 218 v3, Theorem 1 and Corollary 3](https://rstation.ai/problems/collatz/papers/218/v3) gives a rational-denominator analysis for shift order at least $s+1$, with the stated integer bounds $\min(24,n/\gcd(h,n))$ and, above $2^{100}$, $\min(110,n/\gcd(h,n))$. Equation (1) uses a different two-minima argument. The new comparison here is uniform on the **shortcut** clock, including order two. It does not subsume Wren's rational-denominator conclusions. For $h=1$, $s=2m$ for $m$ local minima, and the project's [5.43](../../../docs/phase5.43-report.md) is much stronger under its verification hypothesis. A mismatch of unbounded Syracuse valuations can move many binary positions. This is **not** a solution of [Armstrong's odd-clock question](https://github.com/stgoa/collatz/blob/07a0b5f833b023ce847e7eae05e54e1b0eabada7/areas/cycles/questions/rotation-distance-growth.md).

## 5. Half-turn and the order of the rotation

**Half-turn.** If $n$ is even and $h=n/2$, the mismatch indicator repeats after half a lap. Starting at the pivot of (1), the first $n/2$ columns have exactly $k=s/2$ errors. Applying the same run bound just there gives

$$
n/2+1\le \big(\log_2(M+1)+\alpha k/2+\Delta/(2\ln 2)+1\big)G_k(\alpha).
$$

The same substitutions now exclude $k\le42$ below $2^{42}$, $k\le45$ above or at $2^{42}$ and $k\le130$ above or at $2^{100}$. Thus the full distances are at least **86**, **92**, **262** respectively, with 86 the global bound using all three published inputs. The checker verifies the exact inequalities and the duplication on 4,326 small rational half-turns. It does not assume $k$ even.

**Order theorem.** Along any sequence of hypothetical primitive positive cycles with $n\to\infty$ and shifts $h$ of order $r=n/\gcd(h,n)$,

1. for every fixed $r\ge2$,
   $s(h)\ge r\log_\alpha n-r\log_\alpha\log_2 n-O_r(1)$,
2. if $r\to\infty$, then $s(h)/\log n\to\infty$,
3. in particular, uniformly in nonzero shifts, $s(h)\ge(2-o(1))\log_\alpha n$.

Items 2 and 3 use the Subspace Theorem through [C2, equation (5)](PIECES.md). Item 1 follows from (2) and the elementary argument below.

**Proof.** Rotate the cycle so $x_0=M$. For this fixed shift the sequence $D_i=\log_2(x_{i+h}/x_i)$ has mean zero and variation at most $\alpha s+2\Delta/\ln 2$ as above. Its range is at most half that variation by going from minimum to maximum and back. Thus $|D_i|\le\alpha s/2+\Delta/\ln 2$ throughout. For each fixed $j$, if $s=O(\log n)$, then

$$
\log_2(x_{jh}+1)\le\log_2(M+1)+j(\alpha s/2+\Delta/\ln 2)=O_j(\log n).
$$

This also controls the paired value $x_{(j+1)h}$. For fixed order $r$ one may assume $s\le r\log_\alpha n$, since otherwise the claim already holds. The $r$ cuts at $jh\bmod n$ are spaced by $n/r$ in ordinary cyclic order. Beginning at each cut the run argument of (1) on an interval of length $l$ with $v$ mismatches gives $l+1\le O_r(\log n)G_v(\alpha)$. At $l=n/r$ this yields $v\ge\log_\alpha n-\log_\alpha\log_2 n-O_r(1)$. Sum over the disjoint intervals.

For growing order, suppose instead $s\le C\log_\alpha n$ along a subsequence. Fix an integer $J>C+1$. The first $J$ cuts at $jh$, $0\le j<J$, are distinct eventually. Their mutual circular distances are all $n^{1-o(1)}$. Indeed any shorter distance $\ell\le n^{1-\epsilon}$ along a further subsequence is the unsigned residue of $dh$ for some $1\le d<J$. Translation invariance and the Hamming triangle inequality give $s(\ell)=s(dh)\le d\,s(h)=O_J(\log n)$. This contradicts (5) at the cycle minimum with $N=n$. Sorting the cuts now gives $J$ disjoint arcs of lengths at least $n^{1-o(1)}$. The same run argument at each cut gives at least $(1-o(1))\log_\alpha n$ mismatches per arc, contradicting $J>C+1$. Finally, any sequence violating item 3 has a subsequence of constant order or of order tending to infinity. Both are excluded. $\square$

The order theorem for $s(h)$ does not transfer to gapped comparisons without further work. In particular it uses translation invariance and the fixed displacement. The quantitative all-order bounds in §3 do not require the ineffective argument.

## 6. A transfer to valuation words

List the $u$ odd states in cyclic order, and let $a_i=v_2(3x+1)$ at odd state $i$. The corresponding binary block is $10^{a_i-1}$, so $\sum a_i=n$. For any $0<h<u$, set

$$
W(h)=\sum_{i\bmod u}|a_i-a_{i+h}|.
$$

**Corollary.** All fixed-shift lower bounds of §§3 and 5 hold for $W(h)$, with order $u/\gcd(h,u)$ and length parameter still $n$. In particular $W(h)\ge46$, and $W(u/2)\ge86$ for even $u$ with the inputs of §3. These statements control the total absolute difference. The unweighted count of changed exponents remains open.

**Alignment.** Compare block $i$ to $i+h$. Advance both for the shorter length, then advance only the longer until its next odd state. The common columns match. Distinct blocks occupy disjoint sets of input indices. While one traversal waits at its next odd state the other continues on even states. The two next odd states are distinct. Thus the alignment never touches the diagonal and costs exactly $W(h)$, which is even by equality of the two totals. For a half-turn, the second half of the alignment is the first with the two roles interchanged. Each half from any cyclic cut has the same cost and at least $n/2$ columns. This proves the numerical transfers.

**Order argument.** Among the vertices at paired block boundaries the log ratios again have mean zero. The same variation bound on the full walk thus bounds their absolute values. Start the odd list at the minimum, which is odd since an even input decreases. If $W(h)=O(\log n)$, the first $J$ multiples of $h$ again have both heights polynomially bounded for each fixed $J$. An arc spanning $l$ odd indices uses at least $l$ columns. Also $n\le2u$, since the odd shortcut ratio is at most 2 and the even ratio is $1/2$. This gives the fixed-order proof with $l=u/r\ge n/(2r)$.

For the growing-order proof we need to rule out $1\le h\le n^{1-\epsilon}$ with $W(h)=O(\log n)$. The physical lengths $b_i=\sum_{j=0}^{h-1}a_{i+j}$ have mean $hn/u$ and total variation $W(h)$. Hence $b_i\le2h+W(h)/2$. Consecutive matching block pairs on the odd clock give a binary piece of period at most this bound. Indeed each whole concatenation of matching first-side blocks is a prefix of repetitions of its first $h$ blocks, or a prefix of a single such block group if shorter. Split every exceptional first-side block into a one and a possibly empty run of zeros. The entire binary lap is now partitioned into at most $3W(h)+1$ periodic pieces with maximum period $O(n^{1-\epsilon}+\log n)$.

For clarity take $0<\epsilon<1$. Use disjoint doubling windows $[j,2j)$ starting at $\lceil n^{1-\epsilon/2}\rceil$ and ending by $n$. There are $\Omega_\epsilon(\log n)$ windows. The sum of their piece counts is $O(\log n)$ because cutting adds at most one piece per new boundary. Some window has bounded piece count, all its periods are $o(j)$, and its initial log height is at most $(\alpha-1)j+O(\log n)$ from the cycle minimum. This violates (3) of [C2](PIECES.md). Now use $W(dh)\le dW(h)$ by the triangle inequality and repeat the growing-order argument of §5 on the odd indices. This proves the transfer.

**Next test.** Replace the absolute differences by truncated differences $\min(|a_i-a_{i+h}|,K)$ for a fixed $K$. A growing lower bound would force the unweighted rotation distance to grow. The missing step is to stop a small number of extremely large exponents from accounting for all of $W$. The present proof does not accomplish this.
