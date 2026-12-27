# A finite bound for periodic pieces separated by irregular words

**Status.** Mathematical proof for review. The only external theorem in this file is the quantitative parametric Subspace Theorem of Evertse and Ferretti (EF). No orbit verification or random model enters. All logs except $\ln$ are base two. Constants are deliberately loose.

## 1. Statement

Use integers $y>0$, odd $q\ge1$ and $\epsilon\in\{1,-1\}$. A zero bit acts by $y/2$, a one by $(3y+\epsilon q)/2$, according to parity. We use only positive orbit segments. The normalized rational state is $y/q$. Write $\alpha=\log 3$, $b=\alpha-1<3/5$, $o(V)$ for the number of ones. Put

$$
g(V)=\max_{F\text{ factor of }V}\{\alpha o(F)-|F|\},
$$

including the empty factor. This is nonnegative, monotone under restriction and subadditive under concatenation. A word with no adjacent ones has $g\le b$, regardless of its length or number of changes, by pairing each one except possibly the first with a preceding zero in the factor.

A marked piece agrees with some periodic binary sequence of period $\le P$ from its specified phase. The rational point obtained by repeating that period forever must differ from the actual normalized state at entry. For $\epsilon=+1$ and expanding periods ($3^{o(V)}>2^{|V|}$) this is automatic since the point is negative. More generally, if the actual trajectory never repeats, equality is impossible. The no-hit requirement applies to the chosen representation of each piece.

**Theorem W (finite, uniform in the windows).** Fix integers $r\ge2$ and $P\ge1$. Consider a collection of distinct positive scales $J$ with successive ratios at least two. At each scale suppose there is a segment as above with the following properties. Its start, denominator, sign, periods and words may depend on the scale.

1. $J\ge 2^{14}r^2(P+1+\log q)$, its initial numerator is at most $2^J$, and its length $L$ in bits is at most $32J$.
2. There are at most $r$ disjoint marked pieces of total length at least $3J$. On the intervening unmarked gaps, including the initial and final gaps, $\sum g(G)\le J/4$.

Then the number of scales is at most

$$
                         2^{300+100r}. \tag{W}
$$

In fact $P$ may also vary between scales subject to condition 1. The conclusion counts scales, not the number of segments at a scale. There is no upper bound here on the last exceptional scale.

## 2. Affine references and a choice of cuts

Write $F_V(x)=(3^{o(V)}x+\epsilon S(V))/2^{|V|}$ for the normalized branch along a bit word. With one positions $a_0<\cdots<a_{u-1}$ numbered from zero,

$$
 S(V)=\sum_{j<u}2^{a_j}3^{u-1-j},\qquad S(V)/2^{|V|}\le |V|\,2^{g(V)} .
$$

Indeed each summand after division is half the multiplier of a suffix. The periodic reference at the start of $V$ is $\epsilon S(V)/(2^{|V|}-3^{o(V)})$. Its denominator is odd. Applying its first branch gives the reference of the rotation by uniqueness of the fixed point. Each reference has the specified parity in the rationals with odd denominator, since its double after a step is even in that ring. At every phase we can use the same odd denominator of absolute value $\le2^{2P}$ and numerator of absolute value $\le2^{3P}$, by $\sum_{a<P}2^a3^P<2^{3P}$. A mismatch of parities means the difference of the two states has 2-adic valuation zero.

Set $\tau=J/(16r)$. Scan original pieces from the left. Ignore parts already covered by an earlier extension. Discard a remaining piece shorter than $\tau$. Otherwise keep its remaining part and extend its period to the right as long as it agrees with the actual word, stopping at $L$ if necessary. Trimming its start preserves non-equality with the reference by injectivity of the common branch. There are at most $r$ discarded fragments, each of length less than $\tau$. Every new gap is assembled from disjoint parts of old gaps and these fragments. Each old gap leaves at most one part since extensions start in marked pieces and proceed to the right. Thus with retained intervals $[t_i,e_i)$, $1\le i\le s\le r$, $e_0=0$, gaps $G_i=[e_{i-1},t_i)$ and $\gamma_i=g(G_i)$,

