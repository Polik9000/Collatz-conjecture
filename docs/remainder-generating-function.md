# Conditional remainder statistics (Phase 2, Investigation A, secondary track)

Implementation: `src/collatz_research/remainder_stats.py`. Tests:
`tests/test_remainder_stats.py`. Notation follows
`docs/parity-word-enumerator.md`.

For words `v` of length `j`: `q(v)` is the number of ones, `E = E_j(v)`, and
`R = 2^j E`.

## 1. First moment: generating function

**Theorem A.1 (PROVEN; independently re-derived by reviewer A).** Let
`F_j(z) = sum_{|v| = j} E_j(v) z^{q(v)}`. Then

    F_j(z) = z/(z-1) * [ ((1+3z)/2)^j - (1+z)^j ],

`F_j` is a polynomial of degree at most `j`, and its coefficients are

    S(j,q) := sum_{|v|=j, q(v)=q} E_j(v) = sum_{k=0}^{q-1} C(j,k) (1 - 3^k/2^j),

or, in integer form, `sum_{q(v)=q} R(v) = sum_{k<q} C(j,k)(2^j - 3^k)`.

*Proof.*

1. **Recurrence.** Write `a = (1+3z)/2` and `g = 1+z`. Splitting on the last
   letter, `E(v0) = E/2` contributes `F_j/2`, and `E(v1) = (3E+1)/2`
   contributes `z(3F_j + G_j)/2`, where `G_j = sum_v z^{q(v)} = g^j`. So

       F_{j+1} = a F_j + (z/2) g^j,    F_0 = 0.

2. **Solve it.** Iterating gives `F_j = (z/2) sum_{i=0}^{j-1} a^{j-1-i} g^i`.
   Since `a - g = (z-1)/2`, the geometric sum equals
   `(a^j - g^j)/(a - g) = 2(a^j - g^j)/(z-1)`. This gives the closed form.
   It is a polynomial because `a(1) = g(1) = 2`, so `z - 1` divides
   `a^j - g^j`.
3. **Coefficients.** `a^j - g^j = sum_k C(j,k)(3^k/2^j - 1) z^k`, and
   `z/(z-1) = -sum_{m>=1} z^m` as a formal power series. The coefficient of
   `z^q` is therefore `-sum_{k<=q-1} C(j,k)(3^k/2^j - 1)`, which is the
   stated sum. The answer is exact, because the series product of a
   polynomial divisible by `z - 1` terminates. ∎

**Consistency.** Two independent checks agree with the formula:

- **Total over q.** `sum_q S(j,q) = F_j(1)`. By l'Hôpital this equals
  `d/dz (a^j - g^j)` at `z = 1`, which is `j 2^{j-1}(3/2) - j 2^{j-1} = j 2^{j-2}`.
  The mean over all `2^j` words is therefore `j/4`, which is exactly R–T
  Lemma 2.5. So Theorem A.1 is a `q`-refinement of a published lemma.
- **Top coefficient.** `S(j,j) = (3^j - 2^j)/2^j = E(1^j)`.

*COMPUTATIONALLY VERIFIED:*

- The closed form, the coefficient formula and the exact polynomial
  division (`gf_coefficients`) all match a brute-force sum over all words
  for every `j <= 14` and all `q`.
- Reviewer C's oracle (`conditional_sums.csv`) matches for `j <= 12`.

## 2. Second moment and higher moments

**Theorem A.2 (PROVEN; reviewer A derived the same formula
independently before comparing).** Let `b = (1+9z)/4`. Then

    F2_j(z) := sum_v E_j(v)^2 z^{q(v)}
             = 6z^2 (b^j - a^j) / ((z-1)(3z-1))  -  z(5z+1)(b^j - g^j) / ((z-1)(5z-3)).

*Proof.*

1. **Recurrence.** `E(v1)^2 = (9E^2 + 6E + 1)/4` gives

       F2_{j+1} = b F2_j + (3z/2) F_j + (z/4) g^j.

2. **Solve.** Substitute `F_j` from Theorem A.1. The two geometric sums are
   handled by `b - a = (3z-1)/4` and `b - g = (5z-3)/4`. The `g^j` terms
   collect to `z/4 - (3z/2) z/(z-1) = -z(5z+1)/(4(z-1))`.

3. **Check `j = 1`.** The formula gives `z/4`, which is correct. ∎

For a general `k`, the integer recurrence used by `moment_sums_R` is:

    M_{t+1}[k][q]   += M_t[k][q]                                 (append 0)
    M_{t+1}[k][q+1] += sum_i C(k,i) 3^i 2^{t(k-i)} M_t[i][q]       (append 1)

