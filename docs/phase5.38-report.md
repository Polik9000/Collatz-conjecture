# Phase 5.38 — Descent between the ends of rising runs

**Verdict: Outcome C, no-go. Collatz remains open.** Neither divergence nor nontrivial cycles are excluded. The return map F on peaks is exactly the run successor of 5.15, read in the order $3p+1$. Trimming a peak only moves a power of two into the next step, and over any block it telescopes to an endpoint factor in $\{1/2,1,2\}$. So the F route is an index shift of the 5.15 cocycle.

The new proved statement is a lag bound in the P order (Theorem A). Let $y=U(p)$ with $p=(4y-1)/3$ and $3\mid y-1$, and put $D=v_3(y-1)$. Then no member of P at or below p, other than p itself, enters the initial climb from y at site i after $r\ge1$ steps with $r-i\le D$. In 5.37 the same kind of bound needs $3\mid n$, and such n are never U-images. Here it comes back at the other ternary pole, the fixed point 1.

Consequence (Theorem B): for every D and J there are infinitely many $p\in P$, in explicit progressions, with $F^j(p)>p$ for $j\le J$. For these p, no side branch of length at most D enters any state up to the J-th return at a P-member below p. These survivors are **finite realizers that change with (D,J)**. Each fixed one eventually descends. The missing statement is exactly the disjunction for one fixed p.

## 1. Base and scope

Base: main `7b2871b76b5bb9b7b395f56457e3ded3dce403df`, the merge of PR #41. The only open PR is #8 (Phase 5.6, archived), and it does not touch this topic. Read: [5.37](phase5.37-report.md) and its verifier, [5.15 §1](phase5.15-report.md) for the run identities, [5.26 §§2–4](phase5.26-report.md) for the unfinished excursion, and [5.35 §§1,3](phase5.35-report.md) for the merger examples and the inverse-word test. Exact integer arithmetic is used throughout.

There are two clocks: the **return index** j counts applications of F, and the **U-time** $T_j=\sum_{i<j}k_i$ counts odd steps. A third count, the length r of an incoming side word, is kept separate from both.

## 2. Reduction to P

Write $a(x)=v_2(3x+1)$ and $U(x)=(3x+1)/2^{a(x)}$ on positive odd x. A peak has $a\ge2$, which means $x\equiv1\pmod 4$.

**Peaks.** From odd y with $\ell=v_2(y+1)-1$, the identity $U(x)+1=\tfrac32(x+1)$ holds whenever $a(x)=1$. So $x_i=(3/2)^i(y+1)-1$ for $i\le\ell$, and $x_\ell=q$ is the first peak, with q = y when ℓ = 0. At 1 we have ℓ = 0 and a(1) = 2.

**Trimming.** If $a(q)\ge4$ then $16\mid 3q+1$, so $q\equiv5\pmod{16}$ and $(q-1)/4$ is a positive odd integer. Also $3(q-1)/4+1=(3q+1)/4$, so the trimmed number has the same U-image and exponent $a(q)-2\ge2$. Iterating gives $c(q)$ with $a(c(q))\in\{2,3\}$ and $3c(q)+1=(3q+1)/4^h$, where $h=\lfloor(a(q)-2)/2\rfloor$. Multiples of three are kept in P.

**Induction.** Every orbit shares its tail with $c(q)\in P$. If every $p\in P$ with $p>1$ has a smaller member of P in its component (orbits that meet, with any clocks), then strong induction on P shows that all of P reaches 1, and with it every positive integer. If some orbit escapes or enters a nontrivial cycle, the least nonconvergent $p\in P$ has no smaller member of P in its component. A smaller member would converge, and the two orbits share a tail.

**The order.** U maps P bijectively onto the odd w with $3\nmid w$. The inverse is $p=(2^{\alpha(w)}w-1)/3$, with $\alpha(w)=2$ for $w\equiv1$ and $\alpha(w)=3$ for $w\equiv2\pmod3$. Put $\kappa(w)=2^{\alpha(w)}w=3p+1$. So **any** odd x with $3\nmid x$ in the component yields a member of P with $3m+1=\kappa(x)\le8x$. A smaller arbitrary seed helps exactly when $\kappa(x)<3p+1$. A seed with $3\mid x$ has no predecessors and helps only through its forward orbit.

## 3. The exact test and the block identity (task 1)

Let $\rho_0=U(p)$, $e=a(p)$, and let $(k,g,u,\rho_1)$ be the 5.15 edge: $k=v_2(\rho_0+1)=\ell+1$, $u=(\rho_0+1)/2^k$, $g=v_2(3^ku-1)$ and $\rho_1=(3^ku-1)/2^g$. The raw peak is $q=2\cdot3^\ell u-1$ with $a(q)=1+g$, so $h=\lfloor(g-1)/2\rfloor$ and

