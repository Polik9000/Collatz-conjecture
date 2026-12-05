# Phase 5.23 — 2-adic empirical measures and atomic concentration at −1

**Outcome C — NO-GO.** The empirical-measure identity (C) is correct. The supremum is a maximum. On one fixed positive orbit,
$$\lim_{D\to\infty}\limsup_{N\to\infty}\frac{H_D(N)}N=\max_{\mu\in\Omega(n)}\mu(\{-1\}),$$
so the fixed-depth target (B) is equivalent to the atomic target (D), and (A) is equivalent to the vanishing of every atom at $-1$, which is strictly stronger. The atomic bound (D) itself remains **unproved**.

**The no-go, stated precisely (Theorem 6).** There are points $x\in\mathbb Z_2\setminus\mathbb Z$ whose empirical measures *converge* to $\delta_{-1}$, so $\Omega(x)=\{\delta_{-1}\}$, and whose formal marked fraction at depth $d_N$ tends to one. They violate (D) maximally and also violate the Phase 5.22 requirement at the formal level. Yet they satisfy each of the following:

1. every limit measure is $T$-invariant, as it is for every point of $\mathbb Z_2$;
2. any *closed* condition on the source that holds for all positive integers also holds for them, because $\mathbb N$ is dense in $\mathbb Z_2$;
3. for every $N$ and $D$, a positive integer reproduces exactly:
   - their first $N+D$ parities, equivalently the residue of the source modulo $2^{N+D}$;
   - the marked counts $H_D(M)$ for $M\le N$ (Theorem 6(a)).
   Real heights are **not** reproduced, and the realizing integer changes with $N$;
4. the drift inequality $\int\varphi\,d\mu\ge0$ holds for every limit measure;
5. the formal-level, window, crossing and energy constraints of 5.18–5.22 hold for the empty prime pool $S=\varnothing$ (for $S\neq\varnothing$ the adjusted level needs odd-prime valuations, which are undefined at these non-integral points). The integer-height bound 5.22 (1) is not included.

Hence no argument whose only inputs are items 1–5 can prove (D) or the Phase 5.22 requirement. The no-go is limited to these listed ingredients. It does not determine which further property a successful proof must use.

**Category and measure are separately inconclusive** (Theorem 6(b)):
- The sources with $\delta_{-1}\in\Omega(x)$ form a dense $G_\delta$ set, which is comeagre and Haar-null.
- The sources with $\Omega(x)=\{\delta_{-1}\}$ form a dense but **meagre** set.
- The sources compatible with the drift inequality also form a meagre set. So Baire-generic sources violate the drift constraint, and the witnesses above are not generic.
- Haar-almost every source has atom zero.

$\mathbb N$ is countable, so it is both meagre and Haar-null, and none of these facts decides anything about positive integers.

As a by-product we prove an exact flux and layer-cake identity, a structure theorem for atoms of invariant measures, and a drift bound for atoms at contracting cycles.

## 1. Baseline, hypotheses and notation

The baseline is `main` at `aef84f9b6a4d7eb51955c80b80e4b4ed72e2809d`, the merge of PR #26 (Phase 5.22). This was verified by fetching `origin/main`. Constants $c=2\log_3 2-1$, $d_N$, $Q$ and $W$ are exactly those of [5.22 §1](phase5.22-report.md). No Phase 5.22 proof is repeated.

$T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$, on $\mathbb Z_2$. Fix one integer $n\ge1$ and put $x_t=T^t(n)$.

- **Hypothesis classes.** Statements marked *(every orbit)* need nothing else. Statements marked *(divergent)* assume $x_t\to\infty$, which for a positive orbit is equivalent to all states being distinct.
- **No dependence on $N$.** Nothing depends on $N$ beyond what is displayed. Constants may depend on $n$ only where this is said.
- **Measures.** $\nu_N=N^{-1}\sum_{t<N}\delta_{x_t}$ is the empirical measure, and $\Omega(n)$ is its set of weak-* accumulation points.
- **Sets.** $U_D=-1+2^D\mathbb Z_2$ and $E_D=-2+2^{D+1}\mathbb Z_2$. $E_D$ is the set of even inputs whose half lies in $U_D$, i.e. the *entries* into odd runs of length at least $D$.
- **Counts.** $H_D(N)=N\nu_N(U_D)$, $\delta_D(n)=\limsup_N H_D(N)/N$, and $e(x)=v_2(x+1)$ for $x\neq-1$.
- **Targets** (labels from the task statement): (A) $\lim_D\delta_D(n)=0$; (B) $\delta_{D_0}(n)<c/16$ for some $D_0$; (C) the identity $\lim_D\delta_D(n)=\sup_{\mu\in\Omega(n)}\mu(\{-1\})$; (D) $\sup_{\mu\in\Omega(n)}\mu(\{-1\})<c/16$. **Example 1** is the source $2^{m}-1$; **Example 2** is the dispersed schedule $k_i=i+2$ of [5.21 §4](phase5.21-report.md). Here $Q_\infty$ denotes Lagarias's parity-vector bijection; plain $Q$ keeps its Phase 5.22 meaning.
- **Run time.** $R_E(N)$ counts the times $t<N$ lying in a maximal odd run whose *full* length $k_i$ (completed beyond $N$ if necessary) is at least $E$. The run starting at $t_i<N$ has *clipped* length $\ell_i=\min(k_i,N-t_i)$, and $R^{\rm cl}_E(N)$ counts the times $t<N$ lying in a run with $\ell_i\ge E$. Only the run containing $N-1$, if it continues past $N$, has $\ell_i<k_i$; call it the *terminal* run.

