# Research roadmap

## Current honest status

The project's binary/exponent observations are already present in classical symbolic-dynamics and 2-adic treatments of the Collatz problem. The next work should therefore be framed as reproducibility and computational exploration of known open questions, not as a claimed discovery.

## Track A — reproduce Terras's coefficient stopping time experiment

Use the shortcut map
[
T(n)=egin{cases}(3n+1)/2,&n	ext{ odd},\n/2,&n	ext{ even}.end{cases}
]
For a starting value (n), after (k) steps let (d_k(n)) be the number of odd inputs. Then
[
T^k(n)=rac{3^{d_k(n)}n+C_k(n)}{2^k},qquad C_k(n)ge0.
]
The **coefficient stopping time** is the first (k) with (3^{d_k(n)}<2^k). The **first-descent time** is the first (k) with (T^k(n)<n). The first cannot exceed the second. Terras's coefficient stopping time conjecture asks whether they are always equal for (nge2).

### Baseline experiment

The included scan tests every integer (2le nle100,000), recording:
- coefficient stopping time;
- first-descent time;
- value at the first coefficient crossing;
- number of odd inputs and maximal odd runs in the first-crossing word.

The baseline found no disagreement in this interval. The longest coefficient stopping time was 135, at (n=35,655); its first-crossing word had 85 odd inputs and 32 maximal odd runs. This is only a finite computation.

Run it again with:
```bash
python -m collatz_research.terras --max-n 1000000 --out-dir results/generated/terras
```

### How this relates to the accelerated Syracuse exponents

If a shortcut orbit is grouped into odd-to-odd Syracuse strides with exponents (a_1,a_2,ldots), then after (r) strides the total shortcut time is (A_r=a_1+cdots+a_r), and the number of odd inputs is (r). The shortcut coefficient at that boundary is
[
rac{3^r}{2^{A_r}}.
]
The coefficient may cross below one during a halving run, so a correct implementation should use the shortcut map when comparing first-crossing and first-descent times.

## Track B — audit known first-crossing restrictions

A November 2026 preprint by De Jesús reports strong restrictions on any failure of Terras's conjecture, including the 81-run bound. A useful computational task is to implement independent exact-integer checks of the finite lemmas and examples from that paper, clearly separating:
- exact consequences of a parity word;
- finite range verification;
- assumptions supplied by the preprint;
- any remaining unproved inequality.

Do not claim to improve the 81-run bound without a complete proof and independent review.

## Track C — improve the experiment, not the claim

1. Make scans resumable and cache shortcut trajectories without silently trusting unverified values.
2. Save exact first-crossing words for records and boundary cases, not only aggregate correlations.
3. Test the implementation against independent published tables and small hand-derived examples.
4. Add property-based tests for the affine identity and residue-class coding.
5. Publish all parameters, code versions, and exact run commands.

## Stop conditions

A larger search, a better correlation, a negative model drift, or the absence of a counterexample in a finite interval is not a proof of the conjecture. Any proposed theorem must be stated independently of the program and proved from exact mathematics.
