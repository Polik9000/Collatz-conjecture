# C4. Lower bounds on the time needed to see a potential drop

**Claim type.** A limitation of a class of proof methods. All statements are elementary and concern actual positive starts. Nothing here proves that any orbit is infinite without returning.

## 1. Target and result

A proposed universal induction might use a real-valued rank $V(x)=\log_2 x+o(\log x)$, with an adaptive search for the first strictly lower value. Such a function tends to infinity, so its bounded sublevel sets on the positive integers are finite. If every sufficiently large state had some finite drop and the remaining finite set reached 1, induction on these sublevel sets would suffice. Define

$$
\tau_V(x)=\inf\{j\ge1:V(T^j x)<V(x)\},
$$

with value infinity on an empty set. Bounded corrections in any fixed system of residues, phases or finite states determined by the current integer are included. Put $\alpha=\log_2 3$.

**Theorem A.** For every such $V$ and $1<c<\alpha$, letting $A_c(X)$ count positive $y\le X$ with $\tau_V(y)>c\log_2 y$,

$$
\liminf_{X\to\infty}\frac{\log_2 A_c(X)}{\log_2 X}
\ \ge\ H_2(c/\alpha).
\tag{10}
$$

Here $H_2$ is binary entropy in bits. In particular no adaptive choice of the stopping time can give a strict drop everywhere within this budget.

**Theorem B.** If the correction is $o(\log_2\log_2 x)$, then

$$
\limsup_{y\to\infty}
\frac{\tau_V(y)-\alpha\log_2 y}{\log_2\log_2 y}\ \ge\ \alpha. \tag{11}
$$

For a bounded correction the constructed sequence satisfies $\tau_V(y)\ge\alpha\log_2 y+\alpha\log_2\log_2 y-O_V(1)$. Thus even a budget of $\alpha\log_2 y$ plus any fixed constant fails for these ranks. These are lower bounds only.

## 2. Many obstructing starts

Fix a rational $\rho=l/k$ strictly between $c/\alpha$ and 1, with $k$ fixed. For $m$ a multiple of $k$, take length-$m$ words formed by concatenating blocks of length $k$, each with exactly $l$ ones. Their number is $\binom{k}{l}^{m/k}$. Each word is realized by a unique $x\in[2^m,2^{m+1})$. Indeed two integers with identical first $m$ parities differ by a multiple of $2^m$ by affine differencing. There are exactly $2^m$ integers and $2^m$ words.

In the first $i\le m$ steps at least $\rho i-k$ inputs are odd. Positivity of the affine remainder yields

$$
\log_2 x_i\ge m+(\alpha\rho-1)i-\alpha k,\qquad
\log_2 x_m\ge \alpha\rho m.
$$

A strict rank drop could occur in the first few steps in spite of eventual growth. To remove this problem, choose $i_*$ minimizing $V(x_i)$ over $0\le i\le m$, breaking ties toward the earliest index. All logarithms here are between $m-O_k(1)$ and $O(m)$ by $T(x)+1\le(3/2)(x+1)$. The correction is therefore uniformly $o(m)$. Since $V(x_{i_*})\le V(x)$ and $\alpha\rho>1$, we have $i_*=o(m)$ and $\log_2 y=m+o(m)$ for $y=x_{i_*}$.