## 2. Continuity and local structure of $T$ on $\mathbb Z_2$

**Lemma 1 (every $x,y\in\mathbb Z_2$).**

1. If $x\equiv y\pmod{2^{D+1}}$ then $T(x)\equiv T(y)\pmod{2^D}$. Hence $T$ is continuous. More precisely, $|T(x)-T(y)|_2=2|x-y|_2$ whenever $x\equiv y\pmod 2$.
2. The modulus loss is sharp: $T(2^{D+1})-T(0)=2^D$.
3. $T(-1)=-1$ and $T^{-1}\{-1\}=\{-1,-2\}$.
4. $T$ maps $U_D$ bijectively onto $U_{D-1}$, with $T(x)+1=\tfrac32(x+1)$.
5. $T^{-1}(U_D)=U_{D+1}\sqcup E_D$.

*Proof.* Write $y=x+2^{D+1}m$. The parities agree. Then $T(y)-T(x)$ equals $2^Dm$ in the even case and $3\cdot2^Dm$ in the odd case. Since $3$ is a 2-adic unit, this gives both the congruence and the norm identity; $m=1$ gives sharpness.

Now take $x$ with $T(x)\in U_D$.
- If $x$ is odd, $T(x)+1=3(x+1)/2\in2^D\mathbb Z_2$ iff $x\in U_{D+1}$.
- If $x$ is even, $x/2+1\in2^D\mathbb Z_2$ iff $x\in E_D$.

These two sets are disjoint by parity. The cases $D=0$ and $x=-1$ give the remaining claims. ∎

## 3. The empirical-measure reformulation

**Measures on $\mathbb Z_2$.** A Borel probability measure on $\mathbb Z_2$ is the same thing as a consistent family of probability vectors on the classes $a+2^D\mathbb Z_2$.

- **Extension.** A finitely additive set function on the clopen algebra is countably additive there: by compactness, a clopen set that is a countable disjoint union of clopen sets is a finite union. Carathéodory then extends it.
- **Weak-* convergence** is equivalent to convergence of every class mass. Indicators of classes are continuous, and locally constant functions are uniformly dense in $C(\mathbb Z_2)$ by uniform continuity.
- **Compactness and a metric.** The metric $\mathrm{d}(\mu,\nu)=\sum_D2^{-D}\max_a|\mu(a+2^D\mathbb Z_2)-\nu(a+2^D\mathbb Z_2)|$ induces this topology. A diagonal extraction over the countably many classes, followed by the extension above, shows the space is sequentially compact.

Consequently $\Omega(n)$ is nonempty and closed: it is the limit set of a sequence in a compact metric space.

**Theorem 2 (every orbit; parts (a)–(e) hold verbatim for any $x_0\in\mathbb Z_2$ in place of $n$, since positivity is never used).**

(a) Every $\mu\in\Omega(n)$ is $T$-invariant.

(b) For every $D\ge1$, $\delta_D(n)=\max_{\mu\in\Omega(n)}\mu(U_D)$, and the maximum is attained.

(c) $\delta_D(n)$ is nonincreasing in $D$, and
$$\lim_{D\to\infty}\delta_D(n)=\max_{\mu\in\Omega(n)}\mu(\{-1\}),$$
with the maximum attained.

(d) $\lim_D\delta_D(n)=\lim_{E\to\infty}\limsup_N R_E(N)/N$.

(e) (B) holds for some $D_0$ iff $\lim_D\delta_D<c/16$ iff (D) holds. (A) holds iff every $\mu\in\Omega(n)$ has $\mu(\{-1\})=0$.

(f) If (D) holds, then $\limsup_N H_{d_N}(N)/N\le\max_\mu\mu(\{-1\})<c/16$. The Phase 5.22 conclusion $Q\ge cN/4$ eventually then applies, for fixed $S$ and $r\ge2$, on a divergent orbit.

*Proof.*

**(a)** Fix a class $C$ modulo $2^D$. By Lemma 1, $T^{-1}C$ is a union of classes modulo $2^{D+1}$, so its indicator is continuous. Exactly,
$$\#\{t<N:x_t\in T^{-1}C\}=\#\{1\le t\le N:x_t\in C\},$$
so $|\nu_N(T^{-1}C)-\nu_N(C)|\le1/N$. Pass to the limit along the defining subsequence. Then $\mu\circ T^{-1}$ and $\mu$ agree on all classes, hence everywhere.

**(b)** Let $\mu\in\Omega$ with $\nu_{N_l}\to\mu$. Because $1_{U_D}$ is continuous, $\nu_{N_l}(U_D)\to\mu(U_D)$, so $\delta_D\ge\mu(U_D)$. Conversely, pick $N_l$ attaining the limsup and extract a convergent subsequence. Its limit $\mu$ lies in $\Omega$ and has $\mu(U_D)=\delta_D$.

**(c)** Monotonicity follows from $U_{D+1}\subset U_D$. Since $\{-1\}\subset U_D$, (b) gives $\delta_D\ge\mu(\{-1\})$ for every $\mu$ and every $D$, so $\lim\delta_D\ge\sup_\mu\mu(\{-1\})$.

For the reverse inequality, choose $\mu_D\in\Omega$ with $\mu_D(U_D)=\delta_D$, using (b). By compactness of $\Omega$, some subsequence $\mu_{D_j}\to\mu^*\in\Omega$. Fix $E$. For $D_j\ge E$,
$$\mu_{D_j}(U_E)\ge\mu_{D_j}(U_{D_j})=\delta_{D_j}\ge\lim_D\delta_D.$$
$U_E$ is clopen, so $\mu^*(U_E)\ge\lim_D\delta_D$. Continuity from above for the **single** measure $\mu^*$ then gives $\mu^*(\{-1\})\ge\lim_D\delta_D$. The supremum is therefore attained at $\mu^*$.

