# Strict rises, adaptive covers and the reduced denominator

**Status.** Proof for review using [Theorem W](WINDOWS.md). Only the cycle applications use a lower bound for a linear form in logarithms. There is no computer-verification hypothesis. All logs except $\ln$ are base two.

## 1. A finite inequality

Take $q\ge1$ odd and $\epsilon=\pm1$ as in W. Let $y_0,\dots,y_N$ be **odd** numerators with
$$
 2^{a_i}y_{i+1}=3y_i+\epsilon q,\qquad a_i\ge1,\qquad y_i>q\quad(0\le i\le N).
$$
The last condition concerns every state, including the endpoint. Thus $x_i=y_i/q>1$. Expand an exponent $a$ into the shortcut word $10^{a-1}$.

Cover the exponent list by consecutive pieces of either kind.

* A **counted piece** has a bit expansion agreeing with a periodic sequence of period $\le P$ bits, with the no-hit condition in W.
* A **free piece** is any list of letters $\ge2$, of arbitrary length and content.

Write $k$ for the number of counted pieces, $M$ for the total length of their expansions in bits, and $B=P+2+\log(y_0+q)$. Merge touching free pieces. One may choose a new cover and new periods for each input or prefix. The all-ones period is allowed at cost one per piece, with reference $-\epsilon$.

**Theorem A.** For every integer $r\ge2$,
$$
\begin{split}
 N &\le 4(M+(k+1)B),\\
 k &\ge r\left(\#\{J=4^j:j\in\mathbb Z_{\ge0},\
  2^{14}r^2 B\le J,\ 4J\le M\}-2^{80+70r}\right).
\end{split}\tag{A}
$$
In particular, uniformly along any family with $N/B\to\infty$,
$$
 \liminf\frac{k}{\ln(N/B)\,\ln\ln(N/B)}
 \ \ge\ \frac{1}{70\ln 2\,\ln 4}.
 \tag{A1}
$$

**Proof.** Use two different heights. A free **letter** sends $y-q$ to at most $\tfrac34(y-q)$, since $(3y+\epsilon q)/2^a-q\le(3y+q)/4-q$. It also does not increase $y+q$. A counted **bit** increases $y+q$ by a factor at most $3/2$. Consequently a counted **piece** of $l$ bits increases $\log(y-q)$ by at most
$$
 bl+\log(1+2q),\qquad b=\log(3/2)<3/5 ,
$$
using $y-q\ge1$ at entry. Summing and using $\log(y_N-q)\ge0$ shows that the number $F$ of free letters satisfies
$$
 (2-\alpha)F\le \log(y_0-q)+bM+k\log(1+2q),\qquad\alpha=\log3.
 \tag{5}
$$
Since $N\le M+F$, $2-\alpha>2/5$ and $\log(1+2q)\le B$, this proves the first inequality.

Index just the counted bits from zero. For each indicated $J$ take the contiguous shortcut interval from counted bit $J$ to counted bit $4J-1$, inclusive. It contains exactly $3J$ marked bits and begins and ends inside counted pieces, possibly at boundaries. Every cut piece retains its periodic phase and non-equality with the reference. All intervening free pieces remain complete. The initial numerator of the window satisfies $\log(y_{\rm in}+q)\le B+bJ\le J$. This uses the free-letter inequality up to entry and counts at most $J$ earlier marked bits.

Suppose at most $r$ counted pieces meet the window. Every shortcut state here exceeds $q$, since the even divisions within each full odd-to-odd step end above $q$. The proof of (5) applies also between cut endpoints, replacing $k,M$ by at most $r$ and exactly $3J$. It gives $F_{\rm win}\le (J+3bJ+rB)/(2-\alpha)<8J$. Each free letter contributes one odd bit. Hence there are at most $11J$ odd bits in the window. Each odd bit multiplies its numerator by at most two and every even bit halves it. Positivity at exit gives $L\le J+2(11J)<32J$. Moreover the free pieces contain no adjacent ones, so $\sum g\le rb<J/4$. Theorem W applies and at most $2^{80+70r}$ windows have at most $r$ pieces.

Every other window contains at least $r$ boundaries between counted pieces in its **interior in counted-bit order**. These interiors are disjoint. There are only $k-1$ such boundaries when $k>0$. This proves (A), including the vacuous case $M=0$.

