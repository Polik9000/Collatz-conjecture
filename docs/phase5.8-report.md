# Phase 5.8 — Exact defect dynamics and superlogarithmic growth

**Research result, 4 December 2026.** For every fixed positive integer source of the shortcut Collatz map, the number of aligned three-input blocks different from 110 satisfies
\[
                    \lim_{J\to\infty}\frac{E_J}{\log(2+J)}=+\infty .
\]
The proof uses the rational-coefficient, several-place Subspace Theorem. It gives an eventual lower bound for each prescribed multiple of the logarithm. It gives neither an explicit threshold nor a positive density bound. The fixed-prime weighted bridge remains open.

## 1. Baseline and independent audit

I read the supplied Phase 5.7 report and verifier and compared them with the archived report and verifier at the head of PR #9. The GitHub snapshot has main at `53f1c3e7cb80669b12cf3a42fd4606626cb96b6c`. PR #9, head `cf3ec761d0662c78a529e5cfb0f43ca7a6042bc9`, was merged into the Phase 5.6 branch. PR #8 remains open against main at head `bb2b80d180c5c86cb0c2674e3e40d75a9b8d1e29`. The archived version includes the eight updates, the expanded Yu citation and the corrected finite-horizon qualifications. I reran the archived verifier with assertions enabled. It gave 8,188 short words, 29,698 total clipped inputs, 2,256 eligible clipped and 2,608 eligible full inputs at the canonical sources, and the 703 witness with 52 total and zero eligible inputs through time 100. The proofs below do not require the computational cutoff or Yu's theorem. [Archived report](https://github.com/Polik9000/Collatz-conjecture/blob/cf3ec761d0662c78a529e5cfb0f43ca7a6042bc9/docs/phase5.7-report.md) · [Archived verifier](https://github.com/Polik9000/Collatz-conjecture/blob/cf3ec761d0662c78a529e5cfb0f43ca7a6042bc9/results/phase5.7/verify.py) · [PR #8](https://github.com/Polik9000/Collatz-conjecture/pull/8) · [PR #9](https://github.com/Polik9000/Collatz-conjecture/pull/9)

Let \(x_0=n\ge1\), and let \(T(x)=(3x+1)/2\) on odd inputs and \(x/2\) on even inputs. Block \(j\) reads the parities at times \(3j,3j+1,3j+2\). Its output \(x_{3j+3}\) supplies the next block's first input. Write \(y_j=x_{3j}+5\), and count defects on \([0,J)\). Unqualified logarithms are natural.

A good block is equivalent to \(8\mid y_j\) (§2). Its shifted output is \(9y_j/8\). Iterating, and using coprimality of 8 and 9, at least \(h\) successive good blocks are equivalent to \(8^h\mid y_j\). The maximum length from that state is exactly \(\lfloor v_2(y_j)/3\rfloor\), including zero. For one shortcut step, \(T(x)+5\le(3/2)(x+5)\) on either branch. Thus
\[
 y_j\le(n+5)(9/8)^j3^{E_j},\qquad y_j\le(n+5)(27/8)^j .
\]
There are infinitely many defects because a finite positive shifted state cannot support an all-good tail. Write \(s_0=0\), and let \(s_k\) be the number of blocks consumed just after defect \(k\). Then \(E_{s_k}=k\), and the intervening good run has length \(s_{k+1}-s_k-1\). With \(r=\log_8 9\), \(a=1+\log_8(n+5)\), \(b=\log_8 3\), divisibility and height give
\[
 s_{k+1}\le r s_k+a+bk,\qquad
 s_k\le C_n r^k,\qquad C_n=\frac a{r-1}+\frac b{(r-1)^2}.
\]
The last inequality sums \(\sum_{i\ge0}(a+bi)r^{-i-1}\). Since \(s_{E_J}\le J<s_{E_J+1}\), this proves the Phase 5.7 bound \(E_J>\log J/\log r-1-\log C_n/\log r\) for \(J\ge2\). Its coefficient and endpoint conventions check out. It leaves every sufficiently large fixed logarithmic coefficient possible on its own.

