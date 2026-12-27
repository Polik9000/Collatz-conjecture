# Two consecutive gaps and a bound on the number of Syracuse minima

**Status.** Proof for review with a finite integer certificate. This argument is independent of the Subspace Theorem and of [Theorem W](WINDOWS.md). Logs are base two unless written $\ln$.

**Theorem P.** In any nontrivial positive integer cycle of the shortcut $3x+1$ map the number $c$ of local minima of the odd orbit in one least period satisfies

$$
 \boxed{c\ge37.}
$$

With the additional hypothesis that every positive integer through $2^{71}$ reaches 1 (hX), the conclusion is $c\ge101$. The first statement uses [the project's hX33](../../lean/Cycles/MinBound33/Main.lean). The second retains exactly the external verification hypothesis. Both use a published irrationality estimate for the remote tail. Neither is a Lean theorem in this PR.

Here $c$ counts maximal runs of the letter 1 in the cyclic list of **exponents** $a=v_2(3x+1)$. Write $m$ for the number of letters $\ge2$. Then $c\le m$. The conditional exclusion through $m=118$ in PR #64 is complementary. A descent gap may contain arbitrarily many such letters. Compare [T0020, Theorem L](../loop/T0020-luca/NOTES.md) for the earlier bounds on $c$.

## 1. An integer determinant

First allow an odd integer $d$ of either sign. Follow positive odd integers $y$ with $2^a y'=3y+d$ and $y>|d|$. For a rational cycle of sign $\epsilon$ and common odd denominator $q$ take $d=\epsilon q$ and $y=qx$. A run of $r_i\ge1$ ones starting at $y_i$ is followed by a nonempty gap of $m_i$ letters $\ge2$ of sum $L_i$. Subscripts on $y_i$ now index **starts**, not every odd step. Indices may wrap around a cycle. Put

$$
 W_i=\frac{y_i+d}{2^{r_i+1}},\quad
 R_i=r_i+m_i,\quad t_i=L_i+r_{i+1},\quad
 K_i=\frac{S_i+2^{L_i}-3^{m_i}}2 .
$$

Here $S_i$ is the usual affine offset for the expanded gap, $\sum_{j=0}^{m_i-1}2^{a_0+\cdots+a_{j-1}}3^{m_i-1-j}$ with local gap letters. The state $z$ at the peak satisfies $3z+d\equiv0\bmod4$, so $z\equiv d\bmod4$. Across the rise, $2^{r_i}(z+d)=3^{r_i}(y_i+d)$. Hence $W_i$ is an odd positive integer and $z+d=2\cdot3^{r_i}W_i$. Moreover $K_i$ is odd since $S_i\equiv3^{m_i-1}\bmod4$. Applying the prescribed gap branches formally to 1 with $d=1$ gives at most 1, so $S_i\le2^{L_i}-3^{m_i}$. In particular $0<K_i<2^{L_i}$.

The gap equation $2^{L_i}y_{i+1}=3^{m_i}z+d S_i$ becomes

$$
 2^{t_i}W_{i+1}=3^{R_i}W_i+d K_i. \tag{6}
$$

Eliminate $d$ across two transitions. With $i=0,1$ this gives
$$
 E=2^{t_1}W_2 K_0-2^{t_0}W_1 K_1
   =3^{R_1}W_1 K_0-3^{R_0}W_0 K_1 .
$$
Thus
$$
 2^{\min(t_0,t_1)}3^{\min(R_0,R_1)}\mid E. \tag{7}
$$
If $E=0$ then $t_0=t_1$ by oddness. The converse is unnecessary. For $E\ne0$ its absolute value is at least the divisor. For normalized $w_i=W_i/q$ the expression $\mathcal E$ obtained with $w_i$ equals $E/q$, so $q\ge 2^{\min t}3^{\min R}/|\mathcal E|$. These coefficients depend on **both** gap words. A test of $x_i\pm x_j$ alone does not impose this size inequality.

## 2. A moving linear potential

From here take $d=1$ and $x_*=\min y\ge X\ge2^{33}$, the minimum over the whole cycle. Each odd step with $a=1$ increases the state, and each other step decreases it. Thus the least state starts a rise, and there is at least one rise and at least one gap.

Use $H_i=\log((y_i+1)/2)$, $h_i=H_i-r_i=\log W_i$, $\alpha=\log3$ and
$$
 a_-=1.58496,\qquad A=1.585.
$$
All $H_i,r_i,L_i,m_i$ are nonnegative. They satisfy
$$
 r_i\le H_i,\quad 2m_i\le L_i,\quad
 a_- R_i\le H_{i+1}-h_i+L_i\le A R_i. \tag{8}
$$
Indeed, the middle quantity in the double inequality equals
$\alpha R_i-\log(1-K_i/2^{L_i+H_{i+1}})$ by (6). The correction is positive and less than $10^{-8}$ since $H_{i+1}\ge32$, $-\ln(1-z)\le z/(1-z)$ and $\ln2>1/2$. We use $1.58496<\alpha<1.584963$, checked by the series below. In particular $H_{i+1}\le H_i+(A-1)r_i\le A H_i$.

On any three successive starts at least one of the following six cases holds.

* Four cases indexed by $a,b\in\{0,1\}$, each consisting of the single inequality
  $t_a+a_- R_b\le H_2+L_0+L_1$.
* A fifth case $H_2\le H_1$.
* A sixth case with $t_0=t_1$ and both
  $a_-R_0+h_0\le A R_1+h_1+L_0$ and
  $a_-R_1+h_1\le A R_0+h_0+L_1$.

Indeed, if $E\ne0$ the two positive terms in its first expression are bounded by $2^{L_0+L_1+\max(H_1,H_2)}$. Use (7), picking minimizers independently when $H_2\ge H_1$. If $E=0$, take logs in the equality of the two terms in its second expression and use $0\le\log K_i<L_i$. These cases may overlap.

Define
$$
 1000\Phi_i=1000H_i+699H_{i+1}+146H_{i+2}
       +18r_i+151r_{i+1}+37r_{i+2}.
$$

**Finite certificate.** The above constraints imply
$$
 \Phi_i\le2.800 H_i,\qquad r_{i+2}\le0.854\Phi_i,\qquad
 \Phi_{i+1}\le\beta\Phi_i,\qquad \beta=1.502 . \tag{9}
$$

Here is the complete verification rule for the attached [multipliers](multipliers.json). In [potential.py](potential.py) each row $v$ means $v\cdot x\le0$, in the order $H,r,L,m$ with respectively $s,s,s-1,s-1$ entries. Use $s=3$ for the first two conclusions and $s=4$ for the third. Multiply rows of (8) and each case by $10^5$, putting a difference of left and right on the left. Include both directions of the equality. Use the rows in the order of the code. For each of $6+6+6^2$ choices put the desired inequality in the same form with row $g$, scaled by $10^6$. The checker verifies
$$
 \lambda_j\in\mathbb Z_{\ge0},\qquad \sum_j\lambda_j v_j\ge10^9 g
 \quad\text{coordinatewise}.
$$
Dot with $x\ge0$. This proves (9) for **real** heights. A floating point optimizer was used only to discover weights and multipliers. Each inequality can be checked by integer additions and multiplications. Repeated indices on short cycles cause no problem since the inequalities hold even without periodic identifications.

For $s\ge1$ consecutive rises starting at height $H$ we therefore have
$$
 \sum_{i=0}^{s-1} r_i\le K(s)H,\quad K(1)=1,\quad
 K(s)=1+A+2.3912\,\frac{\beta^{s-2}-1}{\beta-1}\quad(s\ge2). \tag{10}
$$
Use $r_0\le H$, $r_1\le A H$, and $r_i\le0.854\cdot2.8\,\beta^{i-2}H$ for $i\ge2$. The increments of $K$ are increasing. This function is distinct from the gap integers $K_i$.

## 3. Count only the low starts at full weight

Write $u$ for the odd period, $n$ for the sum of exponents, $\Lambda=n\ln2-u\ln3>0$ and $R=\sum r_i$. Assume $c\le C$. Set $H_*=\log((x_*+1)/2)$. Call a start low when $H_i\le H_*+11$, and let $k$ count the low starts, $1\le k\le C$. Put
$$
 w=k+(C-k)2^{-11}.
$$

The key is to use **the same $k$** for two complementary inequalities.
$$
 x_*(1-e^{-\Lambda})\le2w,\qquad
 R\le [K(C-k+1)+k-1]\,(H_*+11\,{\bf1}_{k>1}). \tag{11}
$$

For the first, refine L1 of T0020. Temporarily index all odd inputs by $j=0,\dots,u-1$ as $x_j$, with $x_0=x_u=x_*$. Put $B_j=\sum_{\ell<j}a_\ell$ and $z_j=2^{B_j}/3^j$. Then $x_{j+1}z_{j+1}=x_j z_j+z_j/3$, so $x_*(e^\Lambda-1)=\sum_{j<u}z_j/3$ and $x_j z_j\le x_* e^\Lambda$. On a rise $z$ falls by $2/3$ at every step, giving a sum of inputs at most three times its entry value. On a gap $z$ falls backwards by at most $3/4$ per step, so the sum of its inputs is at most three times its exit value. Charge each rise and the preceding gap to the same start, using $x_u$ as the last exit. This gives
$$
 x_*(1-e^{-\Lambda})\le 2\sum_i x_*/y_i\le2w
$$
because a high start has $y_i+1>2^{11}(x_*+1)$. For the second part, cut the circle at the $k$ low starts. Each nonempty segment begins at height at most $H_*+11$, or exactly $H_*$ for $k=1$. Apply (10). Moving units from shorter segments of length at least two to the longest only increases the sum of the $K$ values. This proves (11).

Now use $1-e^{-\Lambda}\ge\Lambda/(1+\Lambda)$ and $x_*\ge X$. It follows that
$$
 \Lambda\le\frac{2w}{X-2w}<1/2<\ln2,\quad
 H_*\le\log\left(\tfrac12+w(1+1/\Lambda)\right),\quad
 (2-A)u<R+1 . \tag{12}
$$
The last inequality follows from $2u-R\le n=\alpha u+\Lambda/\ln2$. Here and below $C\le101$.

## 4. Closing the range

[exclude.py](exclude.py) checks (11)–(12) for all $k=1,\ldots,C$ and all $u<2^{120}$ by a one-sided Farey argument. For precision, start with $p/q=1/1<\alpha<n_0/u_0=2/1$. Repeatedly replace the bound on the same side as the mediant by that mediant. Retain every upper record, beginning with $2/1$.

For a current upper record $N/U$, just before it is replaced, let the lower bound be $p/q$. The next upper denominator is $U+q$. The two integer vectors $(N,U),(p,q)$ have determinant one. If $0<u<U+q$ and $n-\alpha u>0$, write $(n,u)=a(N,U)+b(p,q)$ over the integers. Necessarily $a\ge1$ since $a\le0$ would force $b>0$ and negative error. Then $b\le0$ by the denominator bound. Thus $\Lambda\ge N\ln2-U\ln3$. This works for unreduced fractions as well.

Compute rigorous natural log bounds using the first 190 terms of $2\sum_{j\ge0}t^{-2j-1}/(2j+1)$ for $t=3,2$ respectively. The tail is at most the first omitted term times $t^2/(t^2-1)$. Round outwards in units of $10^{-100}$ and require an unambiguous sign for every comparison. For each upper record use its positive lower bound $\lambda$ on $\Lambda$. If the cap in (12) is smaller than $\lambda$, discard that interval. Otherwise round the second bound of (12) with $\lambda$ upwards to quarter bits using the integer bit length of the floor of the fourth power of the argument. Use this upper bound in (11). The necessary inequality $(2-A)U<R_{\rm upper}+1$ fails throughout.

| $X$ | $C$ | $(k,U)$ cases discarded by gap | discarded by length | smallest $(2-A)U/(R_{\rm upper}+1)$, rounded down | minimizing $(k,U)$ |
|---|---:|---:|---:|---:|---|
| $2^{33}$ | 36 | 1,433 | 5,695 | 1.025614 | $(1,397573379)$ |
| $2^{71}$ | 100 | 9,345 | 10,455 | 1.183821 | $(1,205632218873398596256)$ |

There are 198 upper records below the cutoff. For the infinite tail apply [Lagarias, Lemma 2.2(1), eq. (2.4)](https://arxiv.org/pdf/math/0512006#page=10) as in [C](APPLICATIONS.md). Since $n\le2u$, it gives $\Lambda>1/(1200(2u)^{14})$. Consequently $H_*\le40+14\log u$ by (12), using $w\le101$. Use (10) directly from the minimum. For $2^j\le u<2^{j+1}$ we would need
$$
 (2-A)2^j<K(C)(40+14(j+1))+1.
$$
This fails by exact comparison at $j=120$ and the left side doubles at each subsequent step while the right side grows by less than a factor two. This completes the proof.

## 5. Reproduction and limits

Run `python3 exclude.py` here with Python 3.10 or later. It checks all 48 implications and both tables, including the tail base. Optional `python3 potential.py --regenerate` uses NumPy and SciPy to search for another certificate. Its output must pass the same exact check. The optimizer is not needed to reproduce the theorem.

The comparison as implemented leaves cases open at $C=37$ and $C=101$ for the respective minimum hypotheses. It is not a classification of integer cycles. The determinant itself works for both signs and large denominators. The small denominator, lower bound on the minimum and positive sign enter the quantitative exclusion. Replacing an unnormalized integer by a rational in (7) without its denominator would be invalid.
