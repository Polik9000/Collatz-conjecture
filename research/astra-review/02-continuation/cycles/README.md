# Several small minima constrain the same cycle

**Decision — CONTINUE.** Target hypothesis for a next formalization: Bařina's input implies at least 118 local minima. Below is a paper proof with finite computations. Two extra computations extend the paper argument to 119. A further variant uses additional hypotheses. No new Lean theorem is claimed. The comparison point is the project's [114 exclusion](../../../../lean/MCycles/NoRhin114.lean), not a claim of priority.

## Precise claims

* **C117.** If all positive integers through $X=2^{71}$ reach 1, there is no nontrivial positive cycle of $T$ with $m\le117$. This uses the 21 inequalities under key `117` in [tables.json](tables.json), checked independently here and already covered by the pinned Lean grids, and [EffMeasure100](../../../../lean/MCycles/Gelfond100.lean) for the infinite tail. A second tail proof uses Simons–de Weger instead.
* **C118 and C119.** Add $B_3(3499)\le3539$ for 118 and additionally $B_3(5582)\le5622$ for 119. These deliberately loose inequalities suffice. The original C117 table is unchanged. For 118 one can still use EffMeasure100 since $G_{118}<0.57\cdot2^{80}$, so $0.69/0.57>1.2$ absorbs the factor 236 as in section 3. For 119 use Lemma 12 of Simons–de Weger. Both cases use the same seven rows and the same floor.
* **C135.** Given the same floor, all 29 inequalities under `135` **as explicit premises**, and Simons–de Weger Lemma 12, the same exclusion holds for $m\le135$. Some entries are from Marshall's computational supplement only. I matched the entries to source tables, without repeating that whole computation. The implication is proved below. Its application has the status of the weakest input.

Neither conclusion addresses escape. Here $m$ counts odd blocks in the shortcut map, not all odd steps or runs of exponent-one steps in $U$. Older work by Alick and Marshall supplies the block growth technique. The change here is to cut at **every selected low minimum**, bound a sorted list of minima, then eliminate whole intervals of odd counts using one determinant per interval. No per-shape census, Hercher window evaluation or new Join3 point is needed.

## 1. Growth and sorted minima — proof

Write $n_i+1=2^{k_i}a_i$ with $a_i$ odd at each minimum. Then $k_i\ge1$ consecutive odd steps give $3^{k_i}a_i-1=2^{g_i}n_{i+1}$ with $g_i\ge1$. There is a minimum in every positive cycle since even steps alone shrink and odd steps alone grow. Write $K=\sum k_i$, $p=K+\sum g_i$, $\Lambda=p\ln 2-K\ln3$. Under the floor all $n_i>X$. The unshifted block equation, also in [5.15](../../../../docs/phase5.15-report.md), gives

$$0<\Lambda=\sum_i\ln(1+(1-(2/3)^{k_i})/n_i)<\sum_i1/n_i.$$

For $x_i=\log_2(n_i+1)$ the shifted equation gives

$$x_{i+1}=x_i+(\log_2 3-1)k_i-g_i+\log_2(1+(2^{g_i}-1)/(2^{g_i}n_{i+1}+1)).$$

The final term is between zero and $2/X$. Thus $k_i\le x_i$, $x_{i+1}\le(317/200)x_i$ since $3^{200}<2^{317}$. A table triple $(r,N,B)$ means that every odd start $n<2^N$ has sum of its first $r$ rises at most $B$. The same bound holds at $x_i=N$.

Starting below $2^b$, build raw upper bounds $y_0=b$ and at $j>0$ take the minimum of

* $(317/200)y_{j-1}-1+10^{-6}$ with the product rounded **up** to a millionth,
* $y_{j-r}+0.585 B-r+10^{-6}$ for every applicable triple with $j\ge r,\ y_{j-r}\le N$.

Induction by the shifted equation proves the bound, since $2r/X<10^{-6}$ for $r\le4$. Use $Y_j=\max_{i\le j} y_i$ **after** this recursion. Raw upper estimates need not be monotone. Set $F_b(s)=\sum_{j=0}^{s-1}Y_j$.

**Cut lemma.** If $m\le M$ and at least $t$ minima are below $2^b$, then

$$K\le (t-1)b+F_b(M-t+1). \tag{1}$$

Cut at any $t$ such minima. The positive arc lengths $s_i$ sum to $m$, each arc contributes at most $F_b(s_i)$, and each departing rise is counted once. Moving one unit from a shorter arc of length at least two to a longest arc cannot decrease this upper sum because $Y$ is nondecreasing. Repeat until $t-1$ arcs have length one and enlarge the last to $M-t+1$. This proves (1) without imposing any order on the selected minima. If $m<t$, the hypothesis is already impossible.

Consequently, a cap strictly smaller than a lower bound for $K$ certifies that the $t$-th smallest minimum is at least $2^b$ whenever present. The same applies to all later ranks. Write $b_i$ for the largest certified threshold at rank $i$, initially 71. Then $X\Lambda<\sum_{i=1}^{M}2^{71-b_i}$. Extra ranks merely enlarge the bound.

## 2. Seven ranges — proof plus exact finite computation

Let $a/b>\log_2 3>c/d$, with positive integers and $ad-bc=1$. If $0<K<b+d$ and $\Lambda>0$ then

$$\Lambda\ge a\ln2-b\ln3.$$