For (A1) put $V=N/B$. If $k+1\ge V/8$ the claim is immediate. Otherwise $M/B> V/8$. The number of eligible windows is at least $\log_4 V-O(1+\ln r)$. For any fixed $0<\eta<1$, take
$$
 r=\left\lfloor\frac{(1-\eta)\log(\ln V)}{70}\right\rfloor .
$$
Eventually $r\ge2$ and $2^{80+70r}\le 2^{80}(\ln V)^{1-\eta}=o(\ln V)$. Divide (A) by $\ln V\,\ln\ln V$ and let $\eta\downarrow0$. This proves (A1). In particular there is an absolute effective $C$ such that
$$
 N\le B\exp\left(C\,\frac{k+1}{\ln(k+2)}\right).
 \tag{A2}
$$
For clarity, if $L=\ln V$ is sufficiently large, $k\ge c_0 L\ln L$ with an effective fixed $c_0>0$ from (A), for instance by fixing $\eta=1/2$ and using half the windows for large $V$. If $k<L^2$ then $\ln(k+2)\le3\ln L$ for large $L$, and if $k\ge L^2$ use monotonicity of $(k+1)/\ln(k+2)$. Enlarge $C$ on the bounded range. This inversion requires no knowledge of the last exceptional scale.

## 2. Fixed sources

**Corollary D.** Fix any positive integer start for the shortcut map $T=T_{+1}$. Discard the initial even divisions once. If the trajectory never reaches 1, every prefix of $N$ odd-to-odd steps has $y_i>1$. Let $c_N$ count maximal runs of the exponent 1, including a possibly truncated final run. Then
$$
 \liminf_{N\to\infty}\frac{c_N}{\ln N\,\ln\ln N}\ge(70\ln 2\,\ln 4)^{-1}.
 \tag{D}
$$
This holds in particular for a divergent orbit. In shortcut time $t$ the same bound holds with the number of runs of consecutive odd inputs of length **at least two**, divided by $\ln t\,\ln\ln t$.

**Proof.** Take $P=1,\epsilon=q=1$, mark the maximal runs of 1 in the exponent list and leave all other letters free. The marked reference is $-1$ throughout. $B$ is now fixed before taking the limit. Each such run records the consecutive odd-to-odd transitions inside a single shortcut run of at least two odd inputs. A cut at the end can change the count by at most one. After the fixed initial transient, the number of odd inputs before $t$ is at least $(t-O_{y_0}(1))/2$ by positivity and the twofold upper bound on an odd step. Thus the two logarithmic products are asymptotic. No source averaging or assumption on a limiting parity frequency is used.

**More general exclusion.** If the same fixed orbit admits covers as in A on an unbounded sequence $N$, with $P\le N^\theta$ for some fixed $0\le\theta<1$, the liminf along that sequence of $k/(\ln N\,\ln\ln N)$ is at least $(1-\theta)/(70\ln 2\,\ln4)$. On a divergent orbit every periodic reference is allowed. Indeed hitting one would force periodicity by uniqueness of the forward orbit. The free stretches may have arbitrary variation among $2,3,4,\dots$. For example, this excludes concatenations of $(1,2)^{m_j}$ followed by arbitrary words on $\{2,3\}$ when $m_j\ge2^j$. The periods in bits are $110$ and the cost through stage $j$ is at most $j$.

The order of the logarithms matters. A lower bound on **all** odd runs would count every isolated odd input inside the free stretches. A lower bound on changes of exponent would also count the changes inside those stretches. Neither count alone implies (D).

## 3. Global divisibility in a cycle

Take a binary word of least period $n$ with $u\ge1$ ones and $D=2^n-3^u\ne0$. Let $\epsilon=\operatorname{sgn}D$, and use $T_\epsilon$ on rationals of odd denominator, reading their parity modulo two. For $S$ as in W put
$$
 x=\frac{S(w)}{|D|},\qquad q=\frac{|D|}{\gcd(|D|,S(w))}.
$$
The phase points are the rotations of this formula. They have a common reduced denominator: a rotation updates $x$ by a branch of $T_\epsilon$, so its odd denominator divides the previous one, and the updates go around a circle. In particular $q$ is prime to 6. A positive integer cycle for this word requires $q=1$. The argument below concerns words for which the **minimum of the normalized rational cycle is greater than 1**. This includes every nontrivial positive integer cycle for $3x+1$. It excludes some rational words and the trivial positive cycles through 1.