$$
\sum_i(e_i-t_i)\ge 3J-J/16,\qquad
\sum_i\gamma_i\le J/4+J/16.
\tag{1}
$$

The final gap can now be ignored. Every retained end except possibly the last has a mismatch at its next bit. This extension step matters for the separation argument.

## 3. A vector integral at every prime

Let $a(t)$ count ones before $t$ in this window, $Q_0=a(L)$, $m_i=Q_0-a(t_i)$. Denote the entry and exit references by $p_i,p'_i$ and use $p'_0=0$. Let $H$ be the product of the $s$ positive reference denominators, one per interval, so $\log H\le 2sP$ and $H$ is odd. Form the nonzero integer coordinates

$$
 Z_i=H\,2^{e_i}3^{Q_0-a(e_i)}(y_{e_i}-q p'_i)
     =H\,2^{t_i}3^{m_i}(y_{t_i}-q p_i).
\tag{2}
$$

The equality cancels the affine term on the entire marked interval. Let $D_1=Z_1$ and $D_i=Z_i-Z_{i-1}$ for $i>1$. The actual gap identity gives

$$
 D_i=H\,2^{e_{i-1}}3^{m_i}
 \left(\epsilon q S(G_i)+q3^{o(G_i)}p'_{i-1}-q2^{|G_i|}p_i
       +{\bf1}_{i=1}3^{o(G_i)}y_0\right).
\tag{3}
$$

In particular the following are upper bounds for the logs of the respective absolute values, with $\log 0=-\infty$ and $|p|_p=p^{-1}$.

| place | forms | upper bounds |
|---|---|---|
| $\infty$ | $D_i$ | $t_i+\alpha m_i+\gamma_i+C+{\bf1}_{i=1}J$ |
| 3 | $D_i$ | $-\alpha m_i$ |
| 2 | $Z_i$ | $-e_i$ |
| other finite | $Z_i$ | 0 |

Here $C=(2r+4)P+\log q+\log(32J+4)+2$. For the real bound divide the bracket by $2^{|G_i|}$ and use the suffix estimate, $3^{o(G_i)}2^{-|G_i|}\le2^{\gamma_i}$, and the reference heights. For the 3-adic bound $H$ clears the whole bracket. **The last row is essential.** For unscaled rational cycles primes in the reduced denominator can invalidate it.

We have $rC\le J/8$. Indeed $(2r+4)P+\log q\le 4r(P+1+\log q)$, $\log(32J+4)+2\le\sqrt J$ for $J\ge 2^{14}$, and $r\le\sqrt J/128$. Summing the first three rows over $i$ and using (1) gives at most $-3J/2$. This also rules out $s=1$ by the product formula for $Z_1\ne0$.

For $i<s$, $v_2(Z_i)=e_i$ by the mismatch, and $v_2(Z_s)\ge e_s$. Moreover every $v_2(Z_i)\le 128J$. For example, $y_t+q\le(3/2)^t(y_0+q)$, so $\log(y_t+q)\le 2J+32bJ$. Now use (2), $e_i\le32J$, $\alpha Q_0\le 64J$ and $\log H+3P\le C$. Thus

$$
 \tau\le v_2(Z_j)-v_2(Z_i)\le128J \qquad (i<j). \tag{4}
$$

## 4. Counting the profiles before invoking EF

We give details to avoid applying a qualitative finite-dimensional result with a growing dimension. Fix $s$ for now. Divide the bounds at the first three places by $J$. Replace $C/J$ by $1/(8s)$ (the preceding sum bound already allowed this). Record the integer parts after multiplying

$$
 \frac{t_i}{J},\qquad \frac{\alpha m_i}{J},\qquad
 \frac{e_i}{J},\qquad \frac{\gamma_i}{J}
$$

by $16s$. Use the upper edge of each cell for a positive occurrence and the lower edge for a negative occurrence. Call the resulting three upper bounds $B_{iv}$, with $B_{iv}=0$ at the other places. There are five rounded terms per coordinate, counting $\alpha m_i$ twice, hence

$$
 \sum_{i,v}B_{iv}\le-3/2+5/16<-1 .
$$

The first three integer lists are monotone, each in $[0,1024s]$. Each has at most $\binom{1025s}{s}\le(1025\,\mathrm e)^s<2^{12s}$ choices by counting multisets. The last list has sum at most $16s$, so has at most $\binom{17s}s<2^{6s}$ choices. Thus at most $2^{42s}$ profiles suffice. Treating every coordinate as independent here would lose a factor of order $\ln r$ in the exponent of (W).

Use [Evertse and Ferretti, Annals of Mathematics 177 (2013), 513–590, Theorem 2.1, pp. 519–521](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=8), with field $\mathbb Q$, dimension $s$, forms as in the table, and

$$
 R=2s,\quad \delta=1/(256s),\quad Q=2^{256J},\quad
 c_{iv}=(B_{iv}-\overline B_v)/256,\qquad
 \overline B_v=s^{-1}\sum_i B_{iv}.
$$

Here is the hypothesis check.

* Each local basis is unimodular. The union has at most $2s$ forms and all maximal minors have absolute value zero or one. Indeed each row is a coordinate or a difference of two coordinates. Expand on a row with at most one nonzero entry, or use the all-ones null vector if every row has both entries. Thus $\Delta_{\mathcal L}=H_{\mathcal L}=1$ in (2.11)–(2.12).
* Weights sum to zero at each place and have finite support. The three ranges of $B_{iv}$ have lengths at most $101,65,33$ respectively by $L\le32J$ and (1). Thus $\sum_v\max_i c_{iv}\le199/256<1$. The lower threshold $Q\ge s^{1/\delta}$ follows from $J\ge s\log s$.
* For the twisted height (2.13), taking a maximum at each place after centering gives
  $$
  H_{\mathcal L,c,Q}(Z)\le 2^{J\sum_v\overline B_v}\le 2^{-J/s}=Q^{-\delta}.
  $$
  There is no assumption of primitive coordinates. In particular there is no replacement of the actual height by an unproved lower estimate.

Consequently, for the entire profile and all its scales, the vectors belong to a union of proper rational linear subspaces whose number is bounded above by

$$
 10^{62}\,4^s s^{10}(256s)^3
 \ln(1536s^2)\ln(256s\ln(6s))\le 2^{250+22s}.
$$

This uses a generous upper bound in EF (2.17). For the last estimate use $10^{62}<2^{206}$, both logs at most $2^{10}s^2$ for $s\ge2$, and $s\le2^s$.

## 5. A hyperplane cannot absorb many scales

Fix any one proper rational subspace. Choose a nonzero integral linear relation $\sum_i h_i Z_i=0$ on it. If only one coefficient is nonzero it contains no vector under consideration. Otherwise the minimum of $v_2(h_i)+v_2(Z_i)$ among nonzero terms must be attained twice, since dividing out a unique lowest power of two would give an odd sum. For the tied pair $i<j$,

$$
 J/(16r)\le v_2(h_i)-v_2(h_j)\le128J
$$

by (4). The middle number is now fixed and positive. Its interval of possible scales has ratio $2048r$, so at most $1+\log(2048r)$ scales occur for this pair. **No height bound on the unknown exceptional relation is needed.** Summing over pairs, profiles, subspaces and dimensions yields

$$
 \sum_{s=2}^r 2^{42s}2^{250+22s}\binom{s}{2}(12+\log r)
 \le 2^{300+100r}.
$$

This proves W. The only use of absolute integrality beyond the two distinguished finite places occurs in the height product. Merely checking 2-adic and 3-adic congruences, even for every pair of states, does not justify that product.