Here `M_j[k][q] = sum_{q(v)=q} R(v)^k`. Its generating function is a
combination of `((1+3^i z)/2^i)^j` for `i = 0..k`.

*COMPUTATIONALLY VERIFIED:* `M[2]` equals the brute-force `sum R^2`, and the
coefficients of the closed form for `F2_j` match, for every `j <= 14`.

## 3. Size near the critical ratio (descriptive)

`results/phase2/remainder_moments_j30.csv` lists exact means and variances
for every `j <= 30`. Write `q*(j)` for the largest `q` with `3^q < 2^j`.
These are the only ratios where paradoxes occur in practice. The table
below lists `q*(j)` with the mean and standard deviation of `E` there,
next to the largest possible value `E_max`:

| j | q*(j) | mean E | sd E | E_max |
|--:|--:|--:|--:|--:|
| 20 | 12 | 5.89 | 5.45 | 128.7 |
| 40 | 25 | 24.5 | 43.1 | 2.5e4 |
| 60 | 37 | 46.7 | 148.6 | 3.3e6 |
| 80 | 50 | 133.4 | 759.9 | 6.4e8 |

These are exact rationals printed as decimals.

Near `q*`, the term `sum_{k<q} C(j,k) 3^k/2^j` is a lower tail of
`Bin(j, 3/4)` and is negligible. So `S(j,q) ≈ 2^j` and
`mean ≈ 2^j / C(j,q) = 2^{j(1-H(q/j)) + O(log j)}`, with `H` the binary
entropy. At `q/j = log_3 2` this is `2^{≈0.05 j}`. The mean is dominated by
rare words with many ones near the end.

## 4. Does this give a necessary condition for paradoxes? (FAILED APPROACH)

A paradoxical start `n >= N` needs `E(v) >= N(1 - 3^q/2^j)`, so the number
of such pairs at `(j,q)` is at most `#{v : q(v) = q, E(v) >= N(1-ρ)}`.
This count is controlled by moments, for example via
`#{E >= x} <= sum E^k / x^k`. These are deterministic counting bounds over
words, not probabilities.

`results/phase2/tail_counts_paradox_threshold_j20.csv` shows:

- **Exact counts.** At `j = 20`, `q = 12`, the necessary condition
  `E >= 3(1-ρ)` holds for **116,950 of 125,970** words.
- **Moment bounds.** The Markov-type bounds (about 501,000 and 3,700,000 for
  `k = 1, 2`) exceed the number of words.
- **Reason.** In the near-critical regime, `1 - ρ` is tiny and the
  threshold is below the typical size of `E`.
- **Trend.** The number of words passing grows like `C(j, q*)`, i.e.
  exponentially in `j`.

**Conclusion.** Conditional moments of `E`, and the partial-order ideal
`{E >= x}` (an order ideal because `E` is antitone, R–T Lemma 2.3), cannot
rule out paradoxes where they actually occur. Every bound of this type is
exponential in `j`.

What decides paradoxicality is the arithmetic of the residue `n0(v)`
(equivalently `R(v) mod (2^j - 3^q)`, Theorem 3.1 of the enumerator
document). The size of `R` alone does not.

### The independence heuristic fails (HEURISTIC, shown false)

Assume `n0(v)` is uniform on `[1, 2^j]` and independent of `R(v)`. Then the
expected number of paradoxical (word, start) pairs at length `j` is
`sum_q S(j,q)/(2^j - 3^q)`.

- **Prediction vs data.** `results/phase2/heuristic_vs_actual_J*.csv` shows
  this is between about 0.2 and 25 per length for
  `3 <= j <= 30`, with cumulative value about 120 by `j = 30`.
  Actual paradoxical sequences occur only at `j = 8, 27, ...`.
- **Cause.** Large `R` correlates with large `n0`. In the joint table
  (`joint_n0_R_j20.csv`), the top 1% of words by `R` have mean
  `n0/2^j ≈ 0.65–0.75`, versus about 0.5 overall. The extreme word
  `0^{j-q}1^q` has `n0 = 2^j - 2^{j-q}`. The heuristic should not be used
  as evidence in either direction.

## 5. Literature status

See `docs/literature-audit-phase2.md`. No claim of novelty is made for
Theorems A.1 and A.2. They are straightforward refinements of R–T
Lemma 2.5, of the same type as classical generating-function counts of
parity vectors.
