# Few changed Syracuse exponents before a meeting

**CONTINUE.** [5.32, section 3](../../../../docs/phase5.32-report.md) gives a separation exponent $j/(2^{h+1}-1)$ at fixed mutation count $h$. The following recovers the full clock to first order under an extra height condition. The statement concerns the source gap. It does not import an unverified inverse-density floor.

## Theorem M — proof with an explicit hypothesis

Use $U(x)=(3x+1)/2^{v_2(3x+1)}$ on positive odds. Write $X_i=U^i(y), Z_i=U^i(z)$, respective departing exponents $a_i,b_i$ and prefix totals $A_i,B_i$ starting at zero. Fix $h$. Consider any sequence of pairs and lengths $j\to\infty$ such that

* $X_i\ne Z_i$ throughout $0\le i\le j$,
* at most $h$ of the first $j$ exponents differ,
* $\max_{0\le i\le j}\log_2(X_i+1)=o(j)$.

Then $\log_2|z-y|\ge A_j-o(j)$. The second source can be arbitrarily high. Neither equality of the two totals nor a bound on the sizes of the replacements is required.

**Scope.** The equality $A_j=(\log_2 3)j+o(j)$ needs a negligible accumulated affine correction. For the statement as written with arbitrary pairs the precise conclusion is
$$\log_2|z-y|\ge A_j-o(j),\qquad A_j\ge (\log_2 3)j-o(j).$$
Equality in the second relation holds for a fixed escaping anchor. At $y=1$ the clock is $2j$. This distinction matters for finite controls.

**Proof.** $A_i=i\log_2 3+\log_2(y/X_i)+\sum_{t<i}\log_2(1+1/(3X_t))$. The sum is nonnegative, bounded by $i\log_2(4/3)$ and $o(j)$ at a fixed escaping anchor by Cesàro. Also each $a_i=o(j)$ uniformly. Suppose the first inequality fails with a fixed linear saving. Then $\log_2(z+1)=O(j)$ and $B_j=O(j)$ by the same identity and $Z_j\ge1$.

Select a subsequence where the number and normalized positions of the changes have limits. Truncate at the first changed position with limiting ratio 1, excluding that letter and later ones. If none, retain all $j$ letters. For retained length $l$ we have $j-l=o(j)$ and $A_j-A_l=o(j)$ by the clock identity on this suffix. All retained changes have $l-i\ge\kappa j$ for a fixed $\kappa>0$. Write $\Delta_i=Z_i-X_i$. Direct subtraction gives
$$2^{B_l}\Delta_l=3^l(z-y)+
\sum_{i<l:\ a_i\ne b_i} 3^{l-1-i} 2^{B_i}(2^{a_i}-2^{b_i})X_{i+1}.$$

The left side $F$ is nonzero and $|F|_2\le2^{-B_l}$. Use the signed right-hand summands as integer coordinates of $O(j)$ bits. Take a minimal fixed rational representation on an infinite subsequence and use the same Subspace argument as in [D](../defects/README.md). Here are the required product estimates, including the case when the initial difference disappears.

A change coordinate contributes at most $2^{|a_i-b_i|}X_{i+1}$ to the product over $\infty,2,3$ since $2^{\min(a_i,b_i)}$ cancels. Put $e_i=(b_i-a_i)_+$. The log cost per change is at most $e_i+o(j)$, and $\sum e_i=B_l-A_l+o(j)$, since there are boundedly many decreases of size at most $a_i$.

* If the initial difference is retained replace its coordinate form at 2 by the form for $F$. The product is at most $|z-y|2^{-B_l+\sum e_i+o(j)}=|z-y|2^{-A_l+o(j)}$, exponentially small.
* Otherwise replace the **earliest retained** change $i$. Its real and 3-adic factors together cost at most $2^{B_i+\max(a_i,b_i)+o(j)}$. Later retained changes cost at most $2^{\sum_{t>i}e_t+o(j)}$. With $2^{-B_l}$ the log product is at most $-\sum_{i<t<l}\min(a_t,b_t)+o(j)\le-\kappa j+1+o(j)$.

Now apply the dimension-one or minimal-support contradiction as in D. This proves M. ∎

**Mass consequence, proof.** For a fixed escaping anchor satisfying the height hypothesis, consider sources $z$ with this nonmeeting condition and at most $h$ changes, summing $1/z$ over $z\le 2^{Cj}$ for fixed $C$. There are polynomially many words because $B_j\le(C+2)j$, so there are at most $(h+1)(1+j)^h(1+(C+2)j)^h$ choices. Each word puts $z$ in a single odd class modulo $2^{B_j+1}$ by the affine endpoint congruence, and $B_j\ge A_j-o(j)$. Its first term costs at most $2^{-A_j+o(j)}$ by M and $y$ fixed. The rest cost at most $(1+Cj)2^{-B_j}$ by the harmonic sum. Hence the total is $\le 2^{-A_j+o(j)}$. The errors are uniform in the indicated family, since failure would give a contradicting sequence. This is a truncated reciprocal sum without the additional free layers in 5.32.

**Experiment and counterexamples.** [Program](test.py) and [results](results.txt) test 446,545 nonmeeting prefixes and independently expand both affine remainders for 76,391 with at most two changes. In 1,619 of those $|z-y|<2^{A_j}$, ruling out a naive finite inequality. Dropping nonmeeting is fatal since 5 and 1 merge in one step and differ at one letter forever. For $y=1,z=1+2^{2j+1}$, the first $j$ exponents are all 2 and the gap has exactly $A_j+1$ bits in the logarithmic sense. Checked through $j=150$.

**Open hypothesis.** Obtain a comparable separation at positive upper log-height rate by charging only heights at actual changes, or prove that relevant first-entry mass must use low-height changes. That would narrow the inverse-tree problem. Incoming paths could instead have many mismatches, so even this estimate does not force a contradiction. [Synchronized islands](https://rstation.ai/problems/collatz/papers/276/v1) uses a related place-product mechanism for equal-weight parity replacements. Here changing one Syracuse exponent shifts the subsequent binary time. I do not assume that those parity windows remain synchronized.