Let $c$ be the cyclic number of maximal runs of exponent 1. Cutting at the least odd state splits at most one run. The list cannot consist entirely of 1s or entirely of letters $\ge2$ because $x>1$ makes the first strictly increasing and the second strictly decreasing, for both signs. The least state of the shortcut cycle is odd, by the even branch.

**Corollary C (global denominator bound).** For some absolute effective $C_1$,
$$
 \boxed{\quad
 u\ \le\ (1+\log q+\log(2u))
 \exp\left(C_1\frac{c+1}{\ln(c+2)}\right).
 \quad}
 \tag{C}
$$
In particular along such words with $u\to\infty$ and $c=o(\ln u\,\ln\ln u)$ one has
$$
 \log q\ \ge\ u^{1-o(1)},\qquad
 \gcd(|D|,S(w))\le |D|\,2^{-u^{1-o(1)}}.
 \tag{C1}
$$
The first inequality means that for each fixed $\delta>0$, eventually $\log q\ge u^{1-\delta}$. It does not assert a positive linear fraction of $u$ bits.

**Proof.** Write $x_*$ for the least state and $\Lambda=|n\ln2-u\ln3|$. The product of odd-to-odd ratios gives
$$
 \Lambda=\left|\sum_{\rm odd}\ln(1+\epsilon/(3x_i))\right|
 \le u/(3x_*-1).
$$
Also $n\le2u$, since $3x_i+\epsilon\le4x_i$ and the product telescopes. Use [Lagarias, *Ternary expansions of powers of 2*, Lemma 2.2(1), (2.4)](https://arxiv.org/pdf/math/0512006#page=11) with numerator $u$ and denominator $n$ in the approximation to $\log_3 2$. This gives $\Lambda\ge(\ln3)/(1200 n^{13.3})$, as in [the project preprint, input R](../../docs/preprint-cycles/main.tex). Thus $x_*\le(1+u/\Lambda)/3$ and $\log(x_*+1)=O(1+\log u)$. An unreduced fraction $u/n$ only weakens the lower bound.

Use Theorem A with initial integer numerator $q x_*$, $P=1$ and $k\le c+1$. For the minus sign the all-ones reference is $+1$, excluded by the strict minimum hypothesis. This yields (C), absorbing absolute factors in the exponential. If $c=o(\ln u\,\ln\ln u)$, then $(c+1)/\ln(c+2)=o(\ln u)$ by separating $c<\sqrt{\ln u}$ and its complement. Rearrangement gives $\log q\ge u\exp(-o(\ln u))-1-\log(2u)$, hence (C1).

**Integer consequences.** For $q=1$ we have $B=O(\log(2u))$ and
$$
 \liminf\frac{c}{\ln u\,\ln\ln u}\ \ge\ \frac{1}{70\ln 2\,\ln4}
 \tag{C2}
$$
along any sequence of nontrivial integer cycles with $u\to\infty$. The same follows whenever $\log q=u^{o(1)}$ or is bounded. For integer cycles one can absorb the factor $O(1+\log u)$ of (C) via $1+\log(2u)\ll \sqrt u$, obtaining
$$
 u\ \le\ \exp\left(C_2\frac{c+1}{\ln(c+2)}\right).
 \tag{C3}
$$
Since $x_{\max}\le 2^u x_*$ and $x_*\ge 2$ for the integer cycles under consideration, this also bounds $\ln x_{\max}/\ln x_*$ by a function subexponential in $c$. The polynomial target of T0023 remains open.

**Variable periods.** The same argument applies to any cover of a rotation cut at the minimum with no hits. If $P+\log q=O(u^\theta)$ with fixed $0\le\theta<1$, (A1) gives a lower bound $(1-\theta)/(70\ln2\,\ln4)$ for the liminf of $k/(\ln u\,\ln\ln u)$. For a least period $n$, hitting a reference with period $P<n$ is impossible. A cyclic cover loses at most one additional counted piece at the cut.

The input from $D\mid S$ here is the **size of the full reduced denominator**. A word with large common divisor is still controlled if its remaining denominator has few bits. The proof does not identify a single required prime or exclude all full cancellations. It also works for the opposite sign subject to the stated minimum condition.