$$F(p)=\frac{2(3^ku-1)/4^h-1}{3},\qquad U(F(p))=\rho_1,\qquad a(F(p))=\begin{cases}2&g\text{ odd}\\3&g\text{ even}\end{cases}.$$

Indeed $\rho_1\equiv-2^{-g}\pmod 3$, and $g=2h-1+a(F(p))$. So F is conjugate to the run successor, $F^j(p)=c(q_j)$ where $q_j$ is the j-th peak of the genuine orbit, and its iterates track the genuine orbit exactly from $U(q_j)$ on.

**Test.** $F(p)<p$ holds if and only if $2(3^ku-1)<4^h\,2^e(2^ku-1)$.

**Block of j returns.** Let $K=T_j$, let S be the total U-exponent and let R be the U-word remainder, so that $\rho_j=(3^K\rho_0+R)/2^S$. Write $a_i=a(F^i(p))$. Then
$$3F^j(p)+1=2^{a_j}\rho_j,\qquad F^j(p)<p\iff 2^{a_j}(3^K\rho_0+R)<2^{S+a_0}\rho_0 .$$
The factor $4^{-h_i}$ removed at return i equals $2^{a_{i+1}-g_i-1}$. Over a block these factors telescope to $2^{a_j-a_0}$. Hence $F^j(p)<p$ is equivalent to $\rho_j<2^{a_0-a_j}\rho_0$: the plain 5.15 descent of run starts, up to a factor 2 at the endpoint. Nothing else survives the comparison with 5.15. The supplied chain $9\to17\to13\to1$ is $\rho$: $7\to13\to5\to1$, with $\kappa$: $28,52,40,4$.

**Compatibility (task 2).** The only coupling between consecutive transitions is $\rho_{i+1}\bmod 3$, which is fixed by the parity of $g_i$. Every finite list of pairs $(k_i,g_i)\ge1$ is realized by one class of $\rho_0$ modulo $2^{S+1}$. The ternary class is free by CRT. So no one-return or bounded-return lemma can hold: §5 realizes J returns above p for every J.

## 4. Theorem A: a P-order lag bound on the climb

**Theorem A.** Let $y>1$ be odd with $y\equiv1\pmod3$. Put $D=v_3(y-1)$ and $p=(4y-1)/3$, so that $a(p)=2$ and $U(p)=y$. Let $x_0,\dots,x_\ell$ be the climb from y. Suppose $m\in P$, $m\neq p$, and $U^r(m)=x_i$ with $r\ge1$ and $r-i\le D$. Then $m>p$.

*Remark (r = 0).* The bound $r\ge1$ is needed. If $\ell=0$ and $a(y)\in\{2,3\}$, then $y$ itself lies in P, $y<p$, and $U^0(y)=x_0$. Example: $y=13$, $p=17$, $D=1$. This case is harmless for the induction, because $y$ is then a smaller member of P in the component of p, so such a p is never the least nonconvergent one.

*Proof.* Put $P_b(v)=(2^bv-1)/3$. Let $b_1,\dots,b_r$ be the reverse letters, so $m=P_{b_r}\circ\dots\circ P_{b_1}(x_i)$ and $a(m)=b_r\in\{2,3\}$. An integral positive odd predecessor replays its exact exponent (5.35 §1).

If $i\ge1$ and $b_1=1$, then $P_1(x_i)=x_{i-1}$, so m enters site $i-1$ after $r-1$ steps with the same lag. Descend until $i=0$ or $b_1\ne1$. For $i\ge1$ we have $3^i\mid x_i+1$, so $x_i\equiv2\pmod3$, and integrality makes $b_1$ odd, hence $b_1\ge3$.

Let $v_j(t)$ be the formal chain from $x_i(t)=(3/2)^i(t+1)-1$, a real affine function of t. Then $v_r(t)=L(t)=A(t+1)-C$ with
$$A=2^{S}3^{i-r}2^{-i},\qquad C=(2^S+R)/3^r,\qquad R=\sum_{j=1}^r3^{j-1}2^{b_{j+1}+\dots+b_r},$$
and $L(y)=m$.

*Integrality at t = 1.* We have $v_j(y)-v_j(1)=2^{S_j}(3/2)^i(y-1)/3^j$, and its 3-adic valuation is at least $i+D-j\ge0$ for $j\le r\le i+D$. Its numerator $2^{S_j+1-i}3^i-2^{S_j}-R_j$ is an integer once $S_j\ge i-1$: always when i = 0, and for $j\ge i-3$ when $b_1\ge3$. So such $v_j(1)$ are integers.

