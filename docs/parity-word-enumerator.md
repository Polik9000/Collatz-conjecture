# Parity words and paradoxical sequences (Phase 2, Investigation B/C)

Status labels follow the project standard: **PROVEN**, **PUBLISHED**,
**COMPUTATIONALLY VERIFIED** (with exact finite scope), **HEURISTIC**,
**CONJECTURE** and **FAILED APPROACH**. All inequalities between powers of
2 and 3 are decided with exact integers in the code.

Implementation: `src/collatz_research/parity_words.py`. Tests:
`tests/test_parity_words.py` and `tests/test_independent_oracle.py`.

## 1. Definitions and conventions

These are the conventions of Rozier and Terracol (R–T), arXiv:2502.00948v5,
also published in *Discrete Mathematics* 349 (2026) 115167.

- `T(n) = n/2` for even `n`; `T(n) = (3n+1)/2` for odd `n`.
- A parity word of length `j` is `v = e_0 e_1 ... e_{j-1}`, where
  `e_t = T^t(n) mod 2`. The parity of the start comes first. `q = q(v)` is
  the number of ones.
- The remainder `R(v)` is defined by `R_0 = 0`, then
  `R_{t+1} = R_t` if `e_t = 0` and `R_{t+1} = 3R_t + 2^t` if `e_t = 1`.
  Equivalently, `R(v) = sum over ones at position i of 3^{#ones after i} 2^i`.
  Then `R(v) = 2^j E_j(v)`, where `E_j` is the R–T remainder.
- `D = D(j,q) = 2^j - 3^q`. The word is *contracting* when `D > 0`.
- A **paradoxical sequence** (R–T Def. 1.1; this project used to call it a
  "paradoxical prefix") is a pair `(n, j)` with `n > 2`, `j >= 1`,
  `3^q < 2^j` and `T^j(n) >= n`.
- `d = T^j(n) - n` is the excess.

**Lemma 1.1 (affine identity; PUBLISHED, classical).** If the first `j`
parities of `n` are `v`, then `2^j T^j(n) = 3^q n + R(v)`.
*Proof.* Induction on `j`. Both branches of `T` match the recurrence for `R`. ∎

**Lemma 1.2 (residue classes; PUBLISHED: Terras 1976, Everett 1977).** The
map `n mod 2^j -> v` is a bijection. The integers realizing `v` are exactly
`n ≡ n0(v) (mod 2^j)`, where `n0(v)` is the unique solution in `[1, 2^j]` of
`3^q n0 + R(v) ≡ 0 (mod 2^j)`.

**Lemma 1.3 (trivial cycle; PROVEN, elementary).** Let `n >= 3`. If
`T^i(n) = 1` for some `i < j`, then `T^j(n)` is 1 or 2, which is less than
`n`. So `(n, j)` is not paradoxical. The R–T exclusion of "repetitions of the
trivial cycle" therefore only matters for `n` in `{1, 2}`, which the
definition already excludes.
*Proof.* `T(1) = 2` and `T(2) = 1`. ∎

## 2. Milestone 1: every paradoxical start satisfies `n < 2^j`

**Theorem 2.1 (PROVEN, conditional only on the published R–T Lemma B.1).**
Let `(n, j)` be paradoxical with parity word `v`, `q` ones and `D = 2^j - 3^q`.
Then:

1. `q >= 1`;
2. `n <= floor(R(v)/D) <= Bmax(j,q) := floor(2^{j-q}(3^q - 2^q)/D)`;
3. `Bmax(j,q) < 2^j` for every pair of integers `j >= 1`, `q >= 1` with
   `3^q < 2^j`.

Hence `n < 2^j`.

*Proof.*
- **Step 0 (the paradox inequality).** By Lemma 1.1,
  `T^j(n) >= n` is equivalent to `2^j n <= 3^q n + R`, that is `D n <= R`.
  Because `D > 0`, this gives `n <= R/D`, and since `n` is an integer,
  `n <= floor(R/D)`.
- **(1)** If `q = 0` then `R = 0`, so `n <= 0`, which is impossible.
- **(2)** R–T Theorem 2.4 (PUBLISHED; re-verified exactly for all words of
  length at most 12 by the existing project tests) gives
  `E_j <= (3^q - 2^q)/2^q`, that is `R <= 2^{j-q}(3^q - 2^q)`.
