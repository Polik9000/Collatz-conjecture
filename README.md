# Collatz: binary structure and the accelerated odd map

**Status:** exploratory computational mathematics · **Release:** 0.1.0 · **Date:** 2026-12-01

This repository studies the Collatz iteration through the binary representation of odd integers and the accelerated odd-to-odd (Syracuse) map. It contains exact arithmetic routines, small exhaustive checks, and reproducible finite-range experiments.

> **Important:** This project does not prove the Collatz conjecture, does not claim a counterexample, and does not present the elementary residue-class identities below as new theorems. Its purpose is to make the calculations explicit, testable, and easy to extend.

## Research questions

1. How does the binary suffix of an odd integer determine the first number of divisions by two after applying `3n + 1`?
2. What exact congruence class corresponds to a prescribed finite sequence of accelerated exponents?
3. How closely do finite samples of positive integers match the corresponding residue-class frequencies?
4. What does the negative average coefficient drift in the 2-adic model say — and, crucially, what does it **not** say — about positive-integer trajectories?

## Definitions

The ordinary Collatz map is

\[
C(n)=\begin{cases}3n+1,&n\text{ odd},\\n/2,&n\text{ even}.\end{cases}
\]

For an odd positive integer \(x\), define

\[
a=v_2(3x+1),\qquad S(x)=\frac{3x+1}{2^a},
\]

where \(v_2(m)\) is the exponent of the largest power of two dividing \(m\). The map \(S\) skips all consecutive even terms and sends odd positive integers to odd positive integers.

For an accelerated orbit, write

\[
x_{j+1}=S(x_j),\qquad a_{j+1}=v_2(3x_j+1).
\]

The exponent sequence \((a_1,a_2,\ldots)\) records how many divisions by two are compressed into each odd-to-odd transition.

## Exact finite-pattern identity

Fix a non-empty pattern of positive integers \((a_1,\ldots,a_r)\). Let

\[
A_j=\sum_{i=1}^{j}a_i,\qquad A=A_r,\qquad A_0=0.
\]

Repeated substitution gives

\[
x_r=\frac{3^r n + K}{2^A},\qquad
K=\sum_{j=1}^{r}3^{r-j}2^{A_{j-1}}.
\]

The last iterate \(x_r\) is odd exactly when

\[
3^r n+K\equiv 2^A\pmod{2^{A+1}}.
\]

Since \(3^r\) is invertible modulo \(2^{A+1}\), this congruence determines one residue class:

\[
\boxed{n\equiv (2^A-K)(3^r)^{-1}\pmod{2^{A+1}}.}
\]

That class is exactly the set of odd integers whose first \(r\) accelerated exponents equal the prescribed pattern. There are \(2^A\) odd residue classes modulo \(2^{A+1}\), so the pattern has natural density

\[
\boxed{2^{-A}}\quad\text{among odd positive integers.}
\]

The implementation computes the class and tests the intermediate exponents directly. The unit tests exhaustively check all odd residue classes for many short patterns.

## Binary interpretation of the first exponent

For odd \(n\),

\[
a_1=v_2(3n+1)
\]

is the length of the maximal alternating binary suffix of \(n\), counting one implicit leading zero if the entire written binary representation alternates. For example:

| \(n\) | Binary | \(3n+1\) | \(v_2(3n+1)\) |
|---:|:---:|---:|---:|
| 7 | `111` | 22 | 1 |
| 13 | `1101` | 40 | 3 |
| 5 | `101` | 16 | 4 |
| 21 | `10101` | 64 | 6 |

This gives an exact way to read the **first** accelerated exponent from the low-order bits. It does not by itself predict the full orbit or its stopping time.

## The contraction heuristic — and its limitation

After \(r\) accelerated steps, with \(A=a_1+\cdots+a_r\),

\[
x_r=\frac{3^r}{2^A}n+\frac{K}{2^A}.
\]

If \(2^A>3^r\), the coefficient of the starting value is less than one. This is a coefficient-contraction condition. The additive term remains positive, so actual descent \(x_r<n\) additionally requires

\[
n>\frac{K}{2^A-3^r}.
\]