*Size.* If i = 0 then $v_0(1)=1$. Integral $P_b$ images of positive integers are positive integers, so every $v_j(1)$ is a positive integer.

If $i\ge1$, compare with the baseline $P_1^j(x_i(t))=x_{i-j}(t)$. We have $P_b\ge P_1$ on positives, $P_3(x)=4P_1(x)+1$ and $P_1(4v+1)=4P_1(v)+1$. Hence $v_j(t)\ge4x_{i-j}(t)+1$ for $j\le\min(i,r)$, at both t = 1 and t = y. If $r<i$, then $m\ge4x_{i-r}(y)+1>4y>p$ and we are done. Otherwise $v_i(1)\ge5$ is an integer, and $v_i(1),\dots,v_r(1)$ are positive integers.

*Rigidity at 1.* Suppose $L(1)=1$. Going forward, $v_j=(3v_{j+1}+1)/2^{b_{j+1}}$ in positive integers, starting from 1, gives only the values 1 and 2. A 2 cannot be followed by anything, since $7/2^b$ is not an integer. For $i\ge1$ this contradicts $v_i(1)\ge5$. For i = 0 every letter equals 2, so $A=(4/3)^r$, and $A\ge4/3$ because $r\ge1$.

*Comparison.* Both $L$ and $p(t)=(4t-1)/3$ are affine, and $p(1)=1$. Hence
$$m-p=(L(1)-1)+(A-4/3)(y-1).$$
If $A>4/3$, this is positive because $L(1)\ge1$ and $y>1$. The equality $A=4/3$ forces $r=i+1$ and $S=i+2$. That rules out $i\ge1$, because $S\ge r+2$ there, and leaves the single word (2), which gives m = p.

If $A<4/3$: each letter is at least 1, so $R\ge3^r-2^r$ and $2^S\ge2^r$, which gives $C\ge1$. Then $L(1)<8/3-1$, so $L(1)=1$. By rigidity, either $i\ge1$, which is impossible, or $A=(4/3)^r\ge4/3$ (here $r\ge1$ is used), a contradiction. ∎

**Comparison with 5.37.** 5.37 proves $k-i>v_3(n)$ for $3\mid n$ and $m<n$, using two evaluations at $t=0,-1$. Starts divisible by three are never U-images, so the reduction to P might seem to escape that obstruction. Theorem A shows it does not. The 3-adic point 1 (the fixed point) replaces 0. One evaluation plus forward rigidity replaces the pair. The comparison uses the P order, a factor $4/3$ above y, so more sources count as smaller. In exact searches the smallest excess of lag over D attained by a P-member below p was 2, at y = 103, m = 121, r = 3. Sharpness is not claimed.

The hypothesis $y\equiv1\pmod3$ is needed. If $a(p)=3$, then $x'=(2y-1)/3$ is an integer, and when $3\nmid x'$ its member of P is $m\le(16y-11)/9<p$. So **the least nonconvergent p has $a(p)=2$, or $U(p)\equiv5\pmod9$.** Example: p = 1661 needs four returns of F, but $553\to415\to623=U(1661)$ is a side branch below it.

## 5. Theorem B: no finite rule closes the induction (tasks 3–4)

**Theorem B.** Fix $D,J\ge1$, $\ell\ge D+2$ and $k_*\ge2$. Let W be the U-exponent word $1^\ell 2\,(1^{k_*-1}2)^{J-1}$, with length n and sum S, and let $R_W$ be its forward remainder. For every odd $z\equiv(R_W+3^n)2^{-S}\pmod{3^{n+D}}$, the number $y=(2^Sz-R_W)/3^n$ is a positive odd integer with word W and $y\equiv1\pmod{3^D}$. For each such $y>1$, the number $p=(4y-1)/3$ satisfies:

1. $F^j(p)>p$ for $1\le j\le J$;
2. no $m\in P$ with $m<p$ has $U^r(m)=U^s(y)$ for any $r\le D$ and $0\le s\le n$. This includes entries at y, at every interior rising site, at each raw peak, at each $U(q_j)$, and through p itself.

*Proof.* Each reverse division is integral by reduction modulo successive powers of three (5.35 §1), and it replays the exact exponent. $R_W$ is odd, so y is odd. The congruence gives $2^Sz-R_W\equiv3^n\pmod{3^{n+D}}$.

