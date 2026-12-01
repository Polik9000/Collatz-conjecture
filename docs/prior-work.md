# Prior work and novelty audit

**Literature search checked: 1 December 2026.** This is a focused search, not a claim that every paper or preprint has been found.

## Main conclusion

The mathematical relationships that motivated the first experiments are already part of established Collatz theory. The project should not present them as discoveries. They remain useful as an independently implemented, tested, and documented route into the subject.

## Relationship-by-relationship

### 1. Binary suffix and the first exponent

For odd (n), the first accelerated exponent is (a_1=v_2(3n+1)). Reading this valuation from the alternating low-order binary suffix of (n) is an elementary equivalent description. It is a useful observation for explaining the map, but the broader binary symbolic coding of Collatz dynamics is classical.

### 2. The sequence of exponents

The sequence
[
(a_1,ldots,a_r)=
(v_2(3n+1),v_2(3S(n)+1),ldots)
]
is not a new construction. Terence Tao calls this the **(r)-Syracuse valuation** (also the (r)-path) in his 2022 paper, equation (1.8).

### 3. The affine iterate formula

The identity
[
S^r(n)=rac{3^r n+K(a_1,ldots,a_r)}{2^{a_1+cdots+a_r}}
]
is the Syracuse version of the established affine-iterate formula. Tao states this as equation (1.7), with the offset map determined by the Syracuse valuation vector. The finite-pattern formula in this repository is an explicit expansion of that known identity.

### 4. Residue classes for finite patterns

A finite parity word determines a residue class modulo a power of two. This goes back to the classical parity-vector work of Terras and Everett and is treated in Lagarias's survey. The conjugacy between the 2-adic Collatz map and the binary shift, and the related De Bruijn graph viewpoint, were also studied well before this project.

The repository's formula giving one odd class modulo (2^{A+1}) for a prescribed accelerated exponent pattern is a convenient reformulation of that established coding. Its implementation and tests are useful, but the identity is not claimed as new.

### 5. Geometric exponents and negative mean coefficient drift

In the 2-adic Haar model on odd inputs, the Syracuse map preserves Haar measure and the valuation variables are independent Geometric((1/2)) variables:
[
mathbb P(a_j=k)=2^{-k},quad kge1,qquad mathbb E[a_j]=2.
]
Tao explicitly records this 2-adic model in Remark 1.10 and proves a related finite-distribution approximation in Proposition 1.9. Consequently
[
mathbb E[log_2(3)-a_j]=log_2(3)-2<0
]
is a standard model calculation, not a new result and not a deterministic statement about every positive integer.

## The next question: Terras's coefficient stopping time conjecture

Use the shortcut map
[
T(n)=egin{cases}(3n+1)/2,&n	ext{ odd},\n/2,&n	ext{ even}.end{cases}
]
Let (d_k(n)) count odd inputs among (n,T(n),ldots,T^{k-1}(n)). Define
[
	au(n)=min{kge1:3^{d_k(n)}<2^k}
]
and
[
chi(n)=min{kge1:T^k(n)<n}.
]
The affine formula has a nonnegative additive term, so (	au(n)lechi(n)). Terras's coefficient stopping time conjecture asks whether equality always holds for (nge2).

This is a much more precise research target than trying to guess a direct formula for the total stopping time. It is also a known problem, not an original conjecture of this repository.

### Recent progress known at the time of this audit

Elias De Jesús's November 2026 preprint, *Realizer Bounds and Repetition Constraints at the First Coefficient Crossing in the (3x+1) Problem*, reports that every eligible first-crossing word with at most 81 maximal runs of odd inputs descends. A counterexample to Terras's conjecture would therefore need at least 82 such runs, 10,439,860,591 shortcut steps, and 6,586,818,670 odd inputs. This is a preprint result, not a peer-reviewed journal publication; see the linked current version and its stated proof assumptions.

## What about popcount and gcd?

The earlier experiments with (operatorname{popcount}(n)), (operatorname{popcount}(T(n))), or (gcd(n,	ext{stopping time})) were exploratory descriptive statistics. This search did not identify a comparable established theorem linking those quantities to total stopping time. That does not make a weak finite-sample correlation mathematically significant. The repository should retain such measurements only when the exact statistic, range, and baseline are specified.

## References

1. Riho Terras, [A stopping time problem on the positive integers](https://doi.org/10.4064/aa-30-3-241-252), *Acta Arithmetica* 30 (1976), 241–252.
2. C. J. Everett, [Iteration of the number-theoretic function (f(2n)=n, f(2n+1)=3n+2)](https://doi.org/10.1016/0001-8708(77)90087-1), *Advances in Mathematics* 25 (1977), 42–45.
3. Jeffrey C. Lagarias, [The (3x+1) problem and its generalizations](https://doi.org/10.1080/00029890.1985.11971528), *American Mathematical Monthly* 92 (1985), 3–23.
4. Daniel J. Bernstein and Jeffrey C. Lagarias, [The (3x+1) conjugacy map](https://doi.org/10.4153/CJM-1996-060-x), *Canadian Journal of Mathematics* 48 (1996), 1154–1169.
5. T. M. M. Laarhoven and B. M. M. de Weger, [The Collatz conjecture and De Bruijn graphs](https://doi.org/10.1016/j.indag.2013.03.003), *Indagationes Mathematicae* 24 (2013), 971–983.
6. Terence Tao, [Almost all orbits of the Collatz map attain almost bounded values](https://arxiv.org/abs/1909.03562), *Forum of Mathematics, Pi* 10 (2022), e12.
7. Elias De Jesús, [Realizer Bounds and Repetition Constraints at the First Coefficient Crossing in the (3x+1) Problem](https://hexagonmath.org/pdf/2611.00459v4), v4 preprint, November 2026.
8. Nick Polson and Vadim Sokolov, [On the Collatz Conjecture: Martingales, Momentum and Continued Fractions](https://doi.org/10.5281/zenodo.24113412), independently published 2026. This is a book/preprint resource, not a substitute for checking each theorem and its status.
