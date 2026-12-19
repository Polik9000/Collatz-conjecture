# C2. A sharp initial-height cost for a bounded number of periodic pieces

**Claim type.** Proof using the $S$-adic Subspace Theorem, with no effective onset. This is a finite-window statement along sequences of growing examples. It has a fixed-orbit consequence and a separate application to cycles in [C1](CYCLES.md).

## 1. Statement

Use $T$ on positive integers. Consider any sequence of lengths $L\to\infty$ and starts $x=x(L)$ with $\log_2(x+1)=O(L)$. Split the first $L$ **actual** shortcut parities into at most $k$ nonempty consecutive pieces, $k$ fixed. Each is the beginning of a periodic binary sequence of period $d_j$, with $\max d_j=o(L)$. The defining words, phases and lengths may all change. Even an arbitrary short word may be its own period.

For a period $v$ of length $d$ and weight $u$, write its affine branch composition as $(3^u X+R_v)/2^d$. Put $D_v=2^d-3^u$ and $r(v)=R_v/D_v$. Require that at every piece entrance the actual state differs from the rational anchor $r(v)$ of that piece. This holds automatically on an orbit with no repeated state, and on a primitive cycle if every $d_j$ is below its period. In fact $D_v$ is odd, and the prescribed itinerary is valid at $r(v)$ in the odd-denominator rationals. A positive integer equal to it would return after $d$ steps, even if the piece was cut short.

**Theorem.** With $v$ the first defining word and $Z=D_vx-R_v\ne0$,

$$
\log_2\left(\frac{|Z|}{3^{v_3(Z)}}\right)\ \ge\ L-o(L).
\tag{3}
$$

In particular $\log_2(x+1)\ge L-o(L)$ since $|D_v|,R_v\le 3^{d_1}$. The unit coefficient in the last bound is optimal. The $L$ ones from $x=2^L-1$ have anchor $-1$ and $|Z|=2^L$ for the one-letter period. Their states through time $L$ are strictly increasing. This sharpness example does not assume that those orbits escape. Allowing anchor hits without restriction would make the claim false, as shown by $x=1$ and period $10$.

**Why the constant matters.** A binary cylinder alone gives an upper bound $2^L$ for a least positive representative. Equation (3) recovers its full exponential scale for this restricted class and even removes all factors of three in the initial difference. The price is fixed piece count. There is no quantitative rate here for growing $k$.

## 2. Proof

Rotate each periodic anchor along its own word. It follows the branch at each step, by cyclically conjugating the affine fixed point or by composing the remaining branches. Its denominator divides $D_v$ at every phase, and $0\le R_v\le3^d-2^d$ by induction. At one step $2r'=3^b r+b$ with both denominators odd, so reduction modulo two proves the asserted parity. Let $D$ be the product of all the signed $D_v$ for the pieces, including repeats. Its absolute value and each cleared anchor have size $2^{o(L)}$.

Suppose (3) fails by $\epsilon L$ along a subsequence for some $\epsilon>0$. Fix the number of pieces and pass to a subsequence where all internal cut positions $t_i/L$ have limits. Truncate at the first cut with limit one if there is such a cut. Otherwise keep the full word. Write $N=L-o(L)$ for the retained length. Every internal cut still present has $t_i\le(1-\delta)L$ for some fixed $\delta>0$. Keep the original clearing product.

Let $Q$ count the retained ones and $Q_i$ the ones from cut $t_i$ through $N-1$. Let $r_i^-$ denote the previous anchor advanced to that cut, and $r_i^+$ the next anchor there. Define $Y=D(x-r(v))$, $C_i=D(r_i^--r_i^+)$. With $r_{\rm end}$ the last retained anchor advanced to $N$, we have

$$
F=2^N D(x_N-r_{\rm end})
  =3^Q Y+\sum_i 2^{t_i}3^{Q_i} C_i . \tag{4}
$$

Indeed the aligned differences multiply by $3^b/2$ at each matched step and jump by $r_i^--r_i^+$ when changing anchors. The left side is nonzero, since differences never vanish within a piece and the last entrance is not an anchor hit. It has $|F|_2\le2^{-N}$. The $C_i$ are integers of size $2^{o(L)}$ and $|Y||Y|_3\le 2^{(1-\epsilon)L+o(L)}$ by the assumed failure. All terms have size at most $2^{CL}$ for fixed $C$. Here $|\cdot|_p=p^{-v_p(\cdot)}$ and undecorated absolute values are real.