The exchange of limits is justified because one limit measure was extracted *before* letting $E\to\infty$. Equivalently, $\mu\mapsto\mu(\{-1\})$ is upper semicontinuous because $\{-1\}$ is closed, and an upper semicontinuous function attains its maximum on a compact set.

**(d)** Take a run with full length $k$, observed for $l=\min(k,N-t_i)$ inputs. Its marks are the first $(k-D+1)_+$ offsets, so it contributes $\min(l,(k-D+1)_+)$ to $H_D(N)$. This includes an initial run starting at $t=0$.
- Every mark lies in a run of length at least $D$, so $H_D\le R_D$.
- For $k\ge E\ge D$, $\min(l,k-D+1)\ge l(k-D+1)/k\ge l(E-D+1)/E$. Summing gives $H_D\ge\frac{E-D+1}ER_E$.

Take $E=D^2$. Both limsup sequences are nonincreasing, and $(D^2-D+1)/D^2\to1$, so their limits agree.

**(e)** The sequence $\delta_D$ is nonincreasing. Apply (c).

**(f)** Since $d_N\to\infty$, for each fixed $D_0$ we eventually have $U_{d_N}\subset U_{D_0}$, hence $H_{d_N}(N)\le H_{D_0}(N)$. Take the limsup and then let $D_0\to\infty$. The rest is [5.22 §3](phase5.22-report.md), quoted without proof. ∎

**The converse of (f) fails at the level of 2-adic orbits; on positive integer orbits it is merely unproved.** §5(e) gives an orbit in $\mathbb Z_2$ whose atom at $-1$ has mass 1 while $H_{d_N}(N)=0$ eventually. The measure reformulation discards the growth rate of the run lengths relative to $d_N$. So (D) is sufficient for the Phase 5.22 requirement but strictly stronger than it. A failure of (D) would not by itself defeat the Phase 5.22 route.

## 4. Exact structure: flux, layer cake and atoms

**Theorem 3 (flux and layer cake; every $x_0\in\mathbb Z_2$ with $x_0,x_N\neq-1$, in particular every positive orbit).** For $D\ge1$:
$$H_D(N)-H_{D+1}(N)=\#\{t<N:x_t\in E_D\}+[x_0\in U_D]-[x_N\in U_D], \tag{3.1}$$
$$H_D(N)=\sum_{j\ge D}\#\{t<N:x_t\in E_j\}+(e(x_0)-D+1)_+-(e(x_N)-D+1)_+. \tag{3.2}$$
For every $T$-invariant Borel probability measure $\mu$ on $\mathbb Z_2$,
$$\mu(U_D)=\mu(\{-1\})+\sum_{j\ge D}\mu(E_j). \tag{3.3}$$

*Proof.* Count $t<N$ with $x_t\in T^{-1}U_D$ in two ways. By Lemma 1(5) the count equals $H_{D+1}(N)+\#E_D$. By shifting time it equals $H_D(N)-[x_0\in U_D]+[x_N\in U_D]$. This proves (3.1).

Summing (3.1) over $D\le j\le J$ telescopes to (3.2), where $J\ge\max_{t\le N}e(x_t)$ (including $t=N$). Then $H_{J+1}(N)=0$ and $\#\{t<N:x_t\in E_j\}=0$ for $j>J$, and the boundary sums equal $(e(x_0)-D+1)_+$ and $(e(x_N)-D+1)_+$ exactly.

For (3.3), invariance gives $\mu(U_D)=\mu(U_{D+1})+\mu(E_D)$. Sum this from $D$ to $J-1$ and let $J\to\infty$; then $\mu(U_J)\downarrow\mu(\{-1\})$. ∎

**Interpretation.**
- Read through (3.3), the atom is exactly the part of $\mu(U_D)$ that the *frequencies of entries* cannot account for.
- On the orbit, (3.2) writes $H_D(N)$ as a sum over entries, each weighted by $(k-D+1)_+$, minus a clipping term. The clipping term can be of order $N$: the final run can have length $\asymp N$.
- For $\mu\in\Omega$ along $N_l$, each $\nu_{N_l}(E_j)\to\mu(E_j)$. An atom therefore arises exactly when time-weighted entries of unboundedly growing lengths escape every fixed $E_j$. The entry frequency of such runs is $o(1)$, but the time they occupy is not.
- This is the precise version of route R1 (return dynamics near $-1$). The first-return structure of [5.22 §2](phase5.22-report.md) is (3.1) read cluster by cluster. Kac-type identities for invariant measures add nothing, because $\delta_{-1}$ has return time one.

**Theorem 4 (atoms of invariant measures; every invariant $\mu$).**

1. Every atom of $\mu$ is a periodic point of $T$, and all points of one cycle carry equal mass.
2. $\mu$ gives mass zero to every point of the backward orbit of a cycle outside the cycle. In particular $\mu(\{-2\})=0$.
3. $\mu-\mu(\{-1\})\delta_{-1}$ is invariant.

*Proof.* Invariance gives $\mu(\{Tx\})=\mu(T^{-1}\{Tx\})\ge\mu(\{x\})$, so masses do not decrease along forward orbits. Only finitely many points have mass at least $m>0$. Hence the forward orbit of an atom is finite, and the atom is eventually periodic. Let $C$ be the cycle it reaches. Summing invariance over $C$ gives $\mu(T^{-1}C\setminus C)=0$.

