# Phase 5.6 — Finite parity patterns and the weighted wave-start bridge

4 December 2026. **Proved (Lemma E).** Every finite parity word admits arbitrarily large positive realizers whose marked wave starts have simultaneously bounded parts supported on any prescribed finite prime set. The bound depends only on the number of marks and the pool. This extends [Phase 5.5, Proposition 2](phase5.5-report.md) from a repeated three-step block to arbitrary finite wave and gap shapes. The fixed-source bridge remains open.

## 1. Words, waves and clocks

Use the positive shortcut map of [Phase 5.4](phase5.4-report.md). Write $x_0=n$ and $x_{i+1}=T(x_i)$, with $T(x)=x/2$ on even inputs and $T(x)=(3x+1)/2$ on odd inputs. A length-$L$ word $w=(e_0,\ldots,e_{L-1})$ records the parities of the **inputs** $x_0,\ldots,x_{L-1}$ of $L$ transitions. The parity of the output $x_L$ is free. Admissibility means existence of a positive integer realizer. Section 3 proves this for every binary word, including the empty word.

A certified start is an offset $a$ with $0\le a$, $a+1<L$, $e_a=e_{a+1}=1$, and either $a=0$ or $e_{a-1}=0$. The marks form any subset of these offsets. The initial position uses the one-sided orbit convention. In an interior window a preceding even input is needed to certify its first position as an actual start. A trailing pair of ones can certify a start while leaving the full length unspecified. To prescribe the exact length, record the first following zero. A lone final one cannot certify a start.

At an odd start $\mu=x_a$, let $k=v_2(\mu+1)$. Through $j=k$, repeated odd steps give $x_{a+j}+1=3^j(\mu+1)/2^j$. The right side is even for $j<k$, permitting the induction, and odd at $j=k$. A wave consists of the $k\ge2$ odd inputs and excludes the even endpoint. Singleton odd runs occur between waves but carry no wave weight.

For finite $S$ put $[z]_S=\prod_{p\in S}p^{v_p(z)}$ and $b_S(z)=z/[z]_S$ for $z\ge1$. An empty product equals one. Lemma E bounds the $S$-part $[z]_S$. The bridge tests the outside cofactor $b_S(z)$.

## 2. Exact affine transition

For $d$ transitions starting at $x_t=\mu$, let $a_0<\cdots<a_{q-1}$ list the odd input offsets in $[0,d)$. Let $q_i$ count those strictly below $i$. In $2^i x_{t+i}=3^{q_i}\mu+R_i$ start with $R_0=0$. An even input preserves $R_i$. At an odd input, $2^{i+1}x_{t+i+1}=3(2^i x_{t+i})+2^i$, so $R_{i+1}=3R_i+2^i$. Each odd input introduces one summand, multiplied by three once for each later odd input. Thus

$$
2^d x_{t+d}=3^q\mu+R,\qquad R=\sum_{j=0}^{q-1}2^{a_j}3^{q-1-j}.
$$

The exponents of two increase strictly. The exponents of three decrease from $q-1$ to zero, each once. The empty sum is zero, and $R>0$ whenever $q>0$. Induction against the all-odd recurrence, whose solution is $3^i-2^i$, gives $R\le3^d-2^d$.

For consecutive starts $x_{t+d}=\mu_{\rm next}$. The word begins with the entire first wave, ends in zero, and allows arbitrary even gaps and intervening singleton odd runs. The derivation covers each of these. There are $d$ shortcut steps, $d$ ordinary divisions by two and $q$ ordinary multiplications by three with addition of one, hence $d+q$ ordinary steps.

| Recorded parities | Inputs for the transition ending at $x_{t+d}$ |
|---|---|
| Inputs $x_t,\ldots,x_{t+d-1}$ | Use all $d$ bits. |
| Endpoint-inclusive states $x_t,\ldots,x_{t+d}$ | Use the first $d$ bits. The last bit describes the output. |
| Outputs $x_{t+1},\ldots,x_{t+d}$ | Supply the parity of $x_t$ and omit the terminal output bit. |

Certifying that the terminal output begins a wave requires its predecessor to be even and the bits at $t+d,t+d+1$ to be one. Include these bits when preserving the extended word. Neither enters the sum for this transition.

## 3. Exact realization and Lemma E

Fix a positive realizer $r$. Write $u_a=x_a(r)$ and $Q_a=\sum_{i<a}e_i$. For every integer $t\ge0$,

$$
x_a(r+2^L t)=u_a+c_a t,\qquad c_a=3^{Q_a}2^{L-a},\qquad 0\le a\le L. \tag{1}
$$