In the 2-adic Haar model on odd inputs, each finite exponent pattern has probability \(2^{-A}\). Consequently the exponents have the geometric distribution

\[
\mathbb P(a_j=k)=2^{-k},\quad k\geq1,
\]

and are independent in the finite-cylinder sense. Thus \(\mathbb E[a_j]=2\), giving the mean logarithmic drift of the **linear coefficient**

\[
\log_2 3-2\approx-0.4150375.
\]

This is a useful heuristic for typical 2-adic inputs. It is **not** a proof for every positive integer. Positive integers form a countable, measure-zero subset of the 2-adic integers; a typical-input statement does not eliminate exceptional integer trajectories.

## Reproducing the experiment

Python 3.10+; the core package uses only the standard library.

```bash
python -m pip install -e .
python -m unittest discover -s tests -v
python -m collatz_research.experiment \\
  --max-n 100000 \\
  --max-r 15 \\
  --pattern-length 3 \\
  --out-dir results/generated
```

The experiment writes:

- a JSON summary of total stopping times and block statistics;
- a CSV of observed finite exponent prefixes and their exact 2-adic model probabilities;
- a CSV comparing coefficient contraction, the model probability, and actual descent in the tested interval;
- a plain-text report.

All computations use arbitrary-precision Python integers. The included sample data are finite and can be regenerated with the command above.

## Current baseline (2026-12-01)

The checked-in baseline was generated for starting values \(1\leq n\leq100,000\):

- 100,000 positive starting values were evaluated;
- the largest total stopping time in this interval was \(T(77,031)=350\);
- the mean stopping time was 107.5384 and the median was 99;
- for the first three accelerated exponents, the pattern `(1, 1, 1)` occurred for 6,250 of the 50,000 odd starting values, exactly 1/8 in this interval;
- the observed fraction of odd starts with a contracting coefficient after 15 accelerated steps was 0.89666, compared with 0.894980... in the 2-adic model.

These are reproducible observations about a finite interval, not evidence that every integer converges. See [`results/`](results/) for the machine-readable output and [`docs/methodology.md`](docs/methodology.md) for precise definitions.

### Visual summary

![Coefficient contraction: finite sample compared with the exact 2-adic model](results/figures/coefficient_contraction.png)

![Collatz total stopping time for the first 5,000 starting values](results/figures/stopping_time_scatter_first_5000.png)

## Repository map

- [`src/collatz_research/core.py`](src/collatz_research/core.py) — exact Collatz/Syracuse arithmetic and residue-class calculations.
- [`src/collatz_research/experiment.py`](src/collatz_research/experiment.py) — reproducible finite-range experiment.
- [`tests/`](tests/) — unit tests, including exhaustive checks of small residue spaces.
- [`docs/mathematics.md`](docs/mathematics.md) — derivations and proof boundaries.
- [`docs/methodology.md`](docs/methodology.md) — experiment design and interpretation.
- [`docs/notes-cs.md`](docs/notes-cs.md) — Czech-language project summary.
- [`results/`](results/) — baseline output.

## What would count as real progress?

A stronger next step would be a rigorous deterministic argument that controls all possible exponent sequences arising from positive integers, or a proof that a hypothetical exceptional trajectory cannot exist. More finite computation, a negative average drift, or a pattern that works for many residue classes is not enough on its own.

## Background reading

- Jeffrey C. Lagarias, [*The 3x+1 Problem: An Overview*](https://arxiv.org/abs/2111.02635), survey.
- Terence Tao, [*Almost all orbits of the Collatz map attain almost bounded values*](https://arxiv.org/abs/1909.03562), *Forum of Mathematics, Pi* 10 (2022), e12. The result is an almost-all statement, not the full conjecture.
- David Barina, [*Improved verification limit for the convergence of the Collatz conjecture*](https://doi.org/10.1007/s11227-025-07337-0), *The Journal of Supercomputing* 81 (2025), article 810. It reports computational verification below \(2^{71}\), not a proof for all positive integers.

## Citation

See [`CITATION.cff`](CITATION.cff). No software license has been selected yet; until a license is added, reuse is subject to the default copyright rules.