Choose $c<c'<\alpha\rho$. Past $m$ every step retains at least half the previous value. Through time $\lfloor c'm\rfloor$ the log height is at least $(1+\alpha\rho-c')m$ on this later segment. Thus uniformly there is no rank drop from the pivot through that time. In particular $\tau_V(y)>c\log_2 y$ eventually.

A point has at most two one-step predecessors. Hence each pivot accounts for at most $\sum_{i\le o(m)}2^i=2^{o(m)}$ starting words, using the uniform bound on $i_*$. For each large $X$ and fixed $\epsilon>0$ take $m$ the largest multiple of $k$ below $\log_2 X/(1+\epsilon)$. All pivots lie below $X$ eventually. Let $\epsilon$ decrease to zero, then let rational block proportions approach $c/\alpha$ from above with $k\to\infty$. Stirling's formula gives (10). No independence along an orbit was used.

## 3. At the endpoint of the logarithmic range

For $d\ge5$ choose $2^{d-2}\le m<2^{d-1}$ with $3^m\equiv-7\bmod 2^d$. Such a choice exists. The powers of $9$ are all the units congruent to 1 modulo 8, since $v_2(9^{2^j}-1)=j+3$ by squaring. Their order is $2^{d-3}$ and $-7$ is in that class. Double the exponent and add $2^{d-2}$ to its least even representative.

Start at $x=2^m-1$. There are $m$ consecutive odd inputs, ending at $3^m-1\equiv-8\bmod 2^d$. Three halvings now give a state congruent to $-1\bmod 2^{d-3}$, forcing at least $d-3$ more odd inputs. At $t=m+d$ the odd count is exactly $m+d-3$. Hence for **every** $t\ge m+d$,

$$
\log_2 x_t\ge\log_2 x+\alpha(m+d-3)-t.
$$

Choose the minimizing pivot up to $m$ as before. Here the exact initial climb satisfies $x_i+1=(3/2)^i2^m$, so $i_*=o(\log m)$ and $\log_2 y=m+o(\log m)$. With bounded corrections both errors are $O_V(1)$. From $m$ through $m+d$ the log height is at least $\alpha m-O(1)$ by the three halvings and subsequent climb.

For precision, let $E_m$ bound the absolute correction on $[2^{m-2},2^{4m}]$. It is $o(\log m)$ under (11). Through $H=\lfloor\alpha(m+d-3)-2E_m-2\rfloor$ all states from time $m+d$ stay in that range by the displayed lower bound and the universal one-step upper bound. Their ranks exceed $V(x)$ and hence the pivot rank. So $\tau_V(y)>H-i_*$. Since $d=\log_2 m+O(1)$ this proves (11), including the bounded-error form. The inputs vary with $d$.

## 4. Finite tests, comparison and limitation

In [experiments.py](experiments.py) the concrete correction is $V(x)=\lfloor\log_2 x\rfloor+(x\bmod5)-2$. The comparison rank is $\log_2 x$. Counts below require **no** strict drop during any of the first $H$ shortcut steps.

| Starts | $H$ | Log rank | Corrected rank |
| --- | ---: | ---: | ---: |
| 256 to 511 | 11 | 14 | 15 |
| 4,096 to 8,191 | 16 | 129 | 175 |
| 65,536 to 131,071 | 21 | 1,444 | 1,741 |

At $m=16$, restricting to four ones-count-three quartets gives all 256 words and only 228 distinct pivots. This checks why the multiplicity argument matters. The ten congruence examples $5\le d\le14$ are checked with integers. At $d=14$ the start $2^{5294}-1$ cannot drop below itself through step 8,408 by the certified odd count. This is a finite lower bound on first descent, without any conclusion about its ultimate fate from this test.

[Phase 5.39](../../../docs/phase5.39-report.md) concerns smaller-source mergers in the return clock of a special set. [Applegate–Lagarias](https://arxiv.org/abs/math/0103054) bound **total** stopping time from below on infinite families. Here the event is first strict decrease of an arbitrary asymptotically logarithmic rank in the shortcut clock. The classical parity bijection and the initial run formula are old. The uniformity over ranks after moving to a minimizing pivot, the counting exponent and the endpoint correction are the features to check for duplication.

**Next test.** Can a longer forced post-climb schedule raise the coefficient in (11), or can one prove a larger leading coefficient for infinitely many starts? A finite residue search does not answer either. The present obstruction gives no upper bound, and does not cover ranks with genuinely different growth, path-dependent memory, or unlimited time to seek descent.