The formula at zero is the given perturbation. For $a<L$ the slope is even, preserving the input parity. The next step divides the difference by two and multiplies it by three exactly when $e_a=1$. Induction proves (1), including the output. Positivity follows from the positive source and preservation of positivity by $T$.

To prove existence, start with the empty word, which occupies the sole residue class modulo one. If a length-$a$ prefix occupies one class modulo $2^a$, its two lifts modulo $2^{a+1}$ have time-$a$ outputs differing by the odd number $3^{Q_a}$ when their positive representatives differ by $2^a$, by (1). The parity is constant within each lift, again by (1). Exactly one lift gives either requested next bit. Thus every length-$L$ word occupies exactly one positive-source class modulo $2^L$.

**Lemma E.** For every finite word, every set $A$ of $m\ge1$ certified marks, every finite prime set $S$, and every $H>0$, there is a positive source $n>H$ realizing the word such that for every $a\in A$,

$$
[x_a(n)]_S\le B(m,S)=\prod_{p\in S,\ p\ge5}p^{\lfloor\log_p m\rfloor}.
$$

One arithmetic progression of sources works. After deleting a finite initial segment its states from $x_0$ through $x_L$ are pairwise distinct within each realization. For zero marks the valuation condition is vacuous and the realization and distinctness assertions still apply.

**Proof.** Use (1) with a positive representative $r$ of the source class.

- At 2, each marked value is odd for every parameter, so its valuation is zero.
- If $3\in S$, choose $r+2^L t\not\equiv0\pmod3$. Exactly one parameter class modulo three is forbidden since $2^L$ is a unit. Before the first odd input, halving preserves nondivisibility by three. Every odd step resets the output residue to $1/2\equiv2\pmod3$, and subsequent halvings preserve nondivisibility. This covers the initial mark as well as a first mark preceded only by even inputs. Later slopes can vanish modulo three.
- For each $p\in S$ with $p\ge5$, let $M_p=p^{h_p}$ be the least positive power exceeding $m$. Every $c_a$ is a unit modulo $M_p$. Precisely one class per mark is forbidden:

$$
M_p\mid x_a(r+2^L t)\quad\Longleftrightarrow\quad t\equiv-u_a c_a^{-1}\pmod{M_p}.
$$

If these residues take $d_p$ distinct values, exactly $M_p-d_p\ge M_p-m>0$ classes remain. Choose one. Every mark now has $v_p(x_a)\le h_p-1=\lfloor\log_p m\rfloor$.

The chosen moduli are pairwise coprime. CRT gives one parameter class meeting all choices. With no moduli, every parameter works. Taking its nonnegative representatives gives arbitrarily large positive sources and, since every slope is positive, arbitrarily large values at all marks. Multiplication of the valuation bounds proves the claim.

Finally, for $a<b$ the slope ratio $c_a/c_b=2^{b-a}/3^{Q_b-Q_a}$ differs from one by unique factorization. Each pair of state expressions coincides for at most one parameter. The finitely many pairs therefore exclude at most finitely many parameters. This optional strengthening includes the final output and makes no claim of distinctness beyond it. ∎

**Sharp example for five marks and $S=\{5\}$.** The word `1110111011101101011` has positive representative $418535\in[1,2^{19}]$. Direct iteration and (1) give the following residues for the parameter of $418535+2^{19}t$.

| Mark $a$ | 0 | 4 | 8 | 12 | 17 |
|---|---:|---:|---:|---:|---:|
| $u_a$ | 418535 | 706279 | 1191847 | 2011243 | 1696987 |
| Forbidden $t\bmod5$ | 0 | 1 | 4 | 3 | 2 |

These exhaust all classes, so every positive realizer has a marked multiple of five. The last two bits certify the last mark. Modulo 25 the lemma gives simultaneous $S$-parts at most five, proving sharpness in this example.

## 4. Consequences and scope

With the word and $S$ fixed, on the progression $\log b_S(\mu)\ge\log\mu-\log B(m,S)>\sqrt{\log\mu}$ eventually at all marks simultaneously. Thus even specifying all consecutive-wave junctions, singleton runs and even gaps over any finite window cannot force capture by the prescribed pool uniformly over positive sources. To count all starts before a finite cutoff, append a lookahead bit to classify a possible start at its last input.

[Phase 5.5](phase5.5-report.md) distinguishes an infinite model of inequalities that fails exact junctions (Proposition 1) from exact prefixes with changing sources for a repeated block (Proposition 2). Lemma E extends the latter conclusion to arbitrary finite words. The following distinctions are essential.