Suppose the atom $x$ is not periodic. Choose the least $a$ with $T^ax\in C$. Then $T^{a-1}x\in T^{-1}C\setminus C$, and this point has mass at least $\mu(\{x\})>0$, which contradicts $\mu(T^{-1}C\setminus C)=0$. So $x$ is periodic.

Around a cycle the masses do not decrease, so they are equal. Applying the same argument to points mapping into $C$ in several steps proves part 2. Part 3 follows because $\delta_{-1}$ is invariant. ∎

**Theorem 5 (drift; divergent).** Let $\varphi(x)=\log3\cdot[x\text{ odd}]-\log2$. Then $\int\varphi\,d\mu\ge0$ for every $\mu\in\Omega(n)$, and in particular $\mu(1+2\mathbb Z_2)\ge\log_32$.

For a cycle $C$ of period $p$ with $q$ odd points and $\kappa_C=\log2-(q/p)\log3>0$ (a *contracting* cycle), the total masses $M_C$ satisfy
$$\sum_C M_C(\log\tfrac32+\kappa_C)\le\log\tfrac32.$$
Examples:
- The fixed point $0$: $\mu(\{0\})\le1-\log_32\approx0.369$.
- The cycle $\{1,2\}$: $M\le\log(9/4)/\log3=1-c\approx0.738$, using $(9/4)(4/3)=3$.

The expanding cycles $\{-1\}$, $\{-5,-7,-10\}$ and the 11-cycle through $-17$ have $\kappa<0$, so no bound arises for them.

*Proof.* $x_N=n\prod_{t<N}T(x_t)/x_t$, so
$$\log x_N=\log n+\sum_{t<N}\varphi(x_t)+\sum_{t<N,\ x_t\text{ odd}}\log(1+1/(3x_t)).$$
Divergence is used only here: the states are distinct positive integers, so the last sum is at most $\tfrac13\sum_{m\le N}1/m$. (It is genuinely needed: on the cycle $\{1,2\}$ this correction exactly cancels the negative drift.) Since $\log x_N\ge0$ for every positive integer, $N\int\varphi\,d\nu_N\ge-\log n-O(\log N)$. Now $\varphi$ is continuous, so the inequality passes to every $\mu\in\Omega$.

By Theorem 4, $\mu$ is the sum of uniform measures of mass $M_C$ on its atom cycles plus a remainder, and $\varphi\le\log(3/2)$ everywhere. Atoms on expanding cycles have $\int\varphi\le\log(3/2)$ like everything else, so they are absorbed into the remainder. Rearranging $\int\varphi\,d\mu\ge0$ with the sum over contracting cycles only gives the cycle bound. ∎

The odd-density bound is Lagarias's (2.31) in [the audit](phase5.23-literature-audit.md). Its measure form and the cycle bound are elementary consequences. The key point for this phase is negative: $\varphi(-1)=\max\varphi$. Divergence *favours* mass near $-1$, and every real-size constraint of drift type is satisfied by $\delta_{-1}$.

## 5. The no-go theorem

**Theorem 6.**

**(a) Finite realizability (every $x\in\mathbb Z_2$).** Let $n'$ be the least positive representative of $x$ modulo $2^{N+D}$. Then $H^{n'}_D(M)=H^x_D(M)$ for all $M\le N$.

*Proof.* A mark at $t<N$ depends only on the parities at times $\le t+D-1\le N+D-2$. By Terras's bijection, the first $j$ parities depend only on the class modulo $2^j$. ∎

*Scope of (a).* Only three things transfer from $x$ to $n'$:
- the first $N+D$ parities, i.e. the finite parity word;
- the residue modulo $2^{N+D}$, i.e. finite residue observations;
- the marked counts $H_D(M)$ for $M\le N$. Applied at depths $D'\le D$, the same argument also gives $H_{D'}(M)$ for $M\le N$.

Real heights do not transfer. The integer $n'$ can be as large as $2^{N+D}$. Its actual heights, levels $\log x_t$ and prime valuations are not determined by $x$, and $x$ itself has no real height. Height statements such as 5.15 or 5.22 (1) are therefore not claimed to transfer. The source $n'$ also depends on $N$.

**(b) Genericity.** Let $\mathcal A_1=\{x\in\mathbb Z_2:\delta_{-1}\in\Omega(x)\}$ and $\mathcal A_0=\{x:\max_{\mu\in\Omega(x)}\mu(\{-1\})=0\}$.

- $\mathcal A_1$ is a dense $G_\delta$, i.e. comeagre, and has Haar measure $0$.
- $\mathcal B_1=\{x:\Omega(x)=\{\delta_{-1}\}\}=\{x:\nu^x_N\to\delta_{-1}\}\subsetneq\mathcal A_1$ is dense and **meagre**.
- $\mathcal P=\{x:\int\varphi\,d\mu\ge0\ \text{for all }\mu\in\Omega(x)\}$, the drift-compatible sources, is meagre and contains $\mathcal B_1$.
- $\mathcal A_0$ has full Haar measure.
- Every positive integer with a non-divergent orbit lies in $\mathcal A_0$.

*Proof.*

*The $G_\delta$ description.* By Theorem 2(c),
$$x\in\mathcal A_1\iff\max_\mu\mu(\{-1\})=1\iff\forall D,m\ \exists N\ge m:\ \nu^x_N(U_D)>1-1/m.$$
The condition $\nu^x_N(U_D)>1-1/m$ depends only on $x$ modulo $2^{N+D}$, so it defines an open set. (Alternatively, $\delta_{-1}\in\Omega(x)$ is directly a $G_\delta$ condition in $x$.)

