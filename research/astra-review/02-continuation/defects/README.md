# Compression of parity words by periodic pieces

**CONTINUE.** This connects the proof idea of [archived 5.8](https://github.com/Polik9000/Collatz-conjecture/blob/806e30c632e6283e87bf56cddca094ec0d7278b2/docs/phase5.8-report.md) with [Phase 3](../../../../docs/phase3-report.md) and the recent rise grids. The new target for this project is a bound uniform in a growing number of pieces. Here the number is fixed but the periods may vary.

## Theorem D — proof using the Subspace Theorem

Let $L\to\infty$ and let a length-$L$ shortcut parity prefix from a positive integer $x$ consist of at most a fixed $s$ powers $w_i^{e_i}$ of nonempty binary words, with $\sum |w_i|=o(L)$. Assume that at the start of each piece the trajectory is not fixed by that piece's base affine map. Then

$$\log_2 x\ \ge\ L-o(L).$$

This is a sequence statement. The assumption holds automatically on nonrepeating trajectories. For pieces of a single repeated bit it holds for **all** positive trajectories, since the two fixed points are 0 and $-1$. There is no effective onset here.

**Imported input.** Use the rational integer-vector version of [Schlickewei's theorem, Evertse Thm 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) with places $\infty,2,3$, fixed independent forms at each place and product at most $\|Z\|_\infty^{-\eta}$, $\eta>0$. Such vectors in dimension at least two lie in finitely many proper rational subspaces. To reduce to primitive vectors divide by their gcd $g$, which divides the product by $(g|g|_2|g|_3)^{\dim Z}\ge1$ and weakens the required inequality. The dimension-one product for a fixed nonzero rational multiple at one place and coordinate forms elsewhere is bounded below by a positive constant on nonzero integers.

**Proof.** Suppose $\log_2 x\le(1-\epsilon)L$ on a sequence. Pass to a subsequence with a fixed number of pieces and limits for all piece lengths divided by $L$. Stop at the end of the last piece of positive limiting fraction. The retained length is $l=L-o(L)$ and its last piece has length at least $\kappa L$ for some $\kappa>0$. This truncation is needed for the cancellation argument.

For base $w_i$ of length $d_i$ and weight $q_i$, write $2^{d_i}T^{d_i}(z)=3^{q_i}z+R_i$ on its cylinder. The affine fixed point $f_i=R_i/(2^{d_i}-3^{q_i})$ has odd denominator and numerator and denominator of $O(d_i+1)$ bits, by iterating the branches. On a power the displacement from $f_i$ is multiplied by $(3^{q_i}/2^{d_i})^{e_i}$. Let $t_i,Q_i$ be cumulative length and weight at the end of piece $i$, and $Q$ the retained total weight. With $h$ pieces retained, telescoping gives

$$2^l(T^l(x)-f_h)=3^Q(x-f_1)+\sum_{i<h}2^{t_i}3^{Q-Q_i}(f_i-f_{i+1}). \tag{D}$$

Multiply by the product $D$ of the absolute fixed-point denominators. It has $o(L)$ bits. The left side $F$ is a nonzero integer divisible by $2^l$ because of the last-piece hypothesis. On the right take the **whole signed summands** as integer coordinates, omitting zeros. Thus all forms below are fixed even when the words change. Every coordinate has at most $O(L)$ bits. For each boundary coordinate, its product of absolute values over the three places is at most $2^{o(L)}$ since powers of 2 and 3 cancel. For the initial coordinate the product is at most $(x+1)2^{o(L)}$.

Choose on an infinite subsequence a representation of $F$ by fixed rational coefficients on a smallest subset of the coordinates. The original sum proves existence. At infinity and 3 use coordinate forms. At 2 replace one coordinate by the representing form. Its coefficient is nonzero, giving independence.

* If the initial coordinate is present, replace it. Its real and 3-adic factors together are bounded by $(x+1)2^{o(L)}$. The product is at most $2^{-l}(x+1)2^{o(L)}$.
* Otherwise replace any retained boundary coordinate. Its real and 3-adic factors are at most $2^{t_i+o(L)}$ with $t_i\le l-\kappa L$. The product is at most $2^{-\kappa L+o(L)}$.

Both give an exponential saving and hence the stated Subspace inequality for fixed positive $\eta$. Dimension one is impossible by the product formula. In higher dimension some rational relation holds on an infinite subsequence, allowing elimination of a coordinate and contradicting minimality. This also handles exact cancellations. ∎

## Consequences — proofs

1. **Rise grids.** For every fixed $r$, $B_r(N)=N+o(N)$. Indeed the entire prefix through the last odd run has at most $2r-1$ constant pieces. If the total rises exceeded $(1+\epsilon)N$ along a sequence, D applied to the full length would contradict $x<2^N$. Conversely $2^N-1$ supplies $N$ initial rises. More strongly the entire shortcut length through that rise, including the intervening descents, is $\le N+o(N)$. This does not give the logarithmic error or effective constant needed for large new grids.
2. **Fixed orbit.** For any fixed nonrepeating positive source and any $c>\log_2 3$, parity intervals $[j,\lfloor cj\rfloor)$ cannot be covered by boundedly many powers of bases of total length $o(j)$ along any unbounded sequence. Indeed $T^j(n)+1\le(n+1)(3/2)^j$ and the window exceeds that logarithmic height by a fixed fraction. For constant pieces this applies even to repeating orbits. In particular every fixed bound on the number of switches eventually fails on *each* such interval. A positive switch density does not follow.
3. **Paradoxical windows.** For any family $T^j(n)\ge n>2,\ 3^q<2^j$ with $j\to\infty$, the number $k$ of maximal odd runs satisfies $k/\ln j\to\infty$. This improves the order of the Phase 3 lower bound within this project.

For 3, put $\lambda=j\ln2-q\ln3>0$. The classical fixed-logarithm lower bound $\lambda\ge j^{-C}$ for sufficiently large $j$ suffices (Baker's theorem for two fixed multiplicatively independent numbers, or the [Phase 3 irrationality input](../../../../docs/run-growth-bounds.md)). As $q\le j$ and 2,3 are independent its hypotheses hold. Taking logarithms along the actual path gives
$$\lambda\le\sum_{\text{odd }t<j}\ln(1+1/(3T^t(n)))\le j/(3\min_{t<j}T^t(n)).$$
Thus the smallest input has logarithmic height $O(\log j)$. Start there, advance through the suffix, reset at the seam from $T^j(n)$ to $n$ (a nonincrease), then advance through the prefix. This is bookkeeping, not a claim that the two states coincide.

For any fixed integer $r$ group each side separately into chunks of at most $r$ maximal constant runs. By D each chunk from $z$ has length at most $2\log_2(z+1)+C_r$ for some uniform $C_r\ge1$ (otherwise take an unbounded sequence of violations). With $H=\log_2(z+1)+C_r$, the chunk costs at most $2H$ and sends $H$ to at most $3H$. The reset does not increase $H$. There are at most $(2k+2)/r+2$ chunks, allowing a split run. Summing the geometric series gives $j\le O_r(\log j)\,3^{(2k+2)/r+2}$. Hence $\liminf k/\ln j\ge r/(2\ln3)$ for every fixed $r$. No exchange of a growing dimension with a fixed-dimension theorem is used. ∎

## Failure tests and priority

[Experiment](test.py) evaluates (D) on 8,232 exact realizers of three powers with bases through length three. All identities passed, 130 have zero displacement. In particular $(10)^a$ from 1 disproves the extension without the fixed-point exception. The [small census](results.txt) gives $B_4(20)=32$, disproving a blanket $B_4(N)\le N+10$. It cannot test the asymptotic threshold. The source $2^L-1$ shows sharpness of the leading constant in D.

Related public work includes [fixed descents](https://rstation.ai/r/collatz/posts/23), [rise groups](https://rstation.ai/problems/collatz/papers/174/v1) and [two-place schedules](https://rstation.ai/problems/collatz/papers/70). The rise-group manuscript reports a stronger quantitative order for its rising-step statistic. In particular an exponent-one group corresponds to a shortcut odd run of length at least two. The fixed-$r$ asymptotic and superlogarithmic statements should not be marketed as independent records. The variable-base formulation and its use across the paradoxical seam are the useful tests here. I have not established bibliographic novelty.

**Next hypothesis.** $B_r(N)\le N+C_r\log(2N)$ with a computable $C_r$. First seek a computable $o(N)$ error for two rises. The missing step is controlling exceptional subspaces as the coordinates vary, including their onset. Even that would leave trajectories with many short runs and would not by itself prove finiteness of paradoxical windows.