| Object | Information established |
|---|---|
| Affine endpoint equation | Necessary equality for the segment. Wave boundaries require the parity data above. |
| Finite positive realization | Lemma E supplies the entire word and simultaneous bounds on a progression of sources. |
| Compatible infinite parity sequence | Nested parity classes determine a source in the 2-adic integers. Finite CRT choices at different lengths need not agree. |
| Orbit of one fixed positive integer | The positive source must be the same at every horizon. Separate finite realizations supply no such assertion. |

For a divergent positive orbit ($x_t\to\infty$), [Phase 5.4](phase5.4-report.md) gives lower limiting total wave-time share at least $2\log_3 2-1$. Define $P_S(\mu)$ by $\log b_S(\mu)\le\sqrt{\log\mu}$ using natural logarithms. For starts before $N$, $F_N$ sums full eligible lengths, while $W_N$ sums their clipped lengths $\min(k,N-t)$ at start time $t$. All $N$ shortcut inputs count in the denominator. Theorem D assumes fixed $n,S$, $N\ge2$ and distinct inputs $x_0,\ldots,x_{N-1}$. It gives an effective constant $C_{n,S}$ with

$$
W_N(P_S)\le F_N(P_S)\le C_{n,S}\,N\frac{\log\log(3N)}{\log(3N)}.
$$

Divergence implies distinctness at every horizon because repetition implies eventual periodicity. The target asks whether every divergent positive orbit admits one fixed finite $S$ and $\delta>0$ with $\limsup_N W_N(P_S)/N\ge\delta$. This would contradict D for the same $n,S$. So would an infinite limsup of $W_N(P_S)\log(3N)/(N\log\log(3N))$ for some fixed $S$ on every divergent orbit. A positive finite limsup at that scale need not exceed $C_{n,S}$. Lemma E establishes neither lower bound. Divergence and nontrivial cycles remain open.

For a fixed positive source $n$, the canonical positive representative of its length-$L$ prefix equals $n$ once $2^L\ge n$. The freedom to add $2^Lt$ in (1) gives no control at that particular representative. This identifies the outstanding fixed-source compatibility question.

## 5. Finite verification and literature

The original temporary script and standalone output log were unavailable at integration. The [reconstructed verifier](../results/phase5.6/verify.py) reproduces the recorded counts using Python integers. Run from the repository root with assertions enabled:

```sh
python results/phase5.6/verify.py
```

For every binary word of lengths 0 through 12, take all certified marks and $S=\{2,3,5,7,11\}$. The canonical source is the representative of $-R(3^q)^{-1}\bmod2^L$ in $[1,2^L]$. Choose the least allowed parameter residue for each modulus, take their product $D$ and the least nonnegative CRT solution $t_0$. Test $t=t_0+(2^{L+2}+j)D$ for $j=1,2$. Repeat on the displayed 19-bit example and on `110` repeated 26 times, which exercises modulus 125.

| Run | Words | Trajectories | Shortcut transitions | Marked occurrences | Consecutive marked pairs |
|---|---:|---:|---:|---:|---:|
| Exhaustive through length 12 | 8,191 | 16,382 | 180,228 | 22,528 | 8,116 |
| Additional examples | 2 | 4 | 194 | 62 | 58 |

The checks compare ordinary iteration (separate odd operation and halving), shortcut iteration with a detector using $x_a\equiv3\pmod4$ and the predecessor, and direct affine sums at every prefix and consecutive marked pair. They check the parity word, positivity, distinctness through the final output, forbidden classes against enumeration, and the bound by stripping prime powers. The 19-bit example also has its five residues checked individually. The exhaustive counts concern all marks at once and two parameters per word. The arbitrary subsets, prime sets and unbounded parameters are covered by the proof.

**Targeted literature.** Everett's Theorem 1 gives the finite parity bijection and affine dependence on the source-class parameter for this shortcut map. Applying the formula to prefixes gives (1), also derived in [Phase 4, Theorem 2.1(c)](run-realizer-arithmetic.md). Lemma E adds finite prime-power avoidance to those linear expressions using CRT. Bernstein and Lagarias give the infinite parity conjugacy on the 2-adic integers and its permutations modulo powers of two. This explains the 2-adic interpretation of nested classes. Priority for the explicit bound $B(m,S)$ was not established. [Everett (1977)](https://doi.org/10.1016/0001-8708(77)90087-1) · [Bernstein and Lagarias (1996)](https://doi.org/10.4153/CJM-1996-060-x)