## 2. Three-input maps and maximal good runs

For input bits \(b_0,b_1,b_2\) in time order, write \(2^i x_i=3^{Q_i}x_0+R_i\). An even bit leaves the remainder unchanged. An odd bit changes it to \(3R_i+2^i\). Starting at zero gives \(R_v=\sum_{i:b_i=1}2^i3^{\sum_{t>i}b_t}\). Thus \(8y'=3^{q_v}y+D_v\) with \(D_v=R_v+40-5\cdot3^{q_v}\). The last two columns give the input class of the shifted state and the rational fixed point in the original coordinate.

| Input word | \(q_v\) | \(R_v\) | \(D_v\) | \(y\bmod8\) | fixed \(x=R_v/(8-3^{q_v})\) |
|---|---:|---:|---:|---:|---:|
| 000 | 0 | 0 | 35 | 5 | 0 |
| 001 | 1 | 4 | 29 | 1 | 4/5 |
| 010 | 1 | 2 | 27 | 7 | 2/5 |
| 011 | 2 | 10 | 5 | 3 | −10 |
| 100 | 1 | 1 | 26 | 2 | 1/5 |
| 101 | 2 | 7 | 2 | 6 | −7 |
| 110 | 2 | 5 | 0 | 0 | −5 |
| 111 | 3 | 19 | −76 | 4 | −1 |

Each shifted residue is \(-D_v3^{-q_v}\bmod8\). All eight are distinct. Every integer has an actual input word, so the divisibility test selects the indicated word in both directions. No single triple has a positive integer fixed point. In particular \(y=0\) is the all-good exception outside the domain. For a repeated composite word of \(d\) bits with \(q\) ones, any fixed point must equal \(R/(2^d-3^q)\). Conversely its odd denominator gives a well-defined 2-adic source realizing all repetitions, by the unique residue property at every level. Composite words can have positive integer fixed points, e.g. 10 at 1. Every eventually periodic positive orbit has eventually periodic aligned blocks. Each tail period contains a defect by the all-good exclusion, so its defect count is linear with positive rational slope.

## 3. Exact transport through defects

Suppose \(h\) is the maximal number of good blocks starting at \(j\). Then \(y_j=8^h u\), \(8\nmid u\), and \(y_{j+h}=9^h u\). The reduced quotient can be even. Because \(9^h\equiv1\pmod8\), the table reads the next defect directly from \(u\bmod8\). All seven occur for every \(h\), by taking sufficiently large positive \(u\) in the indicated class. Consecutive defects have intervening length zero.

Given the next defect \(v\), put \(A=3^{q_v}9^h\) and \(B=Au+D_v\). The post-defect state is \(B/8\) in shifted coordinates. For the actual positive trajectory \(B>0\). For any \(t\ge0\), the condition to see this defect followed by **at least** \(t\) good blocks is exactly
\[
 u\equiv -D_v A^{-1}\pmod{8^{t+1}}.
\]
The reduction modulo eight already certifies the defect. For **exactly** \(t\), delete the one lift that survives modulo \(8^{t+2}\). The remaining seven lifts prescribe the next defect. Equivalently, if \(h'\) is the actual next maximal length, the exact transport is
\[
 h'=\lfloor v_2(B)/3\rfloor-1,\qquad
 u'=B/8^{h'+1},\qquad 8\nmid u',\qquad
 8^{h'+1}u'-D_v=3^{2h+q_v}u .
\]
In particular \(8^{h'+1}u'\equiv D_v\pmod{3^{2h+q_v}}\). For \(h\ge2\) this gives \(v_3(u')=v_3(D_v)\), since \(2h+q_v>v_3(D_v)\) in all seven rows. Division has retained an odd-prime constraint, although it concerns the shifted quotient.

There is no incompatibility of finite prescribed types and gaps when the source is free. One can prescribe the next reduced quotient modulo eight and solve backwards, because \(A\) is a unit at two. More generally, lifting a length-\(L\) source by \(2^L\) changes its output by the odd number \(3^{Q_L}\) and preserves its first \(L\) bits. Induction therefore gives a unique residue per finite word and a unique inverse-limit source per infinite word. The least positive representatives of nested words are nondecreasing and give one positive integer source exactly when eventually constant. Finite solutions may be taken arbitrarily large.

**A one-defect bound with fixed quotient.** For each fixed \(u>0\) and allowed \(v\), as the incoming \(h\) tends to infinity over such examples, \(h'=o(h)\). Indeed, if \(h'\ge\epsilon h\) infinitely often, use the vector \((9^h,1)\). At 2 replace the second coordinate form by \(3^{q_v}u X_1+D_v X_2\), retaining the first. Its coefficient \(D_v\ne0\) gives independence. At infinity and 3 use the coordinates. The product in the Subspace Theorem is at most \(8^{-\epsilon h}\), since \(9^h\) is a unit outside these places. Finitely many rational lines cannot contain infinitely many distinct directions \((9^h,1)\). This argument has no uniformity in \(u\). For free \(u\), any pair \((h,h')\) is possible even with the defect fixed. The following proof accommodates a varying quotient and possible exact cancellations.

## 4. A bounded number of defects in a multiplicative window

**Window theorem.** Fix \(n\ge1\) and an integer \(m\ge0\). Put \(K=1+4(m+1)\). For all sufficiently large integers \(j\), the aligned blocks with indices in \([j,Kj)\) contain at least \(m+1\) defects. The threshold may depend on both \(n\) and \(m\).

**External input.** Use the rational specialization of Schlickewei's Subspace Theorem. Let \(d\ge2\), \(V=\{\infty,2,3\}\), and at each place take \(d\) fixed independent rational linear forms in \(d\) variables. For every \(\eta>0\), integer vectors \(X\ne0\) satisfying
\[
 \prod_{p\in V}\prod_{i=1}^{d}|L_{i,p}(X)|_p\le \|X\|_\infty^{-\eta}
\]
lie in a finite union of proper rational linear subspaces. Here \(|p|_p=p^{-1}\), and \(\|X\|_\infty=\max_i |X_i|\). In the primitive formulation with \(r=d\), divide by the positive gcd \(g\). The product divides by \((g|g|_2|g|_3)^d\ge1\), and the right side increases. Thus the stated implication applies also with large common factors. [Schlickewei, primary paper](https://www.sciencedirect.com/science/article/pii/0022314X77900737) · [Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) · [Bilu, Theorem 2.3′](https://www.numdam.org/item/AST_2008__317__1_0.pdf)

**Proof.** Suppose there are failing windows with \(j\to\infty\). At most \(m\) defects split the good blocks into at most \(m+1\) runs, allowing empty and boundary runs. The longest run has length
\[
 h\ge ((K-1)j-m)/(m+1)\ge 2j .
\]
Let it start at block \(j+b\), and write \(Y=y_j\). Then \(0\le b\le(K-1)j\) and \(8^h\mid y_{j+b}\). For the preceding \(b\) blocks in that window let \(Q\) be their total odd count, and \(Q_{>t}\) the odd count strictly after their relative block \(t\) and before \(b\). Expanding the exact updates gives
\[
 F=8^b y_{j+b}=3^Q Y+
         \sum_{\substack{0\le t<b\\t\ \mathrm{defective}}}
              D_{v_t}\,8^t3^{Q_{>t}}.                                      \tag{1}
\]
The factors of eight count blocks *before* the additive term, and the factors of three count odd inputs *after* it. Multiplying one more update by \(8^b\) verifies (1) inductively, also for \(b=0\). Positivity and the final good run give
\[
                  F\ne0,\qquad |F|_2\le8^{-b-h}.                           \tag{2}
\]

Pass to an infinite subsequence on which the number and ordered types of the defects before \(b\) are fixed. The integer coordinates are \(X_0=3^QY\) and one \(X_i=8^t3^{Q_{>t}}\) per such defect, in order. All are positive. Their number is at most \(m+1\). Three bounds hold for **every nonempty subset** of these coordinates:
   
1. The coordinate product over \(V\) is at most \(Y\). Each pure \(2,3\)-power contributes exactly one across the three places, and the distinguished coordinate contributes \(Y|Y|_2|Y|_3\le Y\).
2. For each retained coordinate \(X_i\), \(|X_i|_2^{-1}\le8^b Y\). For an ordinary coordinate this factor is \(8^t\); for the distinguished one it is \(2^{v_2(Y)}\le Y\).
3. There exists \(C=C(n,m)>0\) with \(\log\max_i X_i\le Cj\). Indeed \(Q\le3b\), \(b\le(K-1)j\), and \(Y\le(n+5)(27/8)^j\). For instance \(C=1+\log(n+5)+\log(27/8)+(K-1)(\log8+3\log3)\) suffices for \(j\ge1\).

Among representations of this same varying number \(F\) as a **fixed rational linear combination** of a subset of the original coordinates on an infinite subsequence, take one with least support size \(d\). Such a representation exists by (1), and \(d>0\) by (2). Remove zero coefficients. On this subsequence denote the retained vector by \(Z\) and the form giving \(F\) by \(L\).

At infinity and 3 use the coordinate forms. At 2 replace one retained coordinate form, say \(Z_i\), by \(L\), keeping the others. Linear independence at 2 follows from the nonzero coefficient at \(i\). The three bounds and (2) give the following product estimate for this very same support:
\[
 P\le Y\,|F|_2\,|Z_i|_2^{-1}
    \le Y^2 8^{-h}
    \le(n+5)^2\left(\frac{(27/8)^2}{8^2}\right)^j.                        \tag{3}
\]
The base is \(729/4096<1\). Choose \(c=\tfrac12\log(4096/729)>0\). Eventually \(P\le e^{-cj}\le\|Z\|_\infty^{-c/C}\). All forms and the dimension are fixed before applying the theorem, while \(j\) tends to infinity.

If \(d\ge2\), one proper rational subspace contains infinitely many of these vectors. A fixed rational homogeneous relation there has some nonzero coefficient. Eliminate that coordinate from \(L\) using the relation. This represents the **same nonzero** \(F\) on an infinite subsequence using fewer original coordinates with fixed rational coefficients, contrary to minimality. If \(d=1\), \(L(Z)=aZ_1\) for a fixed \(a\ne0\). Then
\[
 P=|a|_2 |Z_1|_\infty|Z_1|_2|Z_1|_3\ge |a|_2,
\]
since a nonzero integer's product here is its positive part coprime to six. This contradicts (3) directly. These alternatives exhaust all exact cancellation and repeated-coordinate cases, and prove the window theorem. No independence of the original summands or nonvanishing of every subsum has been assumed.

**Passage to all horizons.** Keep \(m\) fixed. Use disjoint half-open windows \([K^a,K^{a+1})\) beyond the threshold, stopping at \(K^{\lfloor\log_K J\rfloor}\le J\). Consequently
\[
 E_J\ge (m+1)\lfloor\log_K J\rfloor-O_{n,m}(1),\qquad
 \liminf_{J\to\infty}\frac{E_J}{\log(2+J)}
       \ge\frac{m+1}{\log(1+4(m+1))}.
\]
The right side is unbounded as \(m\to\infty\). The order of quantifiers is essential: for each desired constant, first fix a sufficiently large finite dimension bound and only then let the horizon grow. This proves the claimed infinite **limit**. It rules out a bounded ratio even on an unbounded subsequence for one fixed positive source. The proof gives no explicit rate at which the ratio goes to infinity. The local congruence alone would permit an arbitrary next run; (1) retains the arithmetic shared by several defects and controls its one unrestricted coefficient by the height at the *beginning* of the window.

## 5. Counterexample attempts and exact experiments

A plausible way to approach the old bound is a sequence of geometrically spaced defects, with growth factor below \(r=\log_8 9\approx1.0566\). Take defect indices \(d_0=20\), \(d_{i+1}=d_i+\lceil d_i/20\rceil\), choose word 111 at these indices and 110 elsewhere. The inequalities \((21/20)d_i\le d_{i+1}\le (21/20)d_i+1\) imply \(d_i=\Theta((21/20)^i)\). Thus \(E_J=\log J/\log(21/20)+O(1)\), with a coefficient allowed by the old asymptotic inequality. Every finite prefix has positive realizers, and the nested prefixes give one 2-adic source. The window theorem excludes a positive integer inverse limit. This argument leaves its rationality unspecified. Simpler all-good prefixes have canonical sources \(8^J-5\) and inverse limit \(-5\).

The [companion program](../results/phase5.8/verify.py) runs with Python 3.9+ and assertions enabled. It iterates the original shortcut branches, derives the three input bits at each step, and checks both unshifted and shifted block maps. It scanned all 8,192 sources from 1 through 8,192 for 128 aligned blocks each (1,048,576 blocks), continuing through any cycle. At each defect it recorded its zero-based position, type, preceding run length and reduced quotient, and following maximal length and quotient. The latter can extend beyond the observation window and is computed exactly by valuation. The final partial run counts towards the longest *observed* streak. Run `python3 results/phase5.8/verify.py` to reproduce the summaries, or `python3 results/phase5.8/verify.py --records events.csv.gz` for the event-level file. All sequence decisions use integers.

| Horizon \(J\) | Minimum \(E_J\) | First minimizing source | Minimum ratio to \(\log(2+J)\), rounded |
|---:|---:|---:|---:|
| 4 | 0 | 4091 | 0 |
| 8 | 3 | 123 | 1.303 |
| 16 | 9 | 2043 | 3.114 |
| 32 | 22 | 2043 | 6.239 |
| 64 | 54 | 2043 | 12.889 |
| 128 | 118 | 2043 | 24.242 |

The longest observed streak was four, first attained by 4091 at block zero. Aggregate defect counts in word order 000, 001, 010, 011, 100, 101, 111 were respectively 17,120, 20,901, 468,957, 17,145, 20,213, 465,935, 20,379. The cycle on 1 and 2 contributes many 010 and 101 blocks.

| Source 2043, defect index | Word | Preceding \((h,u)\) | Following \((h',u')\) |
|---:|---|---|---|
| 3 | 111 | (3, 4) | (1, 1229) |
| 5 | 000 | (1, 1229) | (0, 1387) |
| 6 | 011 | (0, 1387) | (0, 1561) |
| 7 | 001 | (0, 1561) | (0, 589) |
| 8 | 000 | (0, 589) | (0, 78) |
| 9 | 101 | (0, 78) | (1, 11) |
| 11 | 011 | (1, 11) | (1, 14) |

The quotient can increase or decrease, and a zero-length run can precede a positive one. The verifier also constructs each of the seven defects for every pair in \(h\in\{0,1,4,17\}\), \(h'\in\{0,1,6,32\}\), then checks all bits by direct iteration, including the terminating defect. For the geometric construction it independently recovers the canonical residue from the unshifted affine formula and checks the full trace:

| Prefix length in blocks | 32 | 64 | 128 | 256 | 512 |
|---|---:|---:|---:|---:|---:|
| Defects | 7 | 19 | 32 | 45 | 59 |
| Bit length of canonical positive source | 95 | 191 | 382 | 767 | 1531 |

The cutoff illustrates the distinction between changing finite witnesses and a single source. The asymptotic exclusion comes from §4.

## 6. What reaches the weighted bridge

A wave begins at \(a=0\) or after an even input, has at least two consecutive odd inputs, and ends immediately before the first even input. Its length is \(k=v_2(\mu+1)\) for \(\mu=x_a\). For a finite prime pool \(S\), set \([\mu]_S=\prod_{p\in S}p^{v_p(\mu)}\), \(b_S(\mu)=\mu/[\mu]_S\), and \(P_S(\mu)=[\log b_S(\mu)\le\sqrt{\log\mu}]\). Each eligible start before \(N\) contributes \(\min(k,N-a)\) to \(W_N(P_S)\), even if its next odd input is outside the horizon.

There is an exact accounting with a useful error bound. At \(N=3J\), let \(G\) be the good blocks whose first input is at time zero or has an even predecessor. Each contributes a separate wave of length exactly two with start \(y_j-5\). An excluded good block must follow a defect, because every good block ends with an even input. There are at most \(E_J\) excluded good blocks. Every other wave input inside the horizon lies either in a defective block (at most \(3E_J\) positions) or among the first two inputs of an excluded good block (at most \(2E_J\) positions). Disjointness of maximal waves, including a clipped terminal wave, therefore gives
\[
 W_{3J}(P_S)=2\sum_{j\in G}\mathbf1_{P_S(y_j-5)}+R_{J,S},\qquad
                         0\le R_{J,S}\le5E_J .
\]
This is an upper bound on the unclassified weight. A lower bound on \(E_J\) cannot reverse it. Some defects contain no odd inputs; others join odd runs across a boundary. Source 1 has \(E_J=J\) and zero wave weight for all horizons and all pools. It tests the local implication, while the conjectured bridge specifically concerns divergence. Even unbounded total wave weight on finite positive prefixes can escape every fixed pool in the eventual sense established for the canonical Phase 5.7 family.

For a hypothetical divergent positive orbit, Theorem D gives \(W_N(P_S)/N\to0\) for each fixed \(S\). The requested positive lower limsup for one such \(S\) and one \(\delta>0\) would exclude divergence. The 2- and 3-adic information above controls shifted sums and quotients. It supplies no lower bound for \([y_j-5]_S\) at the clean starts or for eligible weight among the remaining waves. Superlogarithmic growth is compatible with zero defect density. No weighted bridge or conclusion about the Collatz conjecture follows here.

## 7. Literature, scope and next question

Everett's finite parity theorem and the Bernstein–Lagarias 2-adic conjugacy underlie the finite-word and inverse-limit constructions. Rational cycles and their affine fixed points have a classical treatment by Halbeisen and Hungerbühler. The recent public manuscript on sparse periodic itineraries treats agreement with rational periodic shadows and holes in repeating residue classes across periods. Its hypotheses on skeletons differ from a bound on the number of defects in a single moving time interval. No result from that manuscript is needed here. [Everett (1977)](https://www.sciencedirect.com/science/article/pii/0001870877900871) · [Bernstein–Lagarias (1996)](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/3x-1-conjugacy-map/6975BB4A8C46CF6842217043AAF9EC13) · [Halbeisen–Hungerbühler](https://www.math.ch/norbert.hungerbuehler/publications/Optimal_bounds_for_the_length_of_rational_Collatz_cycles.pdf) · [Sparse periodic itineraries, §§1, 5–6](https://rstation.ai/problems/collatz/papers/172/v1)

Subspace methods for integers with few nonzero digits give a related precedent for estimating prime parts of sparse expressions. In (1) the coefficients include suffix powers of three and one moving orbit state. The proof uses the classical Subspace Theorem itself, with a window argument and elimination of exceptional subspaces as given above. The search did not establish bibliographic priority for the resulting defect theorem. [Bugeaud, sparse digits and bounded prime factors](https://irma.math.unistra.fr/~bugeaud/travaux/StroblRev1.pdf) · [Bugeaud–Kaneko, digital representation of smooth numbers](https://irma.math.unistra.fr/~bugeaud/travaux/NonzeroSunitsRev.pdf)

**Next mathematical question.** Can the threshold in the window theorem be bounded effectively in terms of \(n,m\)? A concrete first case is two defects before the terminal good run. Bound the valuations of the three-term sum in (1), including its moving initial coefficient and the cases of exact two-term cancellation. An explicit uniform dependence on the number of terms could turn the qualitative limit into a rate. For the original bridge, a different estimate would be required on the unshifted cofactors of actual wave starts with one fixed prime pool; optimizing the window constant alone cannot give it.

The research was completed before this archival pull request.
