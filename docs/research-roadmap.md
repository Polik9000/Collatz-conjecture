# Research roadmap

## Current honest status

The project's original binary/exponent observations are already present in classical symbolic-dynamics and 2-adic treatments of the Collatz problem. The next work is reproducibility and computational exploration of a known open question, not a claim of a new discovery.

## Track A — Terras's coefficient stopping time conjecture

Use the shortcut Collatz map:

    T(n) = (3n + 1)/2, if n is odd;
           n/2,       if n is even.

After k steps, let d_k(n) be the number of odd inputs among the k states used to make those steps. The iterate has the affine form

    T^k(n) = (3^d_k(n) * n + C_k(n)) / 2^k,    C_k(n) >= 0.

Define:

    tau(n) = min { k >= 1 : 3^d_k(n) < 2^k }   coefficient stopping time
    chi(n) = min { k >= 1 : T^k(n) < n }      first-descent time

The affine formula implies tau(n) <= chi(n). Terras's coefficient stopping time conjecture asks whether they are always equal for n >= 2. This is a known problem, not an original conjecture of this repository.

### Baseline experiment

The scan tests every integer from 2 through 1,000,000, inclusive, recording:
- coefficient stopping time;
- first-descent time;
- value at the first coefficient crossing;
- number of odd inputs and maximal odd runs in the first-crossing word.

Million-start results:
- 999,999 starting values tested;
- no case where the first coefficient crossing failed to descend;
- no case where coefficient stopping time differed from first-descent time;
- mean coefficient stopping time 3.484859484859; median 1;
- maximum coefficient stopping time 176, attained at n = 626,331;
- maximum number of maximal odd runs at the first crossing: 41, at n = 626,331 and n = 667,375;
- maximum number of odd inputs at the first crossing: 111.

The earlier 100,000-start baseline is preserved in results. These are finite computations only. The 41-run maximum is below the 82-run obstruction reported in the November 2026 De Jesús preprint; this comparison does not verify or extend that paper's proof.

The reproducible command is:

    python -m collatz_research.terras --max-n 1000000 --out-dir results/generated/terras

It writes a CSV with one row per starting value plus JSON and text summaries.

### Relation to the accelerated Syracuse exponents

If a shortcut orbit is grouped into odd-to-odd Syracuse strides with exponents a_1, a_2, ..., then after r complete strides:
- the shortcut time is A_r = a_1 + ... + a_r;
- the number of odd inputs is r;
- the linear coefficient is 3^r / 2^A_r.

The coefficient can cross below one during a halving run, so a correct first-crossing scan must operate on the shortcut map rather than checking only at complete odd-to-odd boundaries.

## Track B — audit known first-crossing restrictions

A November 2026 preprint by De Jesús reports that every eligible first-crossing word with at most 81 maximal odd runs descends. It therefore claims that any counterexample to Terras's conjecture would need at least 82 such runs. A useful next computational task is to implement independent exact-integer checks of the finite lemmas and examples from that paper, clearly separating:
- exact consequences of a parity word;
- finite-range verification;
- assumptions and prior results used by the preprint;
- any remaining unproved inequality.

The cited manuscript is a preprint, not a peer-reviewed journal publication or a formal Lean verification. Do not claim to improve its bound without a complete proof and independent review.

## Track C — improve reproducibility

1. Make scans resumable and cache shortcut trajectories without silently trusting unverified values.
2. Save exact first-crossing words for records and boundary cases, not only aggregate correlations.
3. Test the implementation against independent published tables and hand-derived examples.
4. Add property-based tests for the affine identity and residue-class coding.
5. Publish all parameters, code versions, and exact run commands.

## Stop conditions

A larger search, a better correlation, a negative model drift, or the absence of a counterexample in a finite interval is not a proof of either the coefficient stopping time conjecture or the Collatz conjecture. Any proposed theorem must be stated independently of the program and proved from exact mathematics.