- **(3)** `Bmax < 2^j` holds whenever `(3^q - 2^q) 2^{j-q} < 2^j D`, i.e.
  whenever

      (*)   3^q - 2^q  <  2^q (2^j - 3^q).

  The left side does not depend on `j`, and the right side increases with
  `j`. So it suffices to check the smallest contracting length
  `j_min(q) = bitlength(3^q)`.
  - **Case `q > 12`.** R–T Lemma B.1 (PUBLISHED; proved there from Ellison
    1971) gives `2^j - 3^q > 2.56^q / 2`. Moreover `2.56^q/2 > (3/2)^q` for
    `q >= 2`, since this is equivalent to `512^q > 2 * 300^q`, and
    `512^2 = 262144 > 180000`. The ratio `512/300` exceeds 1, so the
    inequality persists for larger `q`. Hence
    `2^j - 3^q > (3/2)^q > (3^q - 2^q)/2^q`, which is (*).
  - **Case `1 <= q <= 12`.** Exact table at `j = j_min(q)`:

| q | j_min | 2^j − 3^q | E_max = (3^q−2^q)/2^q | Bmax(j_min,q) | 2^j_min |
|--:|--:|--:|--:|--:|--:|
| 1 | 2 | 1 | 1/2 | 2 | 4 |
| 2 | 4 | 7 | 5/4 | 2 | 16 |
| 3 | 5 | 5 | 19/8 | 15 | 32 |
| 4 | 7 | 47 | 65/16 | 11 | 128 |
| 5 | 8 | 13 | 211/32 | 129 | 256 |
| 6 | 10 | 295 | 665/64 | 36 | 1024 |
| 7 | 12 | 1909 | 2059/128 | 34 | 4096 |
| 8 | 13 | 1631 | 6305/256 | 123 | 8192 |
| 9 | 15 | 13085 | 19171/512 | 93 | 32768 |
| 10 | 16 | 6487 | 58025/1024 | 572 | 65536 |
| 11 | 18 | 84997 | 175099/2048 | 263 | 262144 |
| 12 | 20 | 517135 | 527345/4096 | 261 | 1048576 |

    In every row `E_max < 2^j - 3^q`, i.e. (*) holds. The tightest case,
    found by the derivation reviewer, is `q = 11`:
    `2^11 * 84997 = 174073856 > 175099`. ∎

*Machine checks (COMPUTATIONALLY VERIFIED, exact integers):*
- `verify_start_below_power_of_two(3000)` checks (*) at `j_min(q)` for
  every `1 <= q <= 3000`.
- `verify_lemma_b1(13, 3000)` checks the inequality of Lemma B.1 on the
  contracting side at `j_min(q)` for `13 <= q <= 3000`. This is a check,
  not a proof: the infinite tail rests on the published lemma.
- `results/phase2/start_bound_by_jq_j400.csv` checks `Bmax(j,q) < 2^j` for
  every contracting `(j,q)` with `j <= 400`.

**Corollary 2.2 (PROVEN). At most one paradoxical start per word.** For a
parity word `v` of length `j`, the only possible paradoxical start is
`n0(v)`. `v` is paradoxical if and only if `3^q < 2^j`, `n0(v) >= 3` and
`D n0(v) <= R(v)`, equivalently `m0 := T^j(n0) >= n0`. In particular
`n0 = 2^j` is never paradoxical.
*Proof.* Admissible starts satisfy `n ≡ n0 (mod 2^j)` and `n < 2^j`, so
`n = n0`. ∎

**Corollary 2.3 (PROVEN).** The paradoxical words of length `j` are exactly
the words `V_j(n)` with `3 <= n <= max_q Bmax(j,q)` and `T^j(n) >= n`. Each
is determined by its first `bitlength(max_q Bmax(j,q))` letters.

### 2.1 Dependence on `q/j` (corrects the plan's exponent claim)

The plan claimed `n < 2^{0.514 j}` "from Ellison alone". That claim is
withdrawn. Below is the exact dependence and what each part needs.

**Exact (PROVEN from R–T Thm 2.4 only):**

    log2 n  <=  log2 Bmax(j,q)  <  j - q + q log2 3 - log2(2^j - 3^q).

