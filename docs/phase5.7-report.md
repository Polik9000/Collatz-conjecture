# Phase 5.7 — Fixed-source compatibility and canonical representatives

**Research decision, 4 December 2026.** The weighted bridge is unresolved. There is a stronger obstruction than simply being able to shift a finite source by CRT. The nested words $(110)^m$ themselves have canonical sources for which every fixed finite pool eventually captures zero wave time, although exactly two thirds of the time is wave time. Their compatible source is the negative integer (-5). On the positive side, a single positive source must accumulate at least logarithmically many deviations from this block pattern. Both statements have proofs below. The deviation count gives no lower bound for occupation by a prime pool.

## 1. Baseline, scope and observables

The workspace had no Git checkout and hence no current local branch. I read the remote repository by commit. The resolved `main` of `Polik9000/Collatz-conjecture` was `53f1c3e7cb80669b12cf3a42fd4606626cb96b6c`. PR #8 was open and unmerged, based on that SHA, with head `phase-5-6-finite-pattern-obstruction` at `6452b39679525779d8bcc1fe64d2c729c1b76294`. I inspected its commit, complete report, verifier and roadmap addition. Its verifier reproduced the published counts. These were the baseline revisions for the original research and the final archival audit.

Repository references: [main roadmap](https://github.com/Polik9000/Collatz-conjecture/blob/53f1c3e7cb80669b12cf3a42fd4606626cb96b6c/docs/research-roadmap.md), [Phase 4 proof §§1–2](https://github.com/Polik9000/Collatz-conjecture/blob/53f1c3e7cb80669b12cf3a42fd4606626cb96b6c/docs/run-realizer-arithmetic.md), [Phase 5.4](https://github.com/Polik9000/Collatz-conjecture/blob/53f1c3e7cb80669b12cf3a42fd4606626cb96b6c/docs/phase5.4-report.md), [Phase 5.5](https://github.com/Polik9000/Collatz-conjecture/blob/53f1c3e7cb80669b12cf3a42fd4606626cb96b6c/docs/phase5.5-report.md), [Phase 5.6](https://github.com/Polik9000/Collatz-conjecture/blob/6452b39679525779d8bcc1fe64d2c729c1b76294/docs/phase5.6-report.md), [PR verifier](https://github.com/Polik9000/Collatz-conjecture/blob/6452b39679525779d8bcc1fe64d2c729c1b76294/results/phase5.6/verify.py).

### The observables and the target

Fix $n\ge1$, put $x_0=n$, and iterate $T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd inputs. A wave is a maximal run of $k\ge2$ odd inputs beginning at time $a=0$ or after an even input. For $\mu=x_a$, its full length is $k=v_2(\mu+1)$: the identity $x_{a+j}+1=3^j(\mu+1)/2^j$ continues through $j=k$, where the state is even. For finite $S$ of primes put $[\mu]_S=\prod_{p\in S}p^{v_p(\mu)}$ and $b_S=\mu/[\mu]_S$. The predicate is $P_S(\mu):\log b_S\le\sqrt{\log\mu}$, with natural logs. Sum over eligible starts $a<N$. The weights for $W_N$ and $F_N$ are respectively $\min(k,N-a)$ and $k$. All shortcut inputs count in $N$. A wave at $N-1$ contributes one to $W_N$.

The target is that for every positive $n$ such that $x_a(n)\to\infty$ there exist one finite $S$ and $\delta>0$ with $\limsup_N W_N(P_S)/N\ge\delta$. Both witnesses may depend on $n$. An infinite limsup of $W_N(P_S)\log(3N)/(N\log\log(3N))$ for some fixed $S$ on every divergent orbit would also suffice.

## 2. Independent audit of Lemma E — proved

A word of length $L$ gives the input parities $e_0,\dots,e_{L-1}$; the output $x_L$ has free parity. Certified marks are any subset of the $a$ with $a+1<L$, $e_a=e_{a+1}=1$, and $a=0$ or $e_{a-1}=0$. In an interior window one must know the predecessor to claim a start at its left boundary. A trailing pair certifies a wave without determining its full length; a following zero fixes that length. A terminal singleton may start a wave. For a common clipped horizon take $N=L-1$, or supply the extra bit at $N$ to treat the first $N$ inputs. An actual integer state modulo four also decides the second odd bit.

Write $Q_a=\sum_{i<a}e_i$. Then $2^a x_a=3^{Q_a}n+R_a$. Starting at $R_0=0$, an even input preserves the remainder and an odd input replaces it by $3R_i+2^i$. Hence for odd positions $j_0<\cdots<j_{q-1}<d$,
$$R_d=\sum_s2^{j_s}3^{q-1-s},\qquad 0\le R_d\le3^d-2^d.$$
The upper bound follows by induction against the all-one word. The same derivation starts at any interior state. For concatenation, $R(uv)=3^{|v|_1}R(u)+2^{|u|}R(v)$.

For a positive realizer $r$, the states at $r+2^Lt$ are $u_a+c_at$, with $u_a=x_a(r)$ and $c_a=3^{Q_a}2^{L-a}$, for all integers $t\ge0$ and $0\le a\le L$. Induct: before $L$ the slope is even, so the same branch acts on both states, dividing the slope by two and multiplying by three on an odd input. At the output the slope is odd. Starting from the unique class for the empty word, the two lifts at each level have opposite next parity because their outputs differ by $3^{Q_L}$. Every word occurs, exactly once modulo $2^L$. Its canonical source is the positive residue of $-R_L3^{-Q_L}\bmod 2^L$. Phase 4's run coordinates are $(x_{s_i}+1)/2^{\beta_i}$; dividing our slope by $2^{\beta_i}$ recovers Theorem 2.1(c). Its Theorem 1.1 enforces exact internal gaps while allowing the terminal run to continue. The restriction to the canonical source for paradoxical words uses an additional size bound.

For $m=|A|\ge1$, put $H=B(m,S)=\prod_{p\in S,p\ge5}p^{\lfloor\log_p m\rfloor}$. At 2 all marks are odd. If $3\in S$, exclude sources divisible by three, one parameter class modulo three. Halvings preserve being a unit at three, and any odd step resets the output to 2 modulo three. For every $p\in S$ with $p\ge5$, take the least power $M_p=p^{h_p}>m$. Each slope is a unit modulo $M_p$. Each mark forbids exactly the class $-u_a/c_a\bmod M_p$; their union has size at most $m<M_p$. Choose a surviving residue per modulus. CRT gives an entire progression with each marked valuation at most $h_p-1$, hence each part at most $H$. Empty products are one, and for zero marks there is no condition. For $a<b$, the state-slope ratio $c_a/c_b=2^{b-a}/3^{Q_b-Q_a}$ differs from one. Any pair can coincide at most once in the parameter. Deleting finitely many parameters gives distinctness through the output. Since all slopes are positive, eventually $\log b_S\ge\log\mu-\log H>\sqrt{\log\mu}$ at every mark. Bounding the part alone, without the height step, would not prove this last assertion.

**Verdict.** Lemma E with its stated quantifiers and lookahead is valid. Its five-mark example really forbids all five residues modulo five when demanding simultaneous coprimality. I reran the pinned verifier. The 8,191 words of lengths 0–12 gave 16,382 paths, 180,228 transitions, 22,528 marked occurrences and 8,116 consecutive marked pairs. The two extra words contributed 4 paths, 194 transitions, 62 marks and 58 pairs. Arbitrary subsets and pools are covered by the proof.

## 3. Nested words, fixed sources and least escape

Let $\rho_L(w)$ be the unique representative in $\{1,\ldots,2^L\}$ of the source class of the length-$L$ word $w$. Suppress the word argument along a nested sequence. For any extension, $\rho_{L+1}=\rho_L+\epsilon_L2^L$, where $\epsilon_L\in\{0,1\}$ is zero exactly when $x_L(\rho_L)$ has the requested next parity. With $\rho_0=1$, the binary digits of $\rho_L-1$ record the decisions so far. The compatible source in $\mathbb Z_2$ is $1+\sum_{L\ge0}\epsilon_L2^L$. Uniqueness follows from all its residues. Any choice of representatives, even widely separated positive integers in ordinary size, converges to this same 2-adic point along nested words.

**Positive-source criterion (proved).** Eventual constancy, ordinary boundedness on an unbounded subsequence of levels, and a positive integer inverse-limit source are equivalent. The representatives are nondecreasing. If their 2-adic limit is a positive integer $n$, uniqueness at each level gives $\rho_L=1+((n-1)\bmod2^L)$, which first equals $n$ at $L=\lceil\log_2 n\rceil$, including level zero for $n=1$. Equivalently $\rho_L/2^L\to0$: every jump puts the new ratio strictly above $1/2$. Small ratios only along a subsequence are insufficient (choose infinitely many jump indices with gaps tending to infinity). The all-zero word has representatives $2^L$ and source zero. Compatibility includes negative and nonordinary 2-adic sources.

For a word $w$ of length $L$, its certified marks $A$, a finite prime pool $S$ and a real part bound $H\ge0$, define
$$
t_{\min}(w,A,S,H)=\min\{t\in\mathbb Z_{\ge0}:[x_a(\rho_L(w)+2^Lt)]_S\le H\ \text{for every }a\in A\}.
$$
Set the minimum to $+\infty$ when the feasible set is empty. The canonical base is $\rho_L(w)$. The test limits the $S$-part of the marked value $x$; the occupation predicate $P_S$ tests $\log b_S(x)\le\sqrt{\log x}$. For $H\ge1$, the part bound gives $\log b_S(x)\ge\log x-\log H$, which ensures ineligibility once the right side exceeds $\sqrt{\log x}$. A feasible parameter can therefore differ from the least parameter giving ineligibility. For example, a marked $x=3$ with $S=\{3\},H=3$ passes the part bound and is eligible.

For $m=|A|\ge1$ and $H=B(m,S)$ put $D=3^{\mathbf1_{3\in S}}\prod_{p\in S,p\ge5}M_p$. Then $0\le t_{\min}<D$: one of the first $D$ residues passes the sufficient CRT test, which can be stricter than the actual part condition. For fixed $S$, $D\le3\prod_{p\in S,p\ge5}(pm)$. For smaller $H$, existence may fail (five marks, $S=\{5\},H=1$). Without marks the minimum is zero.

**Counterexample at a positive limit.** For every $L\ge3$ take the length-$L$ prefix of source 3, $S=\{3\}, A=\{0\},H=1$. At $t=0$ the mark is 3: its part is $3>H$, whereas $b_S=1$ makes it eligible. At $t=1$ the mark $x=3+2^L$ is coprime to three: its part is one and $b_S=x\ge11$ gives $\log b_S=\log x>\sqrt{\log x}$. Thus $t_{\min}(w,\{0\},\{3\},1)=1$ for the part-bound problem. The full length is two in both. Source 3 has only this wave, so with $N=L-1$ the clipped masses are respectively 2 and 0, with the same mark set. Thus the exact minimum is one for arbitrarily long prefixes of an already stabilized positive source. Even a uniformly one-step escape loses an actual captured wave on passage to the positive limit. Conversely the word 11 with canonical 3 and $S=\{5\},H=1$ has minimum zero. Odd-prime divisibility and finite occupation at a specified horizon need not be continuous in the 2-adic source topology on ordinary positive representatives.

**Finite extension bound (proved).** For fixed $S$, $m\ge1$, every marked length-$L$ word has an escaping realizer canonical for an extension by $O_S(\log(2+m))$ actual parity bits. Take $H=B(m,S)$ from Lemma E. Choose $t$ in the CRT class between $16H^2$ and $16H^2+D$, inclusively. Every marked value is at least $16H^2$; for $u=\log\mu$ this gives $u-\log H\ge u/2+\log4>\sqrt u$. Also $H\le m^{|S|}$. The source is at most $2^L(1+t)$; another $\lceil\log_2(1+t)\rceil$ true bits suffice. This controls the original marks. If they cover every start before $N=L-1$, the extended clipped eligible mass up to the extended length is at most the number of additional elapsed inputs after $N$. Distinct states through $L$, if wanted, cost at most another $\binom{L+1}{2}D$ in the parameter by the collision argument. The resulting extension bound is $O_S(\log(2+L))$. Distinctness beyond $L$ is not asserted.

## 4. A nested canonical obstruction — proved using Yu's valuation bound

For every $m\ge1$, let $w=(110)^m$, $N=3m$. Its canonical positive source and all starts are
$$n_m=8^m-5,\qquad z_i=9^i8^{m-i}-5,\quad 0\le i<m.$$
Indeed $z_i\equiv3\bmod8$, giving two odd inputs followed by one even input, then $(9z_i+5)/8=z_{i+1}$. Since $0<n_m\le2^{3m}$, it is canonical. $W_N(*)=F_N(*)=2m$. Inputs before $N$ are distinct: the lists of starts, odd middle states and even endpoints each increase. After the initial start the starts are 1 modulo three, and every odd middle state is 2 modulo three. The first start is smaller than every middle state. The $n_m$ converge to $-5$ in $\mathbb Z_2$.

**For every fixed finite $S$ there is an effective $m_0(S)$ such that for every $m\ge m_0(S)$ every canonical start above fails $P_S$.** Hence $W_{3m}(P_S)=F_{3m}(P_S)=0$. The sources and words are chosen independently of $S$. Phase 5.5 Proposition 2 chooses its multiplier after seeing $S$. Here that multiplier is one, with no CRT shift or extension.

**Valuation theorem used.** A direct primary source for the required estimate is Kunrui Yu, *p-adic logarithmic forms and group varieties II*, Acta Arithmetica 89 (1999), no. 4, 337–378, Theorem 1, (1.2), (1.5), (1.8)–(1.10). For the odd primes used below take $K=\mathbb Q(\sqrt{-1})$, $d=2$, and a prime ideal $\mathfrak p$ above $p$. This field contains $\zeta_4$ as required by (1.2). Every odd prime is unramified in $K$ (discriminant $-4$), so $\operatorname{ord}_{\mathfrak p}$ restricts to $v_p(p)=1$ on rational numbers. Write $f$ for the residue degree. For fixed bases $a_j$ which are units at $\mathfrak p$, rational integer exponents $b_j$, and $\Xi=\prod_j a_j^{b_j}\ne1$, the theorem gives
$$
 v_p(\Xi-1)< C(\ell,2,\mathfrak p)
 \prod_{j=1}^{\ell}\max\{h(a_j),f\log(p)/2\}\ \log B,
 \qquad B\ge\max(3,|b_1|,\ldots,|b_\ell|).
$$
Here $h$ is absolute logarithmic Weil height and $\ell$ is the number of bases. The constant in (1.10) is explicit. Yu calls the product **minus one** $\Xi$ in this 1999 paper. We apply the first inequality of Theorem 1, which requires no extra degree condition (1.11). [Primary theorem, pp. 337–339](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf) · [DOI](https://doi.org/10.4064/aa-89-4-337-378)

**Application to the starts.** Fix $m\ge1$ and $0\le i<m$.

- At 2, the positive exponent $m-i$ makes $z_i\equiv-5\equiv3\pmod8$. At 5, $z_i\equiv9^i8^{m-i}\not\equiv0\pmod5$. Both valuations are zero.
- For $p\ge7$, put $\Xi_{m,i}=2^{3(m-i)}3^{2i}5^{-1}$. Then $z_i=5(\Xi_{m,i}-1)$ and $p\nmid5$, so $v_p(z_i)=v_p(\Xi_{m,i}-1)$. The rational bases $2,3,5$ are all $p$-units, with heights $\log2,\log3,\log5$. The exponents are $3(m-i),2i,-1$, each of absolute value at most $3m$. The numerator $2^{3(m-i)}3^{2i}\ge8$ exceeds five, so the product differs from one. Take $B=3m$. A zero exponent at $i=0$ can be omitted. The maximum of the resulting constants for these two fixed lists of bases depends only on $p$. Thus $v_p(z_i)\ll_p\log(3m)$ uniformly in $i$ and $m$.
- At $p=3$, $i\ge1$ gives $z_i\equiv-5\equiv1\pmod3$. For $i=0$ use $\Xi_m=2^{3m}5^{-1}$ and $z_0=5(\Xi_m-1)$. Its two bases are 3-adic units of heights $\log2,\log5$, the exponents are $3m,-1$, and $2^{3m}>5$. The same theorem with $B=3m$ gives $v_3(z_0)\ll_3\log(3m)$.

For fixed finite $S$, summing $v_p(z_i)\log p$ now gives $\log[z_i]_S\le C_S\log(3m)$ effectively. Since $\log(8^m-5)\le\log z_i\le m\log9$, we have $\log b_S(z_i)\ge\log(8^m-5)-C_S\log(3m)>\sqrt{m\log9}$ for every sufficiently large $m$, uniformly in $i$. There is no uniform cutoff over all $S$.

**Bibliographic cross-check.** Yann Bugeaud, *Estimates for linear forms in logarithms*, §2, equation (2.1) and Theorem G, p. 6, gives the same logarithmic dependence on the exponent bound for fixed rational bases and fixed $p$. He attributes his simplified explicit coefficient to p. 190 of Kunrui Yu, *P-adic logarithmic forms and group varieties III*, Forum Mathematicum 19 (2007), no. 2, 187–280. The 2007 publisher record and abstract were accessible, but the theorem page was gated. The directly checked 1999 primary theorem above independently proves exactly the estimate used here. No identification of the numerical constants in the two papers is needed. [Bugeaud, Theorem G](https://www.birs.ca/workshops/2012/12ss131/files/bugeaud_LFL.pdf) · [Yu (2007), DOI](https://doi.org/10.1515/FORUM.2007.009)

Even without Yu one gets $O_S(1)$ captured weight: for large $m$, eligible starts have part at least $z_i^{1/2}$. The Phase 5.4 colored-gap budget bounds their summed log heights by $O_S(\log n_m+3m)=O_S(m)$. Each costs $\gg m$ in that sum and has wave length two. This weaker argument keeps the changing initial-height charge explicit.

## 5. A restriction on one fixed source — proved

For any nonempty block $v$ of length $d$ with $q$ ones, define $A=2^d-3^q$ (odd and nonzero) and $R=R(v)$. Repeating the block $h$ times gives
$$2^{dh}(A x_{a+dh}-R)=3^{qh}(A x_a-R).$$
This follows by subtracting the affine fixed point $R/A$ at each block. Hence $2^{dh}\mid A x_a-R$. Conversely this congruence selects the unique class for $v^h$, since $A$ is odd and the word has a realizer. Unless $x_a=R/A$, we have $x_a\ge(2^{dh}-R)/|A|$ and $dh\le\log_2(|A|x_a+R)$. If $x_a=R/A$ and it is a positive integer, it realizes the periodic word at every level. For example $v=10$ has positive fixed point 1. For 110 the condition is exactly $8^h\mid x_a+5$, incompatible with unbounded $h$ at one fixed positive state.

A fixed source supplies a further restriction even if the interruptions drift. Split the whole orbit, from time zero, into aligned three-input blocks. Let $E_J$ count blocks different from 110 among the first $J$. Then every positive integer $n$ satisfies
$$E_J\ \ge\ {\log J\over\log(\log_8 9)}-O_n(1)\qquad(J\ge2).$$
The inner logarithm $\log_8 9>1$. No distinctness or divergence assumption is necessary.

Proof. Put $y_j=x_{3j}+5>0$. A good block multiplies $y_j$ by $9/8$. Every single step multiplies $x+5$ by at most $3/2$, so any bad block multiplies it by at most $27/8$. Thus
$$y_j\le(n+5)(9/8)^j3^{E_j}.$$
For completeness, write $8y_{j+1}=a y_j+b$. Substituting $y_j=x_{3j}+5$ into §2 gives $a=3^q$ and $b=R+40-5a$. Input bits below are in temporal order.

| Word | $R$ | $a$ | $b$ |
|---|---:|---:|---:|
| 000 | 0 | 1 | 35 |
| 001 | 4 | 3 | 29 |
| 010 | 2 | 3 | 27 |
| 011 | 10 | 9 | 5 |
| 100 | 1 | 3 | 26 |
| 101 | 7 | 9 | 2 |
| 110 | 5 | 9 | 0 |
| 111 | 19 | 27 | −76 |

A run of $h$ good blocks from index $j$ gives $8^h\mid y_j$, so $h\le\log_8(n+5)+j\log_8(9/8)+E_j\log_8 3$. Infinitely many bad blocks are necessary, since a fixed finite positive $y_j$ cannot be divisible by unbounded powers of eight. Let $s_0=0$ and $s_k$ be the number of blocks consumed just after the $k$-th bad block. The next good run has length $s_{k+1}-s_k-1$, giving
$$s_{k+1}\le r s_k+k\log_8 3+1+\log_8(n+5),\qquad r=\log_8 9>1.$$
Iteration yields $s_k\le C_n r^k$, for instance with $C_n=\sum_{j\ge0}r^{-j-1}(j\log_8 3+1+\log_8(n+5))$. Now $J<s_{E_J+1}$. Taking logs gives the assertion.

**Finite source-size corollary.** For every positive source and finite horizon of $J$ triples, let $e=E_J$. The explicit constant above gives
$$\log_8(n+5)>(r-1)Jr^{-e-1}-1-\frac{\log_8 3}{r-1}.$$
Indeed $C_n=(1+\log_8(n+5))/(r-1)+(\log_8 3)/(r-1)^2$, and $J<C_n r^{e+1}$. This applies to every realizer, including the canonical one. In particular any family with $e=o(\log J)$ requires $\log(n+5)\ge J^{1-o(1)}$ up to an absolute positive constant for large $J$. This extends the repeated-block calculation to mobile interruptions; its hypothesis concerns the observed parity structure and can be tested without factoring a source.

This measures the cumulative cost of maintaining one positive integer through multiple gaps. Separate CRT realizers can pay an arbitrarily large additive term with each new source. Logarithmically many exceptional blocks have vanishing time share; their locations need not be near any eligible start. An orbit with many deviations also satisfies the theorem.

## 6. Source-size questions and the remaining arithmetic

Fix $S$, $0<\alpha<c=2\log_3 2-1$ and $\varepsilon>0$. At each $N$ take all length-$(N+1)$ words whose canonical source has distinct first $N$ inputs, $W_N(*)\ge\alpha N$ and $W_N(P_S)\le\varepsilon N$. Let $M_N=M_N(S,\alpha,\varepsilon)$ be the least such source, or infinity if none. **Proved equivalence:** $M_N\to\infty$ iff there is no divergent positive orbit. If a divergent source exists, it stabilizes canonically, has lower total share at least $c$, and has eligible share tending to zero by D. It is a witness at every sufficiently large $N$. Conversely, bounded witnesses on arbitrarily large horizons give one repeated source by finite pigeonhole; its distinct prefixes at unbounded lengths force divergence. This uses just one prescribed $S$. Thus even a noneffective all-word lower bound tending to infinity for this formulation would settle divergence. The family in §4 disproves forced positive occupation at all large horizons for arbitrary canonical sources. It is consistent with growing lower bounds for the least source. Section 5 gives an exponential bound only for specified repeated shapes and outside the fixed-point exception.

For starts $x,y$ at distance $d$, $\gcd(x,y)=\gcd(x,R_d)$ since $x$ is odd and $2^dy=3^q x+R_d$. For a prime dividing $x$, propagation to $y$ therefore requires divisibility of $R_d$; the minimum endpoint valuation equals the common-divisor valuation. An odd step wipes out any factor three in the next state; further halvings preserve that unit. For a common prime power of relative size at least exponent $\alpha>0$ at both ends, $0<R_d<3^d$ and $x\ge y/2^d$ give $\log y<d(\log2+\alpha^{-1}\log3)$. This bounds rapid returns **given** a common witness. It supplies no witness. The additive remainder composition in §2 retains correlations lost by this projection. The multiplicative drift identity is
$$\log(x_N/n)=q_N\log3-N\log2+\sum_{i<N,\ e_i=1}\log(1+1/(3x_i)).$$
On distinct inputs the sum is at most one third of the $N$-th harmonic number. The resulting odd density plus $W_N(*)\ge2q_N-N-1$ establishes the total budget. Neither identity requires a small outside cofactor on any positive fraction of that time.

In Phase 5.4, for $s=|S\setminus\{2\}|>0$ and selected starts with part at least $\mu^\gamma$, summed log height is at most $s\log n+s(\log2+s\gamma^{-1}\log3)N$, by sorting witnesses into prime lists. The squarefree polynomial estimate yields $k\log2\le\log b_S+2\eta\log\mu+O_{S,\eta}(1)$ for each $\eta>0$. Together they give A (smooth wave density zero), B (complementary lower share at least $c$) and C (outside cofactor exceeding a fixed positive power has lower share at least $c/2$, with exponent depending on $S$). Phase 5.5's infinite model satisfies these occupation/gap bounds but fails the exact even junction. Its exact finite family does satisfy all junctions. Its fixed-law averaging argument follows by bounded convergence over the countable set of pools; uniform tightness suffices for extracting a fixed witness from moving laws with a positive lower bound along a subsequence.

**Theorem D checked against its proof.** For fixed $n,S$, $N\ge2$, and pairwise distinct $x_0,\ldots,x_{N-1}$, effectively
$$W_N(P_S)\le F_N(P_S)\le C_{n,S}\frac{N\log\log(3N)}{\log(3N)}.$$
The output and the rest of a crossing wave need no distinctness hypothesis. The proof splits $u=\log\mu$ at $U=(\log N)^2/4$ for sufficiently large $N$. Below it, $b\le\sqrt N$ gives $O_S(\sqrt N(1+U)^s)$ candidates, each with full length $O(1+U)$; distinctness permits counting values. Above it the effective $k\ll_S(1+\log b)\log\log(3\mu)$ gives $k/u\ll_S\log U/\sqrt U$. Charge $u$ by the colored budget with $\gamma=1/2$; small $N$ are covered using $x_t\le2^tn$. The proof retains $n$ in first visits and small horizons. An infinite distinct positive orbit tends to infinity, and conversely. Every fixed $S$ therefore has $W_N(P_S)/N\to0$ on divergence. A positive lower limsup on that scale, or an unbounded subsequence at the weaker normalization, would preclude divergence. A finite positive limsup at the weaker normalization can lie below $C_{n,S}$; it would need to exceed a valid upper bound for the same pair. The strong bridge is equivalent, given D, to absence of divergence. Proving it would leave nontrivial cycles open.

## 7. Exact experiments and counterexamples

Run the [companion verifier](../results/phase5.7/verify.py) from the repository root with Python 3.9 or later and assertions enabled: `python results/phase5.7/verify.py`. It uses only standard-library integers. Predicate decisions compare certified intervals for $(\log b)^2$ and $\log\mu$. Range-reduce each integer to $2^k u$ with $1\le u\le2$. The 18-term atanh series for $\log u$ has positive terms, argument at most $1/3$, and tail at most $(9/4)3^{-37}/37$. At scale $2^{48}$, 18 integer roundings plus one unit for the tail enclose the answer. The program fails explicitly on an undecided comparison. None occurred. Full wave length is obtained by integer valuation even at the last start.

All 8,188 binary words of lengths 2–12 were enumerated by their residues; each canonical source was independently recovered from its affine numerator. Here $N=L-1$, $S=\{2,3,5,7\}$, and all certified starts are marked. The shifted comparison uses a permitted CRT residue far enough along to ensure escape. These are aggregate finite sums, not orbit densities.

| Quantity | Canonical | CRT shift |
|---|---:|---:|
| Words with marks | 7,206 | 7,206 |
| Total clipped wave weight | 29,698 | 29,698 |
| Words with positive eligible weight | 859 | 0 |
| Sum of eligible clipped weights | 2,256 | 0 |
| Sum of eligible full weights | 2,608 | 0 |

Among marked words, $t_{\min}=0$ in 3,437 cases, positive in 3,769, with maximum 14. These minima concern the part bound $B$, not the least parameter giving zero occupation. For sources 1, 2, 3, 7, 27, 64 and 97 the program checked all levels 0–16. For 27 the representatives are $1,1,3,3,11,27,27,\ldots$; for 64 they double from 1 through 64 and then stay fixed. All 126 blocks of lengths 1–6 were checked with 1–7 repeats against the congruence in §5. For the canonical family in §4, all $1\le m\le100$ gave the exact state formula and distinct inputs. Only $m=1$ had positive captured weight (two) for this pool. This cutoff does not establish a general threshold. The shifted three-step identity and height budget in §5 were also checked through 100 blocks for eight sources.

A separate scan took the first positive source with distinct first $N$ inputs, clipped total wave weight at least $N/2$ and zero eligible weight. It tested sources in increasing order up to each displayed first hit, with ceiling 9,999. All displayed sources are already canonical at the indicated horizon.

| $N$ | 10 | 20 | 30 | 40 | 50 | 60 | 80 | 100 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Least source | 31 | 73 | 111 | 207 | 207 | 703 | 703 | 703 |
| Clipped total | 7 | 12 | 16 | 22 | 25 | 36 | 44 | 52 |
| Number of starts | 2 | 4 | 4 | 6 | 7 | 10 | 11 | 15 |

Here the canonical representative of the witness word is $\rho_{101}(w_{101}(703))=703$, since $703\le2^{101}$. Its first 100 inputs are pairwise distinct. Its 15 certified starts give $W_{100}(*)=52$ and $W_{100}(P_S)=0$ for $S=\{2,3,5,7\}$. As $2^4<3^3$, we have $\log_3 2<3/4$, so $c<1/2<52/100$. Consequently for this fixed $S$, **for every** $0<\alpha<c$ and **every** $\varepsilon>0$, the witness satisfies §6 and gives
$$
 M_{100}(S,\alpha,\varepsilon)\le703<1024=2^{100/10}.
$$
The table minimizes under the stricter half-wave and zero-capture conditions, so it only gives an upper bound on the §6 minimum. The example refutes $M_N(S,\alpha,\varepsilon)\ge2^{N/10}$ for **all** $N\ge1$ with unit prefactor for each of those parameter choices. It also refutes that all-horizon lower bound on each individual qualifying canonical source. It leaves eventual bounds, bounds with a sufficiently small prefactor, and $M_N\to\infty$ open.

Conversely source 27 at $N=30$ has 19 clipped wave inputs, six eligible inputs and six starts; the count of starts alone loses essential information.

## 8. Literature and decision

Everett's finite parity theorem and the Bernstein–Lagarias conjugacy account for the finite residue permutations and inverse-limit correspondence. The realizer proof above suffices independently. Periodic parity words with rational 2-adic sources and denominator $2^d-3^q$ are classical. A directly relevant public manuscript also compares the height of a rational source to the length of its agreement with a periodic continuation and gives source-size bounds under explicit sparse skeleton hypotheses. Its hole positions repeat by columns in a skeleton; an arbitrary temporal sequence of bad three-step blocks is a different hypothesis. I used none of its unreviewed claims in the proofs. The targeted audit establishes overlap, not priority for the specific canonical cofactor estimate or the deviation bound. [Everett (1977)](https://doi.org/10.1016/0001-8708(77)90087-1) · [Bernstein and Lagarias (1996)](https://doi.org/10.4153/CJM-1996-060-x) · [Halbeisen and Hungerbühler, rational cycles](https://www.math.ch/norbert.hungerbuehler/publications/Optimal_bounds_for_the_length_of_rational_Collatz_cycles.pdf) · [Arithmetic restrictions on sparse periodic Collatz itineraries, §§5–6](https://rstation.ai/problems/collatz/papers/172/v1).

| Candidate | Decision |
|---|---|
| A compatible infinite word supplies a positive source | Disproved. The criterion is ordinary boundedness of its canonical sources. |
| A small least escape parameter transfers escape to the positive limit | Disproved, even for minimum one at every large level and positive limit 3. |
| Rich, distinct canonical prefixes must capture mass from some fixed pool | Disproved as a uniform finite-family assertion, even for nested words with total share $2/3$, simultaneously in the eventual sense for every fixed pool. |
| Many repeats force an exponentially large local source | Proved for fixed block outside its exact rational fixed point, with the bound in §5. |
| One fixed positive source can have only $o(\log J)$ defective blocks among its first $J$ aligned triples for all large $J$ | Disproved by the explicit lower bound in §5. |
| An all-word lower bound $M_N\to\infty$ as in §6 | Unresolved; equivalent to exclusion of divergence. |
| Positive clipped capture on one fixed divergent source for some fixed pool | Unresolved. Neither normalization has the requisite lower bound. |

**Next theorem to test.** For every positive integer source, is $\limsup_{J\to\infty}E_J/\log(2+J)=\infty$? This would exclude trajectories with only $O_n(\log J)$ exceptional aligned triples. It is strictly beyond the estimate proved here and narrower than the bridge. Start with the seven possible exceptional block maps. For a block with $q$ ones and remainder $R$, the exact update is $8y_{j+1}=3^q y_j+(R+40-5\cdot3^q)$. A good run of length $h$ gives $y_{\rm end}=9^h(y_{\rm start}/8^h)$. At the next defect substitute this expression into the update and enforce divisibility by the next run's power of eight. This gives simultaneous congruences for the residual odd-prime powers and the remaining integer quotient. Attempt to bound successive long runs jointly; test the possibility of saturation with legal defect words and integer quotients. The present proof replaces that quotient by a height bound and loses the joint constraint. No argument yet forces a gain per defect. Even a proof of the proposed theorem would address only trajectories close to this particular word; a general bridge would still need a mechanism connecting unrestricted trajectories with unshifted prime factors and weighted occupation.