Indeed $(p,K)=u(a,b)+v(c,d)$ in an integral unimodular basis. The coefficient $u=pd-Kc$ is positive, so $u\ge1$. Then $v\le0$ by the denominator bound. This works even for multiples and unreduced pairs. The right side in turn strictly exceeds the rational lower estimate used by the checker.

The rows cover half-open intervals up to the following start, ending at $10^{100}$. All lower estimates in the table are rounded down. Tests are $(b,t)$ in (1). See [full integers](check.txt) and [second calculation](cross.txt).

| First $K$ | Lower bound on $X\Lambda$ | Tests | Upper bound on $X\Lambda$ for all four versions |
|---:|---:|---|---:|
| 1 | 358 | none | 135 |
| 4640282259296926456 | 63 | (88,20) | 19.001 |
| 27444133206411171953 | 23 | (88,13) | 12.001 |
| 77692117359936589403 | 8 | (88,7) | 6.001 |
| 205632218873398596256 | 0.210 | (74,1), (75,2), (88,3) | 0.189 |
| 7941964418702608664581 | $1.98\cdot10^{-11}$ | (120,1) | $2.4\cdot10^{-13}$ |
| $10^{30}$ | $2.80\cdot10^{-81}$ | (400,1) | $1.24\cdot10^{-97}$ |

**Critical row.** For $M=117$ the three integer ceilings are 171688105014294688775, 171687845674124918594 and 171682714689418446676. Each is below 205632218873398596256. Hence the least minimum contributes at most $1/8$, the second at most $1/16$, and all the others together at most $115/131072$ in scaled units. Even $133/131072$ in the second version suffices. Simply bounding all minima by the first threshold would give $117/8$, far too large.

[check.py](check.py) encloses $\ln 2,\ln3$ by the series $2\sum_{i\ge0}z^{-2i-1}/(2i+1)$ at $z=3,2$ and bounds the tail by a geometric series. Continued fractions only propose pairs, whose signs, determinants and coverage are checked directly. Floats occur only in printing. [cross.py](cross.py) uses a separate integer series for $-\ln(1-1/k)$ at $k=3,4$ and the identities $\ln2=\ln(3/2)+\ln(4/3)$ and $\ln3=\ln2+\ln(3/2)$. It reads just the neighbor proposals from the first output. It bounds partial sums of rises directly. If $S_i$ bounds their sum through $i$ blocks, put $H_i=b-i+i10^{-12}+0.584963S_i$. Then $x_i\le H_i$ and one can take the least of $S_i+\lfloor H_i\rfloor$ and $S_{i+1-r}+B$ whenever $H_{i+1-r}\le N$ and the index is nonnegative. It maximizes the sum over **all** positive compositions into $t$ parts of totals at most $M$, by dynamic programming. Both programs share the input triples and mathematical hypotheses.

## 3. Infinite tail — proof

For $G_M=\sum_{i=0}^{M-1}(317/200)^i$ start at the least minimum $n$. Then $K\le G_M\log_2(n+1)$ and $\Lambda<2M\exp(-K\ln2/G_M)$.

* For 117, $G_{117}<0.36\cdot2^{80}$ (a direct rational sum). Since $\ln2>0.69$, for $K\ge10^{100}$ the upper bound is smaller than $\exp(-K/2^{80})$, contradicting the imported effective measure. The factor 234 is absorbed since $0.9K/2^{80}>\ln234$.
* For all four, $G_{135}<10^{28}$. [Simons–de Weger v1.44, Lemma 12](https://math.deweger.net/papers/%5B35a%5DSidW-3n%2B1-v1.44%5B2010%5D.pdf) gives $\Lambda>\exp(-13.3(0.46057+\ln K))$. At $10^{100}$, $K\ln2/10^{28}>5\cdot10^{71}$ while $\ln270+13.3(0.46057+\ln K)<4000$. The linear term's derivative exceeds $13.3/K$ from there on. This independently covers the tail. The cited input is the published mathematical estimate as stated in the updated text. I did not reprove Rhin's underlying theorem.

## 4. Checking the inputs

[Recomputation and proof of the filters](FILTERS.md). [sources.py](sources.py) compares triples with the [pinned upstream](https://github.com/LeeMarshall1113/collatz-m-cycles/tree/4c5dfafd793e408578ef41d1608aee876587e40d) and local `Grid3_113Def` and `Grid3_114Def`. [reduce_grid.py](reduce_grid.py) removes entries greedily, without claiming minimum cardinality. The 21 and 29 point lists are sufficient subsets of 118 and 426 entries. C135 explicitly assumes all 29 upper inequalities. Witnesses alone cannot certify them.

**Attempt to disprove or extend.** Both finite checkers passed. Small exhaustive tests and actual witnesses check equality at every core bound. The same seven tests failed at 118 with the original 118-point Lean pool and at 136 with the full 426-point pool. Adding the first loose bound rescues 118. With both loose bounds, the 23-point test fails at 120. This is a failure of these parameters, not evidence for cycles. Focus on the $q_{43}$ row and the first few ranks before enlarging any grid. Use the existing Lean soundness theorems for the core inputs, formalize (1) and the unimodular step, and evaluate small lists of integer inequalities. The next acceptance criterion is a kernel build of 117 with the same single floor hypothesis. The computational [166 manuscript](https://rstation.ai/problems/collatz/papers/206/v1) already discusses arc floors and a split at small minima. I have not audited its supplement and claim neither a world record nor priority for this class of arguments.