Every further estimate is a lower bound on `D = 2^j - 3^q`:

- **(i) Subcritical, `3^q < 2^{j-1}` (PROVEN, unconditional).** Here
  `D > 2^{j-1}`, so `n < 2 (3/2)^q`. Exact check: `Bmax * 2^q < 2 * 3^q`.
  Since `q < (j-1)/log2 3`, this gives
  `n < 2^{1 + λ (j-1)}` with `λ = log2(3/2)/log2 3 = 0.3690702464...`.
  For decimals use `λ <= 0.369071` (rounded up). The reviewer found that
  `0.36907` is rounded the wrong way.
- **(ii) Near-critical, `2^{j-1} <= 3^q < 2^j`, `q > 12` (PROVEN,
  conditional on Lemma B.1).** `n < 2^{j+1} (3/5.12)^q`, exact check
  `Bmax * 512^q < 2^{j+1} 3^q 100^q`. Using `q >= (j-1)/log2 3`:

      n < 2^{(1-κ) j + (1+κ)},   κ = log2(5.12/3)/log2 3 = 0.48656123356...

  With safe upward rounding: `n < 2^{0.513439 j + 1.486562}`. The constants
  come from 60-digit Decimal logarithms with `ROUND_CEILING`; see
  `results/phase2/milestone1_start_bound.json`.
- **(iii) Near-critical, `q <= 12`.** Only `j <= 20` is possible. Here
  `Bmax` can exceed the case (ii) formula; for example
  `Bmax(8,5) = 129 > 2^{5.59}`. These finitely many cases are settled by
  the complete enumeration for `j <= 20`, whose only sequences are the
  five `(8,5)` ones with starts `7, 9, 18, 19, 25`. All of these satisfy
  the formula.

**Consequence (PROVEN given Lemma B.1 plus the finite enumeration).** Every
paradoxical sequence satisfies `n < 2^{0.513439 j + 1.486562}`, i.e.
`j > 1.947 log2 n - 2.9`.

What this does **not** give: an upper bound on `j` in terms of `n`, or any
finiteness statement. The bound gets weaker as `j` grows. The exponent
about 0.5134 is attained only when `q/j` is near `log_3 2`, and it is
sharp for this method because `D` really can be as small as about
`2.56^q`.

## 3. Exact near-cycle criterion (joint structure of `n0` and `R`)

**Theorem 3.1 (PROVEN).** Let `v` be contracting with `D = 2^j - 3^q > 0`.
Let `d(v)` be the least nonnegative residue of `R(v) * 3^{-q}` modulo `D`.
This is well defined because `gcd(3, D) = 1`. Then `v` is paradoxical if
and only if

    2^j d(v)  <=  R(v) - 3D,

and in that case the start is `n = (R - 2^j d)/D` and `T^j(n) - n = d(v)`.

*Proof.*
- **(⇒)** Let `(n,j)` be paradoxical. Set `d' = T^j(n) - n >= 0`. By Lemma
  1.1, `R = 2^j(n + d') - 3^q n = D n + 2^j d'`. Reducing modulo `D` and
  using `2^j ≡ 3^q (mod D)` gives `d' ≡ R 3^{-q} (mod D)`. Also
  `d' = E - (1 - 3^q/2^j) n < E <= E_max < D` by (*). So `d' = d(v)`, and
  `n >= 3` gives `2^j d <= R - 3D`.
- **(⇐)** Put `n = (R - 2^j d)/D`. It is an integer because
  `R - 2^j d ≡ R - 3^q d ≡ 0 (mod D)`, and `n >= 3`. Then
  `3^q n + R = 2^j (n + d)`. So `n ≡ n0(v) (mod 2^j)`, and by Lemma 1.2,
  `V_j(n) = v`. Finally `T^j(n) = n + d >= n`. ∎

*Verified:* equivalence with `word_record` on all `2^19 - 2` words of
length 1 to 18 (COMPUTATIONALLY VERIFIED).

**Interpretation.**
- The slice `d = 0` is exactly the Böhm–Sontacchi cycle equation
  `D | R(v)`.
- Paradoxical words are the words whose remainder is *nearly* divisible by
  `D`, with a twisted residue `d(v) < E(v)`.
