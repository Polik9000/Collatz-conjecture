# Collatz: binary structure and coefficient stopping time

**Status:** exploratory computational mathematics  
**Current focus:** Syracuse valuations and Terras's coefficient stopping time conjecture  
**Language:** Python 3.10+  
**Research audit:** 1 December 2026

This repository is a small, reproducible computational project about the Collatz map. It began with questions about binary endings, powers of two, and the number of steps needed to reach 1. A literature review showed that the core exponent/valuation structure is already classical. The current project therefore focuses on transparent implementation, exact identities, reproducible tests, and finite exploration of a more specific known question.

> **No claim of a new proof or counterexample.** Finite verification, negative average drift in a 2-adic model, and exact residue-class identities do not by themselves prove the Collatz conjecture.

## 1. The maps

The ordinary Collatz map is

    C(n) = 3n + 1, if n is odd;
           n / 2,   if n is even.

For odd positive x, define the accelerated odd-to-odd Syracuse map

    a = v2(3x + 1)
    S(x) = (3x + 1) / 2^a,

where v2(m) is the exponent of the largest power of 2 dividing m.

The integer a records how many consecutive divisions by two follow the 3x+1 step before the next odd value appears.

## 2. Finite exponent patterns

For a fixed finite pattern (a_1, ..., a_r), let

    A_j = a_1 + ... + a_j
    A   = A_r
    A_0 = 0

Repeated substitution gives the exact affine identity

    S^r(n) = (3^r * n + K) / 2^A

with

    K = sum from j=1 to r of 3^(r-j) * 2^A_(j-1).

The condition that the r-th accelerated value is odd gives

    3^r * n + K = 2^A  (mod 2^(A+1)).

Because 3^r is invertible modulo 2^(A+1), this picks out one odd residue class modulo 2^(A+1). Its density among odd residue classes is 2^(-A).

This is an exact and useful coding of finite Syracuse-valuation patterns. It is **not a new theorem**: it is a reformulation of classical parity-vector/residue-class results and the established affine Syracuse iterate formula. See [Prior work and novelty audit](docs/prior-work.md).

## 3. The 2-adic model

In the Haar-measure model on odd 2-adic integers, the Syracuse valuation variables are independent Geometric(1/2) random variables:

    P(a_j = k) = 2^(-k), for k >= 1
    E[a_j] = 2

So the mean logarithmic change of the linear coefficient per accelerated step is

    log2(3) - 2 < 0.

This is a standard 2-adic model calculation. It describes typical 2-adic inputs, not every positive integer. Positive integers are a countable measure-zero subset of the 2-adic integers, so the model does not eliminate exceptional integer trajectories.

## 4. Current research track: Terras's coefficient stopping time

The next experiment uses the shortcut map

    T(n) = (3n + 1) / 2, if n is odd;
           n / 2,         if n is even.

After k steps, let d_k(n) be the number of odd inputs used during those k steps. The iterate has the affine form

    T^k(n) = (3^d_k(n) * n + C_k(n)) / 2^k,  with C_k(n) >= 0.

Define:

    tau(n) = first k >= 1 for which 3^d_k(n) < 2^k
    chi(n) = first k >= 1 for which T^k(n) < n

The affine formula gives tau(n) <= chi(n). Terras's coefficient stopping time conjecture asks whether they are always equal for n >= 2. This is a known problem, not an original conjecture of this repository.

### Finite scan: 2 <= n <= 1,000,000

The corrected shortcut-map scan reports:

- 999,999 starting values tested;
- no case where the first coefficient crossing failed to descend;
- no case where coefficient stopping time differed from first-descent time;
- mean coefficient stopping time: 3.484859484859; median: 1;
- maximum coefficient stopping time: 176, at n = 626,331;
- maximum number of maximal odd runs at the first crossing: 41, at n = 626,331 and n = 667,375;
- maximum number of odd inputs at the first crossing: 111.

The previous 100,000-start baseline is also retained in `results/terras_summary_2_to_100000.json`. These are finite computational observations only. They do not prove Terras's conjecture or the Collatz conjecture. The 41-run maximum in this interval is below the 82-run obstruction reported in a November 2026 preprint by De Jesús; this comparison does not verify or extend that paper's proof. The preprint is not a peer-reviewed journal publication; see the [prior-work review](docs/prior-work.md).

Reproduce the million-start scan:

    python -m pip install -e .
    python -m collatz_research.terras --max-n 1000000 --out-dir results/generated/terras

This writes a row-per-integer CSV plus JSON and text summaries. The full million-row CSV is generated locally rather than committed to the repository.

## 5. Reproduce the original experiments

Install and run tests:

    python -m pip install -e .
    python -m unittest discover -s tests -v

Run the Syracuse exponent and contraction experiment:

    python -m collatz_research.experiment --max-n 100000 --max-r 15 --pattern-length 3 --out-dir results/generated

The experiment writes:
- a JSON summary of total stopping times and block statistics;
- a CSV of observed finite exponent prefixes and their 2-adic model probabilities;
- a CSV comparing coefficient contraction, the model probability, and actual descent;
- a plain-text report.

All arithmetic uses Python arbitrary-precision integers. Result files can be regenerated with the commands above.

## 6. Repository structure

- `src/collatz_research/core.py` — exact Collatz/Syracuse arithmetic and finite-pattern residue classes.
- `src/collatz_research/experiment.py` — exponent-pattern and coefficient-contraction experiments.
- `src/collatz_research/terras.py` — coefficient stopping time versus first descent.
- `tests/` — arithmetic, residue-class, and stopping-time tests.
- `docs/mathematics.md` — derivations and proof boundaries.
- `docs/methodology.md` — original experiment design and interpretation.
- `docs/prior-work.md` — literature review and novelty audit.
- `docs/research-roadmap.md` — next questions and reproducibility plan.
- `docs/notes-cs.md` — Czech project summary.
- `results/` — finite baseline outputs.

## 7. Background reading

- Riho Terras, [A stopping time problem on the positive integers](https://doi.org/10.4064/aa-30-3-241-252), *Acta Arithmetica* 30 (1976), 241–252.
- Jeffrey C. Lagarias, [The 3x+1 problem and its generalizations](https://doi.org/10.1080/00029890.1985.11971528), *American Mathematical Monthly* 92 (1985), 3–23.
- Daniel J. Bernstein and Jeffrey C. Lagarias, [The 3x+1 conjugacy map](https://doi.org/10.4153/CJM-1996-060-x), *Canadian Journal of Mathematics* 48 (1996), 1154–1169.
- Terence Tao, [Almost all orbits of the Collatz map attain almost bounded values](https://arxiv.org/abs/1909.03562), *Forum of Mathematics, Pi* 10 (2022), e12.
- Elias De Jesús, [Realizer Bounds and Repetition Constraints at the First Coefficient Crossing in the 3x+1 Problem](https://hexagonmath.org/2611.00459v4), v4 preprint (November 2026).

See [docs/prior-work.md](docs/prior-work.md) for what each reference establishes and the status of the 2026 preprint.

## Citation and licensing

See [CITATION.cff](CITATION.cff). No software license has been selected yet; until a license is added, reuse is subject to the default copyright rules.