*Density of $\mathcal B_1$, hence of $\mathcal A_1$.* Given a class $a$ modulo $2^j$, its parity word of length $j$ can be followed by the runs $1^k0$ with $k=1,2,3,\dots$. The bijection $Q_\infty$ (Lagarias's Theorem L, a conjugacy of $T$ with the full one-sided shift) maps this sequence to a point of the class. Along its orbit, $\nu_N(U_D)\to1$ for every $D$, because the runs grow and each gap has length one. Hence $\mu(U_D)=1$ for every $D$ and every $\mu\in\Omega$, so $\Omega=\{\delta_{-1}\}$.

*$\mathcal P$ and $\mathcal B_1$ are meagre.* For $M\ge1$ put
$$F_M=\{x:\nu^x_N(U_1)\ge\tfrac12\ \text{for all }N\ge M\}.$$
Each condition $\nu^x_N(U_1)\ge\frac12$ depends only on $x$ modulo $2^N$, so it is clopen. Hence $F_M$ is closed.

$F_M$ also has empty interior. Take any class modulo $2^j$ and let $w$ be its parity word of length $j$. Put $N=2j+M+1\ge M$ and append $N-j$ zeros, i.e. a long run of even steps. Under the full-shift conjugacy, the points whose first $N$ parities equal this word form a class modulo $2^N$ inside the given class. On it, $N\nu_N(U_1)\le j<N/2$, so the whole class avoids $F_M$. Each $F_M$ is therefore nowhere dense.

Now let $x\in\mathcal P$. Every $\mu\in\Omega(x)$ has $\mu(U_1)\ge\log_32>\tfrac12$, because $\int\varphi\,d\mu\ge0$ means $\mu(U_1)\log3\ge\log2$. Then $\liminf_N\nu^x_N(U_1)\ge\log_32$. Otherwise a subsequence with $\nu_N(U_1)$ below some $\theta<\log_32$ has a limit point $\mu\in\Omega(x)$ with $\mu(U_1)\le\theta$, by compactness and continuity of $1_{U_1}$. Hence $x\in F_M$ for some $M$, and $\mathcal P\subset\bigcup_MF_M$ is meagre.

Finally, $\mathcal B_1\subset\mathcal P$, since $\int\varphi\,d\delta_{-1}=\log(3/2)>0$. The inclusion $\mathcal B_1\subsetneq\mathcal A_1$ is strict because $\mathcal A_1$ is comeagre and $\mathcal B_1$ is meagre.

The $G_\delta$ property, and so comeagreness, is proved only for $\mathcal A_1$. It is *false* for $\mathcal B_1$: a dense $G_\delta$ set cannot be meagre in the complete metric space $\mathbb Z_2$.

*Measure.* $Q_\infty$ carries Haar measure to the fair Bernoulli measure (Theorem L, or Terras's bijection on each level). By Borel's normal number theorem, almost every parity sequence has frequency $2^{-D}$ for the block $1^D$. Hence $\delta_D=2^{-D}\to0$ almost everywhere. This is Theorem K of Lagarias and Matthews–Watts.

*Non-divergent integers.* Such an orbit ends in some cycle $C$ of positive integers (no assumption is made that $C=\{1,2\}$). Then $\Omega$ consists of the uniform measure on $C$, and $-1\notin C$, so the atom at $-1$ is $0$. ∎

**(c) Consequences for any proof of (D).** $\mathbb N$ is dense in $\mathbb Z_2$, and $-1\in\mathcal A_1$. So no closed condition on the source that holds for all positive integers can imply (D).

By (a), an estimate $H_D(N)\le\theta N$ for $N\ge N_0(n,D)$ with $\theta<1$ must satisfy $\sup_{n<2^m}N_0(n,D)\ge m-D+2\to\infty$. Example 1 makes this explicit. For $n=2^m-1$, $H_D(N)=N$ exactly for $N\le m-D+1$, so $N_0(2^m-1,D)\ge m-D+2$. The verifier checks this for $m<40$.

Neither Haar-almost-everywhere reasoning nor Baire-category reasoning decides anything about $\mathbb N$, which is countable, dense, meagre and Haar-null:
- Haar-typical sources have atom zero.
- Generic sources lie in $\mathcal A_1$, so they have atom one *along a subsequence*. They also violate the drift inequality, because $\mathcal P$ is meagre.
- The witnesses used below lie in the meagre set $\mathcal B_1\subset\mathcal P$, not in a generic set.

**(d) Example 2 as a genuine 2-adic orbit.** Take the dispersed schedule $k_i=i+2$. After each run, the bit following the first even input chooses gap one or gap two. The choice is made by diagonalising against an enumeration of the integers. Any countable set of 2-adic integers can be used instead, for example the rationals with odd denominator; then the limit point is irrational.

The resulting parity sequence is $Q_\infty(x)$ for a **unique** $x\in\mathbb Z_2\setminus\mathbb Z$, and $(T^tx)$ is an honest $T$-orbit. Its properties:
- Run lengths tend to infinity and every gap has length at most two, so $\Omega(x)=\{\delta_{-1}\}$.
- The formal drift is $\int\varphi\,d\delta_{-1}=\log(3/2)>0$.
- The level, window, crossing and energy constraints of 5.18–5.22 hold for the formal levels for the empty prime pool $S=\varnothing$ (for $S\neq\varnothing$ the adjusted level needs odd-prime valuations, which are undefined at these non-integral points), as shown in [5.21 §4](phase5.21-report.md) and [5.22 §4](phase5.22-report.md). The sparse height bound 5.22 (1) concerns actual integer images and is undefined for a non-integral point; it is not claimed here.
- For every $N$ and $D$, the first $N+D$ parities and the counts $H_D(M)$, $M\le N$, are realized by a positive integer, by (a). These integers are the least representatives $r_{N+D}$, which tend to infinity. Their real heights are not described by the formal levels.

**Exactly what fails is stabilization.** A point $x\in\mathbb Z_2$ lies in $\mathbb N$ iff its least positive representatives $r_j\in[1,2^j]$ modulo $2^j$ are eventually constant:
- If $x\in\mathbb N$, then $r_j=x$ once $2^j>x$.
- If $r_j=r$ for all large $j$, then $x\equiv r\pmod{2^j}$ for all such $j$, so $x=r$.

The diagonal rule makes $r_j\neq s$ for all large $j$ and every enumerated $s$. Since $\{s\le B\}$ is finite for each bound $B$, it follows that $r_j\to\infty$. The verifier checks the disagreement and the growth of $r_j$ on the computed prefix.

**(e) Slow runs: on 2-adic orbits, (D) is strictly stronger than the Phase 5.22 requirement.** Use the same diagonal construction with $k_i=2+\lfloor\sqrt{\mathrm{bl}(i+2)}\rfloor$, where $\mathrm{bl}$ is the binary bit length.
- The run lengths tend to infinity and every gap has length at most two, so $\Omega=\{\delta_{-1}\}$ and the atom is $1$.
- At most $N$ runs start before $N$. Each therefore has length at most $2+\sqrt{\log_2(N+2)+1}$.
- For fixed $S$ and $r$, $d_N=c\eta\log(3N)/(16r^2)+O(1)$, which eventually exceeds this bound. Hence $H_{d_N}(N)=0$ eventually.

So on this 2-adic orbit the Phase 5.22 requirement holds, while (D) fails maximally. Since $\eta<1/32$, the crossover occurs only at astronomically large $N$; the verifier checks the diagonal mechanics and the per-run length bound for 150 stages, not $H_{d_N}(N)=0$ itself. For positive integer orbits the gap between (D) and the Phase 5.22 requirement is unknown.

**(f) Invariance alone.** $\delta_{-1}$ is invariant, has drift $\log(3/2)$, satisfies Theorems 3–5, and lies in the closure of every finite-prefix constraint.

**(g) The same no-go for the Phase 5.22 requirement itself.** On the orbit of (d), the formal marked fraction at depth $d_N$ tends to one ([5.22 §4](phase5.22-report.md)): at most $d_N+1$ inputs per run are lost and there are $O(\sqrt N)$ runs. So items 1–5 of the introduction cannot prove $\limsup H_{d_N}(N)/N<c/16$ either. The no-go therefore applies to the estimate Phase 5.22 actually needs, not only to the stronger (D).

**What the no-go does and does not show.** The witnesses lie in $\mathbb Z_2\setminus\mathbb N$ and violate (D). So any proof of (D) must use some property of positive integer sources that is not implied by items 1–5 of the introduction. That much is a tautology of the construction. The no-go does **not** identify this property, and it does not show that any particular method is necessary.

One *proposed* direction, neither proved necessary nor proved sufficient, is to couple the stabilization $r_j=n$ for $2^j>n$ with real heights. Such a coupling would use quantities that are not 2-adically continuous. The real-height results available in the repository are:
- the sparse low-height bound of [5.22 (1)](phase5.22-report.md), which moves marks to heights above $2^DN^{1/a}/\log(3N)$;
- the drift bound;
- [5.21 (1)](phase5.21-report.md).

None of them excludes mass at large heights, and each is consistent with the formal schedules once heights are replaced by formal levels.

**Outcome C checklist.**
- **False:**
  - that the listed ingredients imply (D) or the Phase 5.22 requirement (Theorem 6). The ingredients are: invariance of the limit measures, closed conditions on the source, finite parity words and residues together with the marked counts of Theorem 6(a), the drift inequality, and the formal-level constraints of 5.18–5.22 for $S=\varnothing$;
  - that the sources with $\Omega=\{\delta_{-1}\}$ are comeagre. They are meagre (Theorem 6(b));
  - the converse of Theorem 2(f) for 2-adic orbits (§5(e)).
- **Inconclusive:** Haar-measure and Baire-category reasoning for the countable set $\mathbb N$.
- **Unproved:** (D) on positive divergent orbits, and the converse of Theorem 2(f) on positive orbits. Nothing here shows (D) is false for any positive integer.
- **Necessary, and tautological:** some property of positive integer sources not implied by the listed ingredients.
- **Proposed direction, not proved necessary:** couple the stabilization $r_j=n$ for $2^j>n$ with real heights.

## 6. Routes attempted and their exact status (routes R1–R4 correspond to task routes A–D)

| Route | Status | Obstruction |
|---|---|---|
| R1. Return dynamics | Exact identities (3.1)–(3.3) proved | They identify the atom with escaping run lengths but do not bound it; δ₋₁ has return time one |
| R2. 5.22 spacing | No aggregate bound | In the verifier's positive lift of a dispersed prefix, all 23 marked successors have distinct cofactor–gap pairs $(w,g)$, so each class bound reads $b_*\le1$ while the marked fraction is near one; nothing forces cofactor repetition on a fixed orbit |
| R3. 5.18–5.22 | Consistent with atom 1 | All are numerical constraints on formal levels, and the dispersed schedule satisfies them for the empty pool (5.21 §4, 5.22 §4); 5.22 (1) is a height statement invisible to measures on $\mathbb Z_2$ |
| R4. Symbolic dynamics | No-go for the listed ingredients, Theorem 6 | $\mathbb N$ is countable, dense, meagre and Haar-null. Membership in it is not a closed condition, and it is not detected by finite parity or residue observations |
| Measure invariance | Insufficient | $\delta_{-1}$ |

The four levels in the task statement are:
1. an infinite binary sequence;
2. a nested residue family;
3. a 2-adic integer;
4. a fixed positive source.

Levels 1–3 are in bijection via $Q_\infty$ and the Chinese remainder construction. Theorem 6(d) produces level-3 objects whose empirical measures converge to $\delta_{-1}$. The passage from level 3 to level 4 is exactly the stabilization $r_j\to n$, and it fails for those objects.

### 6.1 Time-weighted run lengths: tightness versus uniform integrability

**Definition.** Fix a source $x_0$ whose orbit never reaches $-1$; every positive source qualifies. Fix a horizon $N$. For $t<N$ put:
- $K_N(t)=\ell_i$ if $x_t$ is odd and lies in the run starting at $t_i$;
- $K_N(t)=0$ if $x_t$ is even.

Here $\ell_i=\min(k_i,N-t_i)$ is the clipped length. The **time-weighted empirical run-length distribution** is
$$P_N=\frac1N\sum_{t<N}\delta_{K_N(t)}$$
on the compactification $\overline{\mathbb N}=\{0,1,2,\dots\}\cup\{\infty\}$. A completed run of length $k$ receives weight $k/N$, and the terminal run receives weight $\ell/N$. Thus:
- $P_N([E,\infty))=R^{\rm cl}_E(N)/N$;
- $\int_{[E,\infty)}K\,dP_N=N^{-1}\sum_{t_i<N,\ \ell_i\ge E}\ell_i^2=:M_E(N)$.

The full-length variant $P^{\rm f}_N$ uses $k_i$ in place of $\ell_i$.

**Theorem 7 (every source whose orbit avoids $-1$; every $N$, $E\ge D\ge1$).**

(a) **Clipping and tails.** $0\le R_E(N)-R^{\rm cl}_E(N)\le E-1$. Hence $|P_N([E,\infty))-P^{\rm f}_N([E,\infty))|\le(E-1)/N$, and for fixed $E$ terminal clipping does not affect tails asymptotically.

(b) $\frac{E-D+1}E\,R^{\rm cl}_E(N)\le H_D(N)\le R^{\rm cl}_D(N)+D-1$.

(c) **Tightness is equivalent to the atom.**
$$\max_{\mu\in\Omega}\mu(\{-1\})=\lim_E\limsup_NP_N([E,\infty))=\max\{P(\{\infty\}):P\text{ a weak limit point of }(P_N)\}.$$
So the atom at $-1$ vanishes iff every limit point of $(P_N)$ is carried by the finite lengths. Equivalently, $(P_N)$ is asymptotically tight: $\lim_E\limsup_NP_N([E,\infty))=0$. Moreover (D) holds iff this limit is $<c/16$.

(d) **Uniform integrability is strictly stronger.** Call the first moment *uniformly integrable* if $\lim_E\limsup_NM_E(N)=0$. Markov's inequality gives $P_N([E,\infty))\le M_E(N)/E$, so uniform integrability implies tightness, and tightness implies atom zero. The converse fails for 2-adic orbits: the point described below is tight but not uniformly integrable.

(e) **Clipping matters for moments.** Replacing $\ell_i$ by $k_i$ changes only the terminal run. It changes $\int_{[E,\infty)}K\,dP_N$ by $\ell(k-\ell)/N$ if $\ell\ge E$, and by $\ell k/N$ if $\ell<E\le k$. Unlike the change in (a), this is not a priori small.

*Proof.*

(a) Only the terminal run has $\ell_i<k_i$. It is counted in $R_E$ but not in $R^{\rm cl}_E$ exactly when $\ell_i<E\le k_i$, and then it contributes $\ell_i\le E-1$ times.

(b) Take a run with $\ell=\ell_i\ge E$. Then $k\ge\ell\ge E$. Its marks before $N$ number
$$\min(\ell,k-D+1)\ge\ell(k-D+1)/k\ge\ell(E-D+1)/E.$$
To check the first inequality: if $\ell\le k-D+1$ it is immediate; otherwise use $\ell\le k$. Summing gives the lower bound.

For the upper bound, a completed run has $\ell=k$. It has no marks if $k<D$, and otherwise at most $\ell$ marks, all counted in $R^{\rm cl}_D$. The terminal run either has $\ell\ge D$, so its marks are at most $\ell$ and are counted, or it contributes at most $\ell\le D-1$ marks.

(c) Take $E=D^2$ in (b), divide by $N$, and argue as in Theorem 2(d). This identifies the first two quantities. For the last one, $[E,\infty]$ is clopen in the compact metrizable space $\overline{\mathbb N}$. Repeat the proof of Theorem 2(b),(c) with $U_E$ replaced by $[E,\infty]$ and $\{-1\}$ by $\{\infty\}$. A single limit point is extracted before $E\to\infty$.

(d) Markov's inequality gives the implication.

*Counterexample to the converse.* Let $x=Q_\infty^{-1}(W)$, where
$$W=\prod_{j\ge1}(110)^{4^j}\,1^{2^j}0.$$
- Every run of length $\ge3$ is one of the long runs $1^{2^i}$.
- Let $i^*$ be the last index with $2^{i^*}\ge E$ whose long run starts before $N$. That run starts only after the filler $(110)^{4^{i^*}}$, so $N>3\cdot4^{i^*}$.
- Hence for $E\ge3$,
  $$P_N([E,\infty))\le N^{-1}\sum_{i\le i^*}2^i<2^{i^*+1}/(3\cdot4^{i^*})\le 2/(3E),$$
  using $2^{i^*}\ge E$. If no long run of length $\ge E$ has started, the left side is $0$. So the sequence is tight.
- At the end $N_j$ of stage $j\ge2$, $N_j=\sum_{i\le j}(3\cdot4^i+2^i+1)\le5\cdot4^j$. Therefore $M_E(N_j)\ge4^j/N_j\ge1/5$ whenever $2^j\ge E$, and uniform integrability fails.
- The odd density tends to $2/3>\log_32$.

The verifier checks both inequalities exactly for $j\le6$, at every $N$ for the tail bound.

(e) For $n=2^m-1$ and $N\le m$ there is one run, clipped to $\ell=N$ with full length $k=m$. Then $M_1(N)=N$, while the full-length moment is $m$. For a fixed positive source the terminal run has $k\le\log_2(n+1)+\rho N$, where $\rho=\log_2(3/2)$, so the only a priori bound on the terminal term $\ell(k-\ell)/N$ is $O_n(N)$. It therefore cannot be dropped from a moment formulation. (Example 1 varies the source and is only an illustration.) ∎

**Next open questions.**
1. The estimate Phase 5.22 actually needs: is $\limsup_NH_{d_N}(N)/N<c/16$ on every divergent positive orbit? Theorem 6(g) shows that the listed ingredients cannot prove it.
2. The stronger atomic version: on a divergent positive orbit, is $\lim_E\limsup_NP_N([E,\infty))<c/16$, or even $=0$, i.e. is $(P_N)$ asymptotically tight? By Theorem 7(c) this is exactly (D), or zero atom. Uniform integrability of the first moment would suffice but is strictly stronger, at least for 2-adic orbits. Its terminal-clipping term can be of order $N$, so a moment formulation must use clipped lengths.

One *possible* route, not shown necessary, is to work with joint empirical measures on $\mathbb Z_2\times[0,\infty]$ of $(x_t,\log x_t/\log N)$. These retain the real heights that measures on $\mathbb Z_2$ forget. The witnesses of Theorem 6(d) have no real heights, so they are not directly an obstruction to such an argument. Any finite-horizon version must, however, remain consistent with the realizations of Theorem 6(a) and Example 1, whose sources change with $N$.

## 7. Literature and novelty

See [the audit](phase5.23-literature-audit.md).

**Known results (Lagarias 1985 and Matthews–Watts 1984):**
- the conjugacy of $T$ with the shift and the Haar-measure-preserving, mixing property (Theorems K and L);
- the odd-density bound (2.31);
- the fact that integer orbits are never equidistributed modulo 2.

No source found bounds the time frequency of long odd runs on a single orbit. The rStation manuscript 286 bounds the lengths of strings of *consecutive* states with high binary run-count density. These are worst-case results over starting values $\le X$; they are not time frequencies. The manuscript states explicitly that it gives no frequency bound. A state with $D$ trailing ones has few binary runs in its low digits, so the density condition neither includes nor excludes it, and no transfer exists.

**New in this phase.** The individual tools are standard: upper semicontinuity of $\mu\mapsto\mu(\{-1\})$ on a compact set, Krylov–Bogolyubov invariance, telescoping, atoms of invariant measures on cycles, and Baire category arguments. What is new for this repository is their assembly: the exact identity for the Phase 5.22 marked density, the flux and layer-cake identities (3.1)–(3.3), the cycle bound of Theorem 5, the no-go Theorem 6 for the listed ingredients (including the meagre/comeagre distinction) applied to the actual Phase 5.22 requirement, and the tightness formulation of Theorem 7. We found no source stating these, but we claim no deep novelty.

## 8. Verification

[`results/phase5.23/verify.py`](../results/phase5.23/verify.py) uses only integer arithmetic. It checks:
- Lemma 1, including sharpness and the preimage structure modulo $2^{D+1}$ for $D\le10$;
- the exact finite invariance identity for every class modulo $2^D$, $D\le6$;
- (3.1), (3.2) and the inequalities of Theorem 2(d) for depths up to 39 on 13 sources, including negative integers;
- Example 1;
- Terras's bijection up to $2^{12}$;
- finite realizability by positive integers of the first $N+D$ parities and the marked counts $H_D(M)$, $M\le N$;
- both diagonal schedules, including disagreement with every enumerated source and growth of the least representatives;
- distinct successor cofactors on a lift;
- the cycles reached from $|x|\le300$ and their drift signs (not a completeness claim).
- the nowhere-density step of Theorem 6(b): inside every class modulo $2^j$ ($j\le8$), a whole subclass has $\nu_N(U_1)<1/2$ at some $N\ge M$;
- Theorem 7(a),(b) with clipped lengths on all orbit samples;
- the tight-but-not-uniformly-integrable word of Theorem 7(d): the tail bound at every $N$, and the moment bound at every stage end;
- the clipped versus full moments of Example 1.

Command results from the repository root with `PYTHONPATH=src`:

| Command | Result |
|---|---|
| `python results/phase5.23/verify.py` | 28,644 continuity, 2,145 orbit-identity, 779 all-ones, 12 Terras, 72 realization and 7 diagonal cases; 23 distinct cofactors; 5 cycles reached from $|x|\le300$; 1,533 nowhere-density cases; 66,492 tightness/moment cases — passed |
| `python results/phase5.12/verify.py` … `phase5.22/verify.py` | all eleven passed |
| `python -m unittest discover -s tests` | 109 tests passed |

The asymptotic statements rest on the proofs above, not on these checks.