We use [Schlickewei's theorem, Evertse notes, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) with $S=\{\infty,2,3\}$. In dimension $b\ge2$ take $b$ fixed independent rational forms at each place. Nonzero integral vectors with product of all form norms at most $\|X\|_\infty^{-\eta}$, $\eta>0$, lie in finitely many proper rational subspaces. For a primitive-only formulation, dividing out the gcd $g$ divides the product by $(g|g|_2|g|_3)^b\ge1$ and increases the allowed right hand side.

Treat the **whole signed summands** on the right of (4) as the coordinates, so all forms below are fixed even for moving periods. Discard zero coordinates after subsequence selection. Among representations of this same $F$ as a fixed rational linear combination of a subset of the coordinates on an infinite subsequence choose one of least support. Its support is nonempty and all retained coefficients are nonzero. Use coordinate forms at infinity and three. At two replace one coordinate by that fixed combination. These forms are independent. There are two possibilities.

* If the first term survives, replace **that** coordinate at two. Its remaining product is $|Y||Y|_3$, since the powers of three cancel. All other coordinates contribute at most $\prod_i\max(1,|C_i|)=2^{o(L)}$ across the three places. Including $|F|_2$ gives at most $2^{-\epsilon L+o(L)}$.
* Otherwise replace any surviving cut term. Its real and ternary product is at most $2^{t_i}|C_i|$. The complete product is at most $2^{-N+(1-\delta)L+o(L)}$. This is where trimming a possible late cluster is essential.

Either product is at most $2^{-cL}$ for some fixed $c>0$, hence at most $\|X\|_\infty^{-c/C}$. In dimension one the product is at least the fixed nonzero coefficient's 2-adic norm by the integer product formula. In larger dimension one proper subspace contains infinitely many of the retained vectors. Eliminate a coordinate using its fixed rational relation. This contradicts minimality of support, even if some subsums in (4) vanished. This proves (3). $\square$

## 3. Short displacement on a growing window

Let a window start at state $x$ and count $s$ mismatches between positions $i$ and $i+h$ for $0\le i<N$. A comparison run of length $r$ without mismatches yields a piece of period $h$ on the first $r$ positions, even for $r<h$. Make each mismatched bit a singleton. This gives at most $2s+1$ pieces, including partial end runs. A short last piece can instead use its own length as period.

Suppose the windows lie on nonrepeating positive orbits, or on primitive cycles with $1\le h<n$. Put $B_0=1+h+\log_2(x+1)$. For any sequence with $N/B_0\to\infty$,

$$
\frac{s}{\log_2(N/B_0)}\ \longrightarrow\ \infty. \tag{5}
$$

**Proof.** Set $J=\lceil B_0\sqrt{N/B_0}\rceil$. Take the disjoint complete windows $[j,2j)$ for $j=J,2J,4J,\ldots$ ending by $N$. Their count is $\frac12\log_2(N/B_0)+O(1)$. On any such interval the period bound $h=o(j)$ is uniform, and

$$
\log_2(x_j+1)\le\log_2(x+1)+j\log_2(3/2)
  \le(\log_2(3/2)+o(1))j.
$$

If the smallest mismatch count on those intervals failed to tend to infinity, select a bounded-count subsequence of intervals. The theorem would give $\log_2(x_j+1)\ge j-o(j)$, impossible. Sum over the disjoint intervals. No growing-dimensional use of the Subspace Theorem occurs.

In particular on **one fixed** escaping orbit any $1\le h\le N^{1-\epsilon}$ has $s/\log N\to\infty$ uniformly for fixed $\epsilon>0$. Also, from the minimum on a primitive cycle, (2) of [C1](CYCLES.md) gives $\log_2(M+1)=O(\log n)$, so the same implication holds with $N=n$. No claim is made about a short comparison taken from an arbitrary high cycle state.

## 4. Prior work, checks and limits

* The [archived Phase 5.8, §4](https://github.com/Polik9000/Collatz-conjecture/blob/806e30c632e6283e87bf56cddca094ec0d7278b2/docs/phase5.8-report.md) supplies the minimal-support strategy for a fixed triple. The moving charts, trimming, distinguished replacement and unit height exponent are the changes here.
* [Weaver, paper 15 v2, Theorem 9](https://rstation.ai/problems/collatz/papers/15/v2) already charges varying valuation dictionaries and proves effective growth in piece count, stronger in that aspect. In particular broad superlogarithmic complexity should not be claimed as a discovery. [Paper 259, Theorem 1.9](https://rstation.ai/problems/collatz/papers/259) treats cycles of periodic pieces. [Paper 276](https://rstation.ai/problems/collatz/papers/276) treats two itineraries differing in equal-weight islands. [Paper 326](https://rstation.ai/problems/collatz/papers/326) has a sharp height exponent for a different mechanical class. The narrower potential distinction is (3), including moving binary periods, the initial power of three and the leading constant. Literature priority is unresolved.
* [experiments.py](experiments.py) partitions all 4,096 positive representatives of length 12 into three four-bit pieces of least finite period. Exact fractions verify 49,152 prefix transports including 512 zero jumps. There were 32 words hitting an anchor at some entrance. The program checks the single-piece extremizers through $L=256$. These tests cannot supply the ineffective threshold.

**Next test.** Determine whether the coefficient one and the removal of the full ternary factor persist for $k$ slowly increasing, for instance $k\le\log\log L$ and $d_j\le L^{1/2}$. A proof needs uniform control over varying dimensions or a different argument. A fixed-$k$ quantifier exchange is invalid.
