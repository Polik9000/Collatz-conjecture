# Phase 5.3 — Midpoint CRT cuts for displacement one

## Research question and setup

Can a cut inside a contracting parity word exclude a displacement-one trajectory that passes the [Phase 2 canonical-start test](parity-word-enumerator.md)? Use the shortcut map $T(n)=n/2$ on even inputs and $T(n)=(3n+1)/2$ on odd inputs. A length-$j$ word records the first $j$ input parities. Write $w=PS$, with prefix length $k$, prefix odd count $a$, suffix length $s=j-k$ and suffix odd count $b=q-a$. Assume $3^q<2^j$ and seek $T^j(n)=n+1$.

For a length-$h$ word $U$ with $r$ ones, the integer remainder satisfies $2^hT^h(z)=3^r z+R(U)$ for each realizer $z$. Begin with remainder zero. Appending a zero keeps the remainder; appending a one replaces it by $3R(U)+2^h$. Thus the remainders below are integer numerators.

## Exact midpoint class

At $x=T^k(n)$ the prefix and suffix equations are

$$
2^k x=3^a n+R(P),\qquad 2^s(n+1)=3^b x+R(S).
$$

Reduce the prefix modulo $3^a$ and the suffix modulo $2^s$:

$$
x\equiv 2^{-k}R(P)\pmod{3^a},\qquad
x\equiv -3^{-b}R(S)\pmod{2^s}.
$$

Each inverse is taken in its displayed modulus. A modulus of one imposes no condition. The moduli are coprime, giving one class modulo $N=3^a2^s$ by the Chinese remainder theorem (CRT). Write $x_0(k)$ for its representative in $[1,N]$, using $N$ for residue zero. Every positive midpoint satisfies $x\ge x_0(k)$. Reducing the suffix has erased the endpoint displacement: every integer endpoint gives the same congruence.

Let $c\in[1,2^j]$ be the canonical least positive realizer of $w$. The classical parity-vector bijection gives all integer realizers as $c+2^jt$. The prefix equation then gives

$$
T^k(c+2^jt)=T^k(c)+Nt.
$$

The formula holds on all integer realizers when the two parity branches are extended to the integers. Since $c-2^j\le0$ and both branches preserve nonpositive integers, $T^k(c)-N=T^k(c-2^j)\le0$. Also $T^k(c)>0$. Hence $x_0(k)=T^k(c)$, even when the class is zero. At $k=0$ this gives $c$; at $k=j$ the suffix modulus is one. An all-even suffix has $R(S)=0$. These conventions also cover an empty prefix or suffix.

## Comparison with Phase 2

Let $B$ be any valid start upper bound common to the cuts of the word. The exact prefix upper bound and the bound using only prefix counts are

$$
U_{\mathrm{exact}}(k;B)=\frac{3^aB+R(P)}{2^k},\qquad
U_{\mathrm{ext}}(k;B)=\frac{3^aB}{2^k}+\left(\frac{3}{2}\right)^a-1.
$$

Rozier–Terracol Theorem 2.4 gives $R(P)/2^k\le(3/2)^a-1$. Its upper extremum has the zeros first and the ones last. Lemma 2.3 proves the associated order on remainders: replacing an adjacent 01 by 10 decreases the remainder. These results also supply the remainder comparisons relevant to the one-swap investigation. Substituting the canonical midpoint gives the exact difference

$$
x_0(k)-U_{\mathrm{exact}}(k;B)=\frac{3^a(c-B)}{2^k}.
$$

Thus every exact comparison has the sign of $c-B$. The extremal upper bound is at least the exact one. At $k=1$ the normalized prefix remainder is 0 for an even input or $1/2$ for an odd input, attaining the extremum in both cases. Consequently, for $j\ge2$,

$$
\bigl(\exists\, k,\ 1\le k<j:\ x_0(k)>U_{\mathrm{ext}}(k;B)\bigr)
\quad\Longleftrightarrow\quad c>B.
$$

For $j=1$ there is no interior cut. The unreduced endpoint equation still matters. Writing $D=2^j-3^q$, composition gives $R(w)=3^bR(P)+2^kR(S)$ and $Dn=R(w)-2^j$ for displacement one. Phase 2 already tests the integrality and admissible size of this start. For example, the eight-step word from 18 has five odd inputs and ends at 20. It passes every cut with the census bound $B=110$ below, although its displacement is two.

## Exact finite audit

The supplied [cut-by-cut CSV](../results/phase5.3/phase53_midpoint_cuts.csv) is the original Phase 5.3 audit artifact. A separate direct scan from each $3\le n\le4614$ to its first visit to 1 counted 593 paradoxical sequences, 550 distinct starts, and 20 sequences with displacement exactly one. Subsequent visits to 1 or 2 cannot give another paradoxical endpoint for these starts.

| $(j,q)$ | Starts with displacement one in the scan | Interior cuts |
|---|---|---:|
| (8, 5) | 7, 9, 19, 25 | 28 |
| (27, 17) | 166, 250, 333, 376 | 104 |
| (46, 29) | 91, 121, 243, 667, 889 | 225 |
| (54, 34) | 432 | 53 |
| (65, 41) | None | 0 |
| (73, 46) | 487, 649, 865, 1153, 2307, 3643 | 432 |
| (92, 58) | None | 0 |

The CSV has 842 data rows and 17 columns. One row represents one interior cut. Its start bound is obtained by maximizing $R(w)$ at fixed $(j,q)$ in the displacement-one equation:

$$
B=\left\lfloor\frac{2^{j-q}(3^q-2^q)-2^j}{2^j-3^q}\right\rfloor.
$$

The independent exact-integer audit matched all 842 rows, including the rational upper bounds recorded as numerator and denominator. Every CRT representative equalled the direct midpoint and no cut gave a strict contradiction. The case $(54,34)$ shows why reducing to coprime $(j,q)$ would omit a genuine trajectory. The count of 20 applies to the stated finite range.

## Prior art, closure and open question

The parity-vector bijection and the affine iterate already give the progression used in the proof. Rozier–Terracol v5, revised 17 May 2026, supplies the remainder extrema (Theorem 2.4), the finite census (Section 5 and Appendix C), and the displacement-one cases (Appendix B). Conjecture 6.1, the global exclusion of paradoxical starts above 4614, remains open. [arXiv record](https://arxiv.org/abs/2502.00948) · [v5 text](https://arxiv.org/html/2502.00948v5) · [journal DOI](https://doi.org/10.1016/j.disc.2026.115167)

The equivalence proves the limitation at every length with an interior cut. For a common start bound, scanning all cuts has exactly the rejection power of $c>B$. A different inequality on intermediate orbit values could carry independent information. This calculation settles only the proposed comparison; it leaves the general displacement-one problem and the Collatz conjecture open.

**Final status: NO-GO — approach does not provide a new sufficient route.**