For (2): the climb sites follow from Theorem A, since $r\le D$ gives lag at most D. Every later state is at least $\rho_1$, because runs with $g=1$ and $k_*\ge2$ satisfy $\rho'+1>\tfrac98(\rho+1)$ and climbs increase. Also $\rho_1+1>\tfrac34(3/2)^\ell(y+1)$. Since $P_b(v)+1\ge\tfrac23(v+1)$, any such entry has $m+1\ge(2/3)^D\tfrac34(3/2)^\ell(y+1)\ge\tfrac{27}{16}(y+1)>p+1$.

For (1): $3F^j(p)+1=\kappa(\rho_j)\ge4\rho_j>4y$. ∎

The verifier builds and checks one or two explicit starts for each of $(D,J)=(1,2),(2,3),(3,3),(4,2),(5,2),(6,2),(8,2)$. Examples are p = 28585 for (3,3) and p = 329747113 for (8,2). It runs an exhaustive exact inverse search from every state of the window.

**What the failure is.** These are *arbitrarily long finite families with changing origin*. For example, p = 28585 descends at $F^5=24449$. A rule with fixed D and J fails. A rule whose depth or window grows with p is not refuted. Density statements, a maximal observed delay, or the fact that each climb ends cannot fill that gap.

**Loops of the relaxed graph.** The edge $(k,g)=(2,1)$ is the run edge of the negative cycle $-5\to-7\to-5$. For every J, positive starts realize $(2,1)^J$: they are congruent to $-5$ modulo $2^{3J}$, and after the first return $\kappa$ grows by about $9/8$ at each return. A rank that depends only on binary residues of the current run start must be constant along these stretches. The only state that repeats this edge forever is the negative integer $-5$, so the loop does not affect the positive target. The fixed point $F(1)=1$ is the edge $(1,1)$ and is excluded by $p>1$.

## 6. Experiments (task 5)

The independent checker in §0 of the verifier uses plain division loops. It tests the closed formula for F, the identity $\kappa(U(p))=3p+1$, the block identity and endpoint telescoping on 6,702 random returns, Theorem A by brute-force forward iteration and by inverse search for $D\le8$, and Theorem B.

| item | value |
|---|---|
| worked increasing transition | $F(9)=17$ (κ 28 → 52) |
| later recovery | $F(17)=13$, $F(13)=1$ (raw peak 5) |
| P-order delay below $10^6$ | maximum $j=41$ at $p=889833$; $\kappa$ peaks at $3\cdot822716801+1$ and it lands at 282729 |
| delay histogram ($j=1..8$) | 133822, 27439, 9714, 5235, 3335, 2279, 1564, 1050 |
| side branch beats F | p = 1661 (needs j = 4), branch member 553 |
| hardest survivor of the (D, J) rule | Theorem B family, e.g. (8,2): 329747113 |

The census was recomputed by a separate bit-operation implementation, with the same maximum.

## 7. The attempted proof and where it stops

The plan was to prove, for every $p>1$ in P, either $F^j(p)<p$ or a side branch below p. The F half is the 5.15 descent up to a factor 2 (§3). For the side-branch half, the natural strengthening — a uniform bound on depth, lag or window — is **false** (Theorems A and B). The first unproved step is the statement for one fixed p: that its component contains an odd $x$ with $3\nmid x$ and $\kappa(x)<3p+1$. No rank was found that decreases on every surviving transition.

## 7a. Pro studenta (česky)

Collatzova úloha: liché číslo x nahradíme číslem 3x+1 a pak ho dělíme dvěma, dokud je sudé. Tvrdí se, že tak vždy dojdeme k 1. Pokud by to neplatilo, existovalo by nejmenší „špatné“ číslo. Abychom došli ke sporu, stačí v jeho „rodině“ (čísla, jejichž cesty se někdy potkají) najít menší číslo. Ukázali jsme, že přeskakování z vrcholu na vrchol je jen jiný zápis známé posloupnosti. Pak jsme dokázali, že když dává y−1 při dělení velkou mocninou tří zbytek 0, nemůže se do začátku stoupání z y krátkou cestou připojit žádné menší číslo. Taková čísla navíc umíme sestrojit tak, že se po libovolně dlouhou, ale konečnou dobu nic menšího neobjeví. Žádné pevné pravidlo „podívej se o D kroků zpět a J návratů dopředu“ tedy nestačí. Pro každé jednotlivé číslo to ale nic nevyvrací a hypotéza zůstává otevřená.

[Replayable verifier](../results/phase5.38/verify.py). Run with Python 3 and assertions enabled. It also prints the census bound passed as its argument; the default is $2\cdot10^5$, and the table above uses $10^6$. The 5.37 verifier and the 109 repository tests (`PYTHONPATH=src pytest`) pass on this base.
