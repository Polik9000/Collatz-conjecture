# Fixed-orbit visit counts at the entropy threshold

**PIVOT.** Replace the one-pass sparse estimate in [5.24](../../../../docs/phase5.24-report.md) by recursion on the same orbit. The remaining target is genuinely dynamical. No probability distribution on starting values is being assumed.

## Proposition V — proof

Write $\delta=\log_2 3$, $p=1/\delta$, $\beta=H_2(p)$ where $H_2(u)=-u\log_2 u-(1-u)\log_2(1-u)$. Let $F(X)$ count the states at most $X$ on any one infinite nonrepeating positive $T$-orbit. Then uniformly in the source
$$F(X)\ll X^\beta/\sqrt{\log(2X)}\qquad (X\ge1).$$

For $2^j$ use exactly $j$ following shortcut bits. Each word determines a unique residue modulo $2^j$ by $2^jT^j(x)=3^qx+R$ with $R$ determined by the word and $3^q$ odd. This is injective on the positive integers through $2^j$. The numerator $0\le R\le 3^j-2^j$ follows by iteration, since an odd step sends it to $3R+2^j$ at time $j$ and an even step leaves it unchanged.

For $q\le pj-3$, the image is at most $2^j/27+(3/2)^j\le2^{j-1}$ for large $j$. Images at that common lag are distinct because all terms on this orbit are distinct. Their contribution is at most $F(2^{j-1})$. For larger $q$ the count is $\ll 2^{j\beta}/\sqrt j$: the first admissible binomial coefficient has this bound by Stirling and bounded displacement from $pj$, and the subsequent ratios are bounded away from 1 since $p>1/2$. Thus
$$F(2^j)\le F(2^{j-1})+O(2^{j\beta}/\sqrt{j}).$$
Iteration gives the stated order by summing a geometrically growing sequence, and dyadic rounding changes only the constant. This is uniform even though the hypothesis of infinite nonrepetition is unproved for any particular positive source.

**Marked version.** Count visits with $x+1=2^Dv$, $1\le v\le Y$ and $D\ge0$. After $D$ odd steps the state is $3^Dv-1$. The next $j=\lceil\log_2 Y\rceil$ parities determine $v$ modulo $2^j$. For any fixed $1/2<u<1$ and $j\ge1$, splitting by their odd count gives
$$V_D(Y)\ll_u 2^{jH_2(u)}/\sqrt j + B^\beta/\sqrt{\log(2B)},\qquad
 B=3^{D+uj}+(3/2)^j.$$
This holds also for visits clipped to a prefix, since we can look ahead on the full orbit. It applies at $D=0$ with $v=x+1$.

**Concrete consequence.** If $3^D=O(N^{1/1024})$ then $V_D(N^{21/20})=O(N^{999/1000})$. Choose $u=.63$. The integer comparisons in [test.py](test.py) give $\delta<1.585$, $p>.6309$, $\beta<H_2(.6309)<.950$ and $H_2(.63)<.951$. Both $.951(21/20)$ and $.950(1/1024+1.585\cdot.63\cdot21/20)$ are less than $.999$. This includes the depth $d_N$ in 5.24. Indeed there $D\le c\eta\ln(3N)/(16r^2)+1$, $r\ge2$, $c=2p-1<1/3$, $\eta\le\epsilon/(4\ln2)$ and $\epsilon\le(1/\alpha-1)/4<1/64$ since $\alpha=H_2(.6)>.96$. These loose bounds suffice.

The cutoff exponent improves from $25/24$ to $21/20$ under the same power saving. No claim is made that this beats all published or posted orbit bounds. A related [interval-compression manuscript](https://rstation.ai/problems/collatz/papers/28/v3) was flagged in 5.15. I could not verify its current text and do not rely on it.

**Experiment.** The [output](results.txt) covers all parity words through length 16, 35,076 finite distinct-prefix splits, and a periodic control. The finite code stops before a repeat and takes a common lag inside the observed interval. Distinct states from arbitrary starting values can have the same image, for example $T(3)=T(10)=5$. Omitting distinctness even on one orbit lets 1 hit the depth-one class every other step.

**Hypothesis and gate.** Seek an upper time density $<c/16$ for the remaining high marked states at $d_N$ on every escaping orbit. Together with the low part this would settle the specific crossing alternative of 5.22, still short of excluding escape. Merely optimizing $u$ cannot reach unrestricted heights. The term $B^\beta$ alone exceeds order $N$ at sufficiently high polynomial cutoffs. The next test should charge the **durations** of returns from high marks. Pause pure cutoff optimization unless a return-time estimate becomes available.