- So the joint (n0, R) structure reduces to a single question: how does
  `R(v)` sit modulo `2^j - 3^q`? This is the modulus that governs Collatz
  cycles.

**Barrier (PROVEN, elementary).** A nontrivial cycle with minimum `n >= 3`
and length `L` gives paradoxical sequences `(n, kL)` for every `k >= 1`.
On a cycle, `n = ρn + E` with `E > 0`, so `ρ < 1`. Hence any proof of
finiteness of paradoxical sequences must in particular prove that no
nontrivial cycle exists. That is a well-known open problem. Simons–de Weger
and Hercher exclude only cycles with a bounded number of odd runs; see the
literature audit.

## 4. One run of ones (PROVEN given Lemma B.1)

**Proposition 4.1.** No paradoxical sequence has a parity word of the form
`0^a 1^q 0^c` (one maximal run of ones), for any `a, c >= 0`, `q >= 1`.
This independently re-proves R–T Remark 5.5: no acyclic paradoxical
sequence has a single local maximum.

*Proof.*
- A start realizing `v` has `n = 2^a x`. Its next `q` parities are 1
  exactly when `x = 2^q y - 1` with `y >= 1`. Then `T^i(x) = 3^i 2^{q-i} y - 1`,
  so `T^{a+q}(n) = 3^q y - 1` and `T^j(n) = (3^q y - 1)/2^c`.
- Paradox is equivalent to `y D <= 2^{a+c} - 1`. Since `y >= 1`, this
  forces `2^q D < 2^j`. That implies `2^j (2^q - 1) < 2^q 3^q`, so
  `2^j < 2 * 3^q`.
- For `q > 12`, Lemma B.1 gives `2^q * 2.56^q / 2 < 2^j < 2 * 3^q`, i.e.
  `512^q < 4 * 300^q`, which is false for `q >= 3`.
- For `q <= 12`, `2^j < 2 * 3^12` forces `j <= 20`. The complete
  enumeration for `j <= 20` finds only the five `(8,5)` words, each with
  three runs (`11101001`, `10111010`, `01011101`, `11001101`, `10110011`). ∎

*Observation (COMPUTATIONALLY VERIFIED, `j <= 64`):* the minimum number of
runs of ones among paradoxical words of length `j` is 3, 6, 9 and 12 for
`j = 8, 27, 46, 54`. See §7 of `docs/phase2-report.md` for the route this
suggests.

## 5. The enumerator

### 5.1 Streaming tree (no modular inverse)

A tree node is a prefix `u` of length `t` with state `(t, q, R, r, m)`:

- `r` in `[0, 2^t)` represents the residue class realizing `u`;
- `m = (3^q r + R)/2^t = T^t(r)` is an exact integer.

To append bit `b`:
1. If `m mod 2 != b`, replace `r` by `r + 2^t` and `m` by `m + 3^q`. This
   flips parity, because `3^q` is odd.
2. Then apply one step of `T` to `m`, and update `R`, `q`.

This uses `O(t)` memory per path and is checked against the
modular-inverse formula `canonical_residue`. The exhaustive enumerator
visits all `2^{J+1} - 1` nodes, which is exponential.

### 5.2 Safe pruning rule (PROVEN; reviewer A verified independently)

**Concatenation identity (PROVEN).** `R(uw) = 3^{q(w)} R(u) + 2^{|u|} R(w)`.
This follows from Lemma 1.1 applied in two stages.

**Bound for one extension.** Let `u` have length `t` with `q_u` ones. Let
`nmin` be the least integer `>= 3` in the class `r mod 2^t`. Consider an
extension `w` with `s >= 1` bits, `p` ones and `3^{q_u+p} < 2^{t+s}`. By
Theorem 2.4, `R(w) <= 2^{s-p}(3^p - 2^p)`, so every paradoxical start of
`uw` satisfies

    n <= a(s,p) R(u) + b(s,p),
    a = 3^p / (2^{t+s} - 3^{q_u+p}),
    b = 2^{t+s-p}(3^p - 2^p) / (2^{t+s} - 3^{q_u+p}).

**Max over `p`.** For fixed `s`, both `a` and `b` are nondecreasing in `p`:
the numerators grow and the denominator shrinks. So the maximum over `p` is
at the largest admissible `p`. With `A = max_s a`, `B = max_s b` (exact
fractions), `max_{s,p}(a R + b) <= A R + B`.

**Rule.** If `nmin > A R(u) + B`, or no extension is admissible, then no
extension of `u` of length `<= J` is paradoxical, and the subtree is
discarded. The prefix `u` itself is always checked exactly first.

### 5.3 Harmonic-mean rule (PROVEN safe; FAILED APPROACH for efficiency)

Section 4 of R–T bounds the harmonic mean of the odd terms. In the search
it becomes the following rule:

- For a paradoxical start `n >= 3` of `uw`, no term before step `t+s`
  equals 1 (Lemma 1.3). So every odd term `m` of the extension is at least
  3, and contributes a factor `(3m+1)/(2m) <= (3/2)(10/9)`.
- Hence `n <= T^{t+s}(n) <= (10/3)^p 2^{-s} T^t(n)`, which gives
  `n (2^{t+s} 3^p - 10^p 3^{q_u}) <= 10^p R(u)`.

*Measured effect:*
- Implemented relaxation: it removes exactly **1** additional node for
  every `J` in {16, 24, 30, 44, 50}. For example, 2,763,415 nodes become
  2,763,411 at `J = 50`.
- Tight per-`(s,p)` version: it removes 4 nodes at `J = 24, 30, 36`.

*Why it fails:*
- For a fixed start, the identity `1 + E/(C n) = prod_k (1 + 1/(3 m_k))`
  (from R–T Thm 4.2) shows the harmonic-mean information equals the
  remainder information.
- For the *future* part, the factor bound `(10/9)^p` is weaker than the
  suffix bound from Theorem 2.4 almost everywhere. In particular, its
  denominator is nonpositive for 418 of the 666 `(t, q_u)` entries at
  `J = 36`.

### 5.4 Complexity and measured performance (COMPUTATIONALLY VERIFIED)

Single-threaded CPython 3.13 on the session container. Times are wall-clock
and indicative only.

| J | sequences (j ≤ J) | explored nodes | eliminated | full tree 2^{J+1}−1 | N_J = max Bmax | seconds |
|--:|--:|--:|--:|--:|--:|--:|
| 20 | 5 | 1,833 | 917 | 2,097,151 | 572 | <0.01 |
| 30 | 55 | 39,903 | 19,952 | 2.1e9 | 26,017 | 0.06 |
| 44 | 55 | 377,483 | 188,742 | 3.5e13 | 426,949 | 0.42 |
| 50 | 286 | 2,763,415 | 1,381,708 | 2.3e15 | 5,174,656 | 2.9 |
| 56 | 288 | 5,773,955 | 2,886,978 | 1.4e17 | 13,077,366 | 6.2 |
| 64 | 288 | 19,191,955 | 9,595,978 | 3.7e19 | 60,800,242 | 22 |
| 72 | 532 | 232,946,101 | 116,473,051 | 9.4e21 | 1,455,237,283 | 276 |

The J = 80 row is in `docs/phase2-report.md`.

- **Cross-checks.** The three methods (exhaustive tree, pruned tree, and a
  direct orbit scan of all `3 <= n <= N_J`) agree for every even
  `J <= 20`. The independent oracle (reviewer C) agrees for `J <= 16`.
- **Empirical cost.** Explored nodes stay below `N_J`: the ratio
  explored/`N_J` is 0.53, 0.44, 0.32 and 0.16 at `J = 50, 56, 64, 72`. Below depth
  `log2(N_J)`, surviving classes are single integers, so the pruned tree
  is a residue-class sieve: following the orbits of all integers below
  the bound, with shared prefixes. It is **not** a sub-exponential
  algorithm. `N_J` grows like `2^{0.51 J}` near convergents of `log2 3`.
- **Reach.** Reaching `j = 92` would need `N_92 ≈ 3.3e11`, beyond CPython
  in this session.

*What is new here:* an enumeration of all paradoxical sequences with
`j <= J`, for all `n`, that uses only R–T Theorem 2.4. It uses no excursion
or delay record tables and no convergence assumption. Its finite outcome is
not new: R–T Theorem 5.3 already covers all `j <= 301,993`.
