# Run-growth bounds for paradoxical sequences (Phase 3 proofs)

This file contains the complete proofs behind Phase 3. The report is
`docs/phase3-report.md`; the literature comparison is
`docs/literature-audit-phase3.md`. Implementation:
`src/collatz_research/run_bounds.py`. Tests: `tests/test_run_bounds.py`.

Status labels follow the project standard. Every published input is named
where it is used.

## 0. Conventions and notation

- `T(x) = x/2` for even `x`, and `T(x) = (3x+1)/2` for odd `x`.
- A **paradoxical sequence** (R–T Def. 1.1) is a pair `(n, j)` of integers
  with:
  - `n ≥ 3` and `j ≥ 1`;
  - `3^q < 2^j`, where `q` is the number of odd terms among
    `n, T(n), …, T^{j-1}(n)`;
  - `T^j(n) ≥ n`.
- For `0 ≤ t ≤ j` put `x_t = T^t(n)` and `z_t = x_t + 1`. Every `x_t ≥ 1`,
  because `T` maps positive integers to positive integers, so `z_t ≥ 2`.
- The parity word is `v = e_0 … e_{j-1}` with `e_t = x_t mod 2`.
- `D = 2^j − 3^q > 0` and `Λ = j ln 2 − q ln 3 > 0`.
- `θ = log2 3 = ln 3 / ln 2 ∈ (1.58, 1.59)`.
- `G_r = Σ_{i=0}^{r-1} θ^i` for `r ≥ 0`, with `G_0 = 0`. Equivalently
  `G_r = (θ^r − 1)/(θ − 1)`.
- **One-runs.** The maximal runs of ones of `v` are intervals
  `[σ_i, σ_i + β_i)` with `β_i ≥ 1` and `σ_1 < … < σ_k`. `k` is the
  *number of runs*.
- **Zero-runs.** The maximal runs of zeros are `[u_r, u_r + c_r)` with
  `c_r ≥ 1`, for `r = 1..ζ`. The **end** of zero-run `r` is
  `ε_r = u_r + c_r ≤ j`.
- **Aligned interval.** An interval `[t, t')` with `0 ≤ t ≤ t' ≤ j` is
  *aligned* if every one-run is either contained in `[t, t')` or disjoint
  from it.

**Fact 0.1 (`k ≥ 1`, `ζ ≤ k+1`).**
- If `(n,j)` is paradoxical then `q ≥ 1`. This is Phase 2 Thm 2.1(1): with
  `q = 0`, `T^j(n) = n/2^j < n`. Hence `k ≥ 1`.
- One-runs and zero-runs alternate along `v`. Therefore `ζ ≤ k + 1`, with
  equality exactly when `v` begins and ends with `0`.
- Also `ζ ≥ k − 1`.

## 1. PO-0: shifted dynamics (PROVEN, elementary)

**Lemma 1.1.**
- (a) If `e_t = 1` then `z_{t+1} = 3 z_t / 2`. If `e_t = 0` then
  `z_{t+1} = (z_t + 1)/2`.
- (b) Suppose `e_t = e_{t+1} = … = e_{t+β−1} = 1` with `β ≥ 1` and
  `t + β ≤ j`. Then `2^β | z_t`, and `z_{t+i} = 3^i z_t / 2^i` for
  `0 ≤ i ≤ β`.
- (c) Under (b):
  - `β ≤ B(z_t) := ⌊log2 z_t⌋ = bitlength(z_t) − 1`;
  - `z_t ≤ z_{t+1} ≤ … ≤ z_{t+β}`;
  - `z_{t+β} = (3/2)^β z_t ≤ (3/2)^{B(z_t)} z_t`;
  - `z_{t+β} ≤ z_t^θ`.
- (d) If `e_t = 0` then `z_{t+1} ≤ z_t`.

*Proof.*
- (a) If `x` is odd: `T(x) + 1 = (3x+1)/2 + 1 = 3(x+1)/2`. If `x` is even:
  `T(x) + 1 = x/2 + 1 = ((x+1) + 1)/2`.
- (b) Induction on `i`. The case `i = 0` is trivial. Suppose `2^i | z_t`
  and `z_{t+i} = 3^i z_t/2^i` with `i < β`.
  - Since `e_{t+i} = 1`, `x_{t+i}` is odd, so `z_{t+i}` is even.
  - `3^i` is odd, so `2^{i+1} | z_t`.
  - By (a), `z_{t+i+1} = 3 z_{t+i}/2 = 3^{i+1} z_t / 2^{i+1}`.
- (c)
  - `2^β | z_t` and `z_t ≥ 2 > 0` give `2^β ≤ z_t`, hence `β ≤ ⌊log2 z_t⌋`.
  - The values increase by the factor `3/2` at each step of the run.
  - For the last bound, `(3/2)^β = (2^β)^{θ−1} ≤ z_t^{θ−1}`, because
    `θ − 1 > 0` and `2^β ≤ z_t`. Hence `z_{t+β} ≤ z_t · z_t^{θ−1} = z_t^θ`.
- (d) `(z+1)/2 ≤ z` for every `z ≥ 1`. ∎

*Boundary cases.*
- `z_t = 2` or `3`: then `B(z_t) = 1`, so `β ≤ 1`.
- A run starting at `t = 0` is covered by (b).
- A run ending at `t + β = j` is also covered: (b) uses only the parities
  `e_t, …, e_{t+β−1}`, and `z_j` is defined.
- Nothing is claimed about the parity of `x_j`.

*Attribution.* `2^β | x+1` for a run of `β` odd steps is Hercher's Lemma 8
(JIS 2023), stated there as `n ≡ −1 (mod 2^k)`. The `(3/2)^β` multiplier is
De Jesús's Lemma 5. Neither is claimed as new.

## 2. PO-1: the gain identity and the zero-run bound (PROVEN, elementary)

**Lemma 2.1 (gain identity).** For every `n ≥ 1` and `j ≥ 1`,

    z_j / z_0 = (3^q / 2^j) · Π_{t < j, e_t = 0} (1 + 1/z_t).

Hence, when `3^q < 2^j`:

    T^j(n) ≥ n   ⟺   z_j ≥ z_0   ⟺   Σ_{t<j, e_t=0} ln(1 + 1/z_t) ≥ Λ.

*Proof.* By Lemma 1.1(a), `z_{t+1}/z_t` is `3/2` when `e_t = 1` and
`(1/2)(1 + 1/z_t)` when `e_t = 0`. Multiply over `t = 0..j−1` and take
logarithms. ∎

*Attribution.* For cycles this is Simons–de Weger (Acta Arith. 2005; v1.44)
Lemma 4: `0 < Λ < Σ 1/x_i` over the local minima. The local minima of a
cycle are exactly the ends of its zero-runs. Corollary 2.3 below is its
transfer to non-periodic windows.

This is an exact rearrangement of R–T Thm 4.2. R–T express the same ratio as
a product over odd terms, `Π (1 + 1/(3m))`; here it is a product over even
terms in the shifted variable `z`.

**Lemma 2.2 (one zero-run).** Let `[u, u+c)` be a maximal zero-run, `c ≥ 1`,
with end `ε = u + c ≤ j`, and let `w = z_ε`. Then:
- `z_t − 1 = 2^{ε−t}(w − 1)` for `u ≤ t ≤ ε`;
- the run's gain satisfies

      Σ_{t=u}^{ε−1} ln(1 + 1/z_t) < Σ_{t=u}^{ε−1} 1/z_t ≤ (1 − 2^{−c})/(w − 1) < 1/(w − 1) = 1/x_ε.

*Proof.*
- For `u ≤ t < ε`, `e_t = 0`, so `z_{t+1} = (z_t + 1)/2`, i.e.
  `z_t − 1 = 2(z_{t+1} − 1)`. Backward induction from `t = ε` gives the
  formula.
- Since `w ≥ 2`, `w − 1 ≥ 1`. Then
  `1/z_t = 1/(2^{ε−t}(w−1) + 1) < 1/(2^{ε−t}(w−1))`, and
  `Σ_{m=1}^{c} 2^{−m} = 1 − 2^{−c}`.
- The first inequality is `ln(1+y) < y` for `y > 0`. The sum is non-empty
  because `c ≥ 1`. ∎

**Corollary 2.3.** If `(n, j)` is paradoxical then `ζ ≥ 1` and

    Λ  <  Σ_{r=1}^{ζ} 1/x_{ε_r}.

*Proof.*
- If `ζ = 0` the gain sum in Lemma 2.1 is empty, i.e. `0 ≥ Λ`. This
  contradicts `3^q < 2^j`.
- Otherwise, sum Lemma 2.2 over the zero-runs and use Lemma 2.1. ∎

*Boundary cases.*
- If `v` starts with `0`, the first zero-run ends at `ε_1 = σ_1`, the start
  of the first one-run.
- If `v` ends with `0`, the last zero-run ends at `ε_ζ = j`, and
  `x_j = T^j(n) ≥ n ≥ 3`.
- If `v` ends with `1`, every zero-run ends at the start of a one-run.

## 3. PO-2: `Λ < k + 1` and the small time `s` (PROVEN, elementary)

**Proposition 3.1.** Let `(n, j)` be paradoxical with `k` runs. Then:

- (a) `Λ < ζ ≤ k + 1`. Equivalently `q > (j ln 2 − (k+1))/ln 3`. In integer
  form: `2^j < 3^{q+k+1}`.
- (b) There is a zero-run end `s = ε_{r*}` with `1 ≤ s ≤ j` and
  `x_s < (k+1)/Λ`.
- (c) `x_s ≤ X(j,q,k) := ⌈(k+1)·2^j / D⌉ − 1`, so
  `z_s ≤ Z*(j,q,k) := ⌈(k+1)·2^j / D⌉`.
- (d) `s = j` or `s = σ_i` for some `i`. Both `[0, s)` and `[s, j)` are
  aligned. With `k_1 = #{i : σ_i < s}` and `k_2 = k − k_1`, `[0,s)`
  contains exactly `k_1` one-runs and `[s,j)` exactly `k_2`
  (`k_1, k_2 ≥ 0`).

*Proof.*
- (a) Each `x_{ε_r} ≥ 1`, so Corollary 2.3 gives `Λ < ζ`, and Fact 0.1
  gives `ζ ≤ k+1`. For the integer form, `j ln 2 − q ln 3 < k + 1` means
  `2^j < 3^q e^{k+1}`, and `e < 3`.
- (b) The `ζ` positive terms `1/x_{ε_r}` sum to more than `Λ`. So the
  largest exceeds `Λ/ζ ≥ Λ/(k+1)`. Let `s` be its end time; then
  `x_s < (k+1)/Λ`. Also `s = ε_{r*} ≥ c_{r*} ≥ 1`.
- (c) Since `0 < D/2^j < 1`,

      Λ = −ln(3^q/2^j) = −ln(1 − D/2^j) > D/2^j,

  because `−ln(1−y) > y` for `0 < y < 1`. Hence `x_s < (k+1)2^j/D`. As
  `x_s` is an integer, `x_s ≤ ⌈(k+1)2^j/D⌉ − 1`. This also holds when
  `(k+1)2^j/D` is itself an integer.
- (d) A zero-run ends either at `j` or immediately before a `1`, which then
  starts a one-run (by maximality). A one-run with `σ_i < s` lies before
  the zero-run `[u_{r*}, s)`, so it ends at or before `u_{r*} < s`. A
  one-run with `σ_i ≥ s` lies in `[s, j)`. No one-run contains `s − 1`
  together with `s`, so no one-run crosses `s`. Trivially none crosses `0`
  or `j`. ∎

**Remarks.**
- (b) is the window form of Simons–de Weger Corollary 5 (`Λ < m/x_min` for
  cycles).
- (a) is the run-count analogue of Brox's Lemma 2.2 (`k ≤ 2n` for a cycle,
  from `2^k = Π(3 + 1/x) ≤ 4^n`).
- (c) is exact integer arithmetic: no logarithm is evaluated.

## 4. PO-3: the forward chain (PROVEN, elementary)

Let `[t, t')` be aligned and contain exactly `r ≥ 0` one-runs, with starts
`τ_1 < … < τ_r` and lengths `β_1, …, β_r`.

**Lemma 4.1 (real form).**
- `z_{τ_i} ≤ z_t^{θ^{i−1}}` and `β_i ≤ θ^{i−1} log2 z_t` for every `i`.
- `max_{t ≤ τ ≤ t'} z_τ ≤ z_t^{θ^r}`.
- `β_1 + … + β_r ≤ G_r · log2 z_t`.

*Proof.*
- `log2 z_t ≥ 1 > 0`, so `y ↦ z_t^y` is increasing.
- Between `t` and `τ_1` there are only zeros, so `z_{τ_1} ≤ z_t` by
  Lemma 1.1(d).
- Inductively, if `z_{τ_i} ≤ z_t^{θ^{i−1}}`, then by Lemma 1.1(c):
  - `β_i ≤ log2 z_{τ_i} ≤ θ^{i−1} log2 z_t`;
  - every value inside the run is `≤ z_{τ_i + β_i} ≤ z_{τ_i}^θ ≤ z_t^{θ^i}`.
- Up to `τ_{i+1}` (or `t'`) there are only zeros, which do not increase `z`.
- Summing gives `Σ β_i ≤ Σ_{i<r} θ^i log2 z_t = G_r log2 z_t`. ∎

*Attribution.* For cycles, Lemma 4.1 is Simons–de Weger Lemma 6
(`x_{i+1} < b^δ x_i^δ`) and the chaining in the proof of their Lemma 7. See
also Hercher Lemma 20 and the corrigendum to his Theorem 21. Working with
`z = x + 1` removes their factors `b` and `X_0`; this is cosmetic.

**Integer chain.** For integers `Z ≥ 1` define:
- `B(Z) = bitlength(Z) − 1`;
- `φ(Z) = ⌊3^{B(Z)} Z / 2^{B(Z)}⌋`;
- the chain `Z_0 = Z`, `Z_{i+1} = φ(Z_i)`;
- `Reach(Z, r) = Z_r` and `Ones(Z, r) = Σ_{i<r} B(Z_i)`.

**Lemma 4.2 (monotonicity).**
- `B` and `φ` are nondecreasing, and `φ(Z) ≥ Z`.
- Hence `Z ↦ Reach(Z,r)` and `Z ↦ Ones(Z,r)` are nondecreasing for each
  `r`.
- `r ↦ Reach(Z,r)` and `r ↦ Ones(Z,r)` are nondecreasing.

*Proof.*
- `φ(Z) = ⌊Z·(3/2)^{B(Z)}⌋` is the floor of a product of two positive
  nondecreasing functions, so it is nondecreasing.
- `Z·(3/2)^{B} ≥ Z`, and `Z` is an integer, so `φ(Z) ≥ Z`.
- Compositions and sums of nondecreasing maps are nondecreasing.
- In `r`, adding a step adds `B(Z_r) ≥ 0`, and `Z_{r+1} ≥ Z_r`. ∎

**Lemma 4.3 (domination; coverage of all run configurations).** If
`z_t ≤ Z`, then:
- `z_{τ_i} ≤ Z_{i−1}` and `β_i ≤ B(Z_{i−1})` for each `i`;
- `max_{t ≤ τ ≤ t'} z_τ ≤ Reach(Z, r)`;
- `β_1 + … + β_r ≤ Ones(Z, r)`.

*Proof.* Induction on `i`. Suppose `z_{τ_i} ≤ Z_{i−1}`; this holds for
`i = 1`, because only zero steps occur between `t` and `τ_1`.
- By Lemma 1.1(c), `β_i ≤ B(z_{τ_i}) ≤ B(Z_{i−1})`.
- The run's values are at most
  `z_{τ_i+β_i} = (3/2)^{β_i} z_{τ_i} ≤ (3/2)^{B(Z_{i−1})} Z_{i−1}`. This is
  an integer bound, so the values are `≤ φ(Z_{i−1}) = Z_i`.
- Only zero steps follow up to `τ_{i+1}` or `t'`, and they do not increase
  `z`.

The values before `τ_1` are `≤ Z = Z_0 ≤ Reach(Z,r)`. ∎

**Why every configuration is covered.**
- The proof uses only two facts about the actual orbit: `2^{β_i} | z_{τ_i}`
  (Lemma 1.1(b)), and that zero steps never increase `z` (Lemma 1.1(d)).
- It therefore holds for every admissible run length and every zero-gap
  length, and for every arithmetic realization. The bound is a pointwise
  majorant, not a search, so no configuration can be missed.
**Lemma 4.4 (relaxed DP; coverage).** Define

    Ones^rel(Z, r)  = max(0, max_{1≤b≤B(Z)} [ b + Ones^rel(3^b ⌊Z/2^b⌋, r−1) ]),
    Reach^rel(Z, r) = max(Z, max_{1≤b≤B(Z)} Reach^rel(3^b ⌊Z/2^b⌋, r−1)),

with `Ones^rel(Z, 0) = 0` and `Reach^rel(Z, 0) = Z`.

This is a **relaxation** of the dynamics, not an exact maximization. It allows
the quotient `⌊Z/2^b⌋` to be even, which in reality would extend the run, and
it omits the mandatory zero step between two maximal runs. It nevertheless
dominates every actual configuration:

- (i) **Monotone in `Z`.** By induction on `r`: as `Z` grows, the index set
  `{1, …, B(Z)}` grows, and each argument `3^b ⌊Z/2^b⌋` is nondecreasing in
  `Z`.
- (ii) **Coverage.** Take an aligned interval with `r` runs and `z_t ≤ Z`.
  - Zero steps do not increase `z`, so `z_{τ_1} ≤ Z`.
  - By Lemma 1.1(b),(c), `z_{τ_1} = 2^{β_1} y` with integer `y ≥ 1` and
    `β_1 ≤ B(z_{τ_1}) ≤ B(Z)`. Hence `y ≤ ⌊Z/2^{β_1}⌋`.
  - The run ends at `3^{β_1} y ≤ 3^{β_1} ⌊Z/2^{β_1}⌋`, and every value inside
    the run is at most that.
  - The following zero gap, however long, does not increase `z`.
  - By (i) and induction, the remaining `r − 1` runs contribute at most
    `Ones^rel(3^{β_1}⌊Z/2^{β_1}⌋, r−1)`, and their values are at most
    `Reach^rel` of the same argument.
  - The actual `β_1` is one of the indices `b` in the maximum. So the actual
    ones are at most `Ones^rel(Z, r)` and the actual values at most
    `Reach^rel(Z, r)`. ∎
- (iii) **`φ`-chain ≥ relaxed DP.** Every `b ≤ B(Z)` gives
  `3^b⌊Z/2^b⌋ ≤ ⌊(3/2)^{B(Z)} Z⌋ = φ(Z)`, because `(3/2)^b` is increasing.
  Lemma 4.2 then gives `Ones(Z,r) ≥ Ones^rel(Z,r)` and
  `Reach(Z,r) ≥ Reach^rel(Z,r)`.

**Exact maximal-run evaluation (measurement only).** `exact_runs(Z, r)` follows
the true dynamics in `z`-coordinates:
- a maximal run starting at even `z` has length exactly `v2(z)`;
- it ends at the odd value `3^{v2(z)} z/2^{v2(z)}`;
- at least one zero step `z ↦ (z+1)/2` follows, repeated while `z` is odd.

It returns the maximum, over all start values `2 ≤ z ≤ Z`, of the ones in the
next `r` maximal runs and of the values reached. A window that truncates the
last run has fewer ones and smaller values, so `exact_runs` also bounds
windows. Since every actual configuration is covered by Lemma 4.4:

    Ones(Z,r) ≥ Ones^rel(Z,r) ≥ exact ones,   Reach(Z,r) ≥ Reach^rel(Z,r) ≥ exact reach.

The tests check this hierarchy for every `Z < 2^14` and `r ≤ 5`. They also
check the chain against every aligned interval of the orbits of `n < 2500`,
`j = 70`, including intervals starting inside zero-runs and last runs
truncated at `j`.

## 5. PO-4: the two-sided decomposition, Theorem P3.2 (PROVEN, elementary)

**Lemma 5.1 (identity).** For all integers `k_1, k_2 ≥ 0` with
`k = k_1 + k_2`:

    θ^{k_2} G_{k_1} + G_{k_2} = G_k.

*Proof.*

    θ^{k_2} G_{k_1} = Σ_{i=0}^{k_1−1} θ^{i+k_2} = Σ_{i=k_2}^{k−1} θ^i,

so

    θ^{k_2} G_{k_1} + G_{k_2} = Σ_{i=k_2}^{k−1} θ^i + Σ_{i=0}^{k_2−1} θ^i = Σ_{i=0}^{k−1} θ^i = G_k.

Empty sums are zero, so the cases `k_1 = 0` and `k_2 = 0` are included. ∎

**Theorem 5.2 (P3.2, run–size bound).** Let `(n, j)` be paradoxical with `k`
runs of ones. Then

    q  ≤  G_k · log2 z_s  <  G_k · log2(1 + (k+1)/Λ)  <  G_k · log2(1 + (k+1)·2^j/D),

where `s` is the time from Proposition 3.1. Moreover
`n + 1 ≤ z_s^{θ^{k_2}} ≤ (Z*)^{θ^k}`.

*Proof.* Take `s`, `k_1`, `k_2` from Proposition 3.1(d).
1. **After `s`.** `[s, j)` is aligned with `k_2` runs. By Lemma 4.1:
   - the ones in `[s, j)` number at most `G_{k_2} log2 z_s`;
   - `z_j ≤ z_s^{θ^{k_2}}`.
2. **Paradox.** `z_0 ≤ z_j` (Lemma 2.1), so `log2 z_0 ≤ θ^{k_2} log2 z_s`.
3. **Before `s`.** `[0, s)` is aligned with `k_1` runs. By Lemma 4.1 the
   ones in `[0, s)` number at most `G_{k_1} log2 z_0`, which by step 2 is at
   most `θ^{k_2} G_{k_1} log2 z_s`.
4. **Sum.** The ones in `[0,s)` and `[s,j)` together are all `q` ones. By
   Lemma 5.1, `q ≤ (θ^{k_2} G_{k_1} + G_{k_2}) log2 z_s = G_k log2 z_s`.
5. **Small `z_s`.** By Proposition 3.1(b),(c),
   `z_s < 1 + (k+1)/Λ < 1 + (k+1)2^j/D`. `log2` is increasing and
   `G_k > 0` for `k ≥ 1`.
6. **Start bound.** `n + 1 = z_0 ≤ z_j ≤ z_s^{θ^{k_2}} ≤ z_s^{θ^k}`,
   using `z_s ≥ 2`. ∎

*Attribution.* For cycles, the real form is Simons–de Weger Lemma 7:
`0 < Λ < m c_m 2^{−(δ−1)K/(δ^m−1)}`, i.e. `K < G_m log2(m c_m/Λ)`, with the
same `G_m`. The step not in that paper is the treatment of a non-periodic
window: the split at the interior small time `s`, with `z_0 ≤ z_j` closing
the loop in place of cyclicity (steps 1–4 above). See Section 11.

*Boundary cases.*
- `k_1 = 0`: `s` is not after the first one-run start. This includes
  `s = σ_1` when `v` starts with `0`. Step 3 contributes `G_0 = 0`.
- `k_2 = 0`: `s = j`. Step 1 contributes nothing and `z_j = z_s`.
- `k = 1`: `q ≤ log2 z_s`. This does **not** by itself re-prove the one-run
  impossibility.
  - For `(j,q,k) = (8,5,1)`, the integer form gives `Z* = ⌈2·256/13⌉ = 40`
    and `Q = 5 = q`, so the cell is not excluded.
  - The real form gives `q ≤ log2(1 + 2/Λ) ≈ 5.29`, with `Λ ≈ 0.0523`, which
    does not exclude it either.
  - One-run impossibility is the known result of R–T Remark 5.5 / Appendix A
    (and Steiner 1977 for the cyclic case). Phase 2 Prop. 4.1 is a re-proof.
  - The `K = 1` case of the classification in Section 8 is an *independent,
    computer-assisted* confirmation, conditional on Rhin.

**Theorem 5.3 (integer form; used in all computations).** With
`Z* = Z*(j,q,k)`:

    q  ≤  Q(j,q,k) := max_{k_1 + k_2 = k} [ Ones(Reach(Z*, k_2), k_1) + Ones(Z*, k_2) ],
    n + 1 ≤ Reach(Z*, k).

*Proof.* Repeat the proof of Theorem 5.2 with Lemma 4.3 in place of
Lemma 4.1.
- After `s`, with `z_s ≤ Z*`: the ones number at most `Ones(Z*, k_2)`, and
  `z_j ≤ Reach(Z*, k_2)`.
- Hence `z_0 ≤ z_j ≤ Reach(Z*, k_2)`, and the ones before `s` number at
  most `Ones(Reach(Z*, k_2), k_1)`.
- The split `(k_1, k_2)` is unknown, so take the maximum over all splits. ∎

**Lemma 5.4 (monotone in `k`).** If `k ≤ K` then `Q(j,q,k) ≤ Q(j,q,K)` and
`X(j,q,k) ≤ X(j,q,K)`.

*Proof.*
1. `Z*(j,q,k) = ⌈(k+1)·2^j/D⌉`. Since `D > 0`, the argument `(k+1)2^j/D`
   is strictly increasing in `k`, and `⌈·⌉` is nondecreasing. Hence
   `Z*(j,q,k) ≤ Z*(j,q,K)` and `X(j,q,k) = Z*(j,q,k) − 1 ≤ X(j,q,K)`.
2. Fix a split `k = k_1 + k_2`. Then `(k_1', k_2') = (k_1 + K − k, k_2)` is
   a split of `K`.
3. By Lemma 4.2 (`Reach` and `Ones` nondecreasing in `Z` and in `r`) and
   step 1:
   - `Reach(Z*_k, k_2) ≤ Reach(Z*_K, k_2)`;
   - hence `Ones(Reach(Z*_k, k_2), k_1) ≤ Ones(Reach(Z*_K, k_2), k_1')`;
   - and `Ones(Z*_k, k_2) ≤ Ones(Z*_K, k_2)`.
4. So the term of `Q(j,q,k)` for `(k_1, k_2)` is at most the term of
   `Q(j,q,K)` for `(k_1', k_2')`. Taking maxima gives
   `Q(j,q,k) ≤ Q(j,q,K)`. ∎

The tests check this monotonicity, with `Z*` varying in `k`, for every
contracting cell with `j < 200` and `k ≤ 8`.

So a cell `(j, q)` with `q > Q(j,q,K)` contains no paradoxical sequence with
at most `K` runs.

## 6. PO-5: finiteness for bounded runs, Corollary P3.3

**Input (published; computer-aided).** Rhin 1987, as stated in R–T
Prop. 6.3 (arXiv v5): for integers `u_0, u_1, u_2` with
`H = max(|u_1|, |u_2|) ≥ 2`,

    |u_0 + u_1 ln 2 + u_2 ln 3| ≥ H^{−13.3}.

We apply it with `(u_0, u_1, u_2) = (0, j, −q)`. Since `3^q < 2^j`, `q < j`,
so `H = j`. With `j ≥ 2`, `Λ ≥ j^{−13.3}`.

**Corollary 6.1 (P3.3; PROVEN conditional on Rhin).** Fix `k ≥ 1` and define

    F_k(j) = (j ln 2 − (k+1))/ln 3 − G_k·(log2(k+2) + 13.3·log2 j).

If `J ≥ max(2, j_mono(k))` with `j_mono(k) = 13.3 θ G_k / ln 2`, and
`F_k(J) > 0`, then every paradoxical sequence with at most `k` runs has
`j < J`. For each `k` such a `J` exists. With `n < 2^j` (or
`n + 1 ≤ Reach(Z*, k)`), there are only finitely many paradoxical sequences
with at most `k` runs.

*Proof.* Let `(n, j)` be paradoxical with `k' ≤ k` runs and `j ≥ J ≥ 2`.
- By Proposition 3.1(a), `q > (j ln 2 − (k'+1))/ln 3`.
- By Theorem 5.2 and Rhin,
  `q < G_{k'} log2(1 + (k'+1) j^{13.3}) ≤ G_{k'}(log2(k'+2) + 13.3 log2 j)`,
  because `j^{13.3} ≥ 1`.
- Both bounds are monotone in `k'` in the safe direction (`G` and `log2(k+2)`
  increase, `−(k+1)` decreases). So `F_k(j) < 0`.
- But `F_k'(j) = ln 2/ln 3 − 13.3 G_k/(j ln 2)`, which is positive for
  `j > 13.3 θ G_k/ln 2 = j_mono(k)`. So for `j ≥ J`,
  `F_k(j) ≥ F_k(J) > 0`, a contradiction.
- Existence of `J`: `F_k(j) → ∞`, linearly against logarithmically.
- Finiteness of `n`: Phase 2 Thm 2.1, which uses R–T Thm 2.4 and Lemma B.1.
  Alternatively, `n + 1 ≤ Reach(Z*, k)` from Theorem 5.3 without any
  published input. ∎

**Certification of each integer `J(k)`.**
1. Compute a rational upper bound `jm⁺ ≥ j_mono(k)`, using `θ⁺`, `G_k⁺` and
   `ln2⁻`.
2. Define

       F⁻(j,k) = (j·ln2⁻ − (k+1))/L − G_k⁺·(log2⁺(k+2) + 13.3·log2⁺ j),

   where `L = ln3⁺` if the numerator is `≥ 0` and `L = ln3⁻` otherwise. Every
   enclosure is used in the safe direction, so `F⁻(j,k) ≤ F_k(j)` for every
   `j ≥ 1`.
3. `J(k)` is the smallest integer `J ≥ max(2, ⌈jm⁺⌉)` with `F⁻(J,k) > 0`,
   found by doubling then bisection on `F⁻`.
4. The exact certificate `(J, jm⁺, F⁻(J,k))` is stored as rationals.
5. **The proof uses only `F⁻(J,k) > 0` and `J ≥ j_mono(k)`.** Minimality is
   not claimed.
6. As a diagnostic, an independent 80-digit `decimal` evaluation checks
   `F_k(J−1) < 0 < F_k(J)`. This holds for every `k ≤ 12`, so the certified
   `J` is the true root above `j_mono`. The test suite checks the certificate
   and the bracket for `k ≤ 8`.

The earlier plan's list `158, 499, …` came from a looser float scan and lay
below the roots (`F_1(158) ≈ −0.859`, `F_10(57365) ≈ −21.62`). It was never
used as a certificate.

Results (`results/phase3/rhin_thresholds.csv`):

| k | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| J(k) | 160 | 502 | 1112 | 2165 | 3954 | 6964 | 12001 | 20392 |

## 7. PO-6: logarithmic lower bound on the run count, Corollary P3.4

**Corollary 7.1 (P3.4; PROVEN conditional on Rhin).** Every paradoxical
sequence `(n, j)` with `j ≥ 32` and `k` runs satisfies

    k  >  log_θ j − log_θ log2 j − C,   C = log_θ( 28.6 ln 3 / ((θ−1) ln 2) ) < 9.4454.

Equivalently, `k ≥ (1/ln θ)·ln j − O(ln ln j)`, with
`1/ln θ = 1/ln(log2 3) = 2.171266231…`.

*Proof.*
- **Case `k ≥ log_θ j`.** Since `j ≥ 32`, `log2 j ≥ 5`, so
  `log_θ log2 j > 0`; also `C > 0`. The claim holds.
- **Case `k < log_θ j`.** Then `k + 1 < log_θ j + 1` and
  `k + 2 < log_θ j + 2`.
  - Proposition 3.1(a), Theorem 5.2 and Rhin give

        (j ln 2 − (k+1))/ln 3  <  q  <  G_k (log2(k+2) + 13.3 log2 j).

  - **Side condition (a):** `log_θ j + 1 ≤ (j ln 2)/2`. It holds at
    `j = 32`, certified with rational bounds
    (`results/phase3/certified_constants.json`). The difference
    `(j ln 2)/2 − log_θ j − 1` has derivative `ln2/2 − 1/(j ln θ) > 0` for
    `j > 2/(ln 2 · ln θ) ≈ 6.27`, so it holds for all `j ≥ 32`.
  - **Side condition (b):** `log_θ j + 2 ≤ j`, i.e.
    `log2(log_θ j + 2) ≤ log2 j`. It holds at `j = 32`, and
    `j − log_θ j − 2` is increasing for `j > 1/ln θ ≈ 2.17`.
  - With (a) and (b): `j ln 2 − (k+1) ≥ (j ln 2)/2`, and
    `log2(k+2) + 13.3 log2 j ≤ 14.3 log2 j`. So
    `G_k > (j ln 2)/(28.6 ln 3 · log2 j)`.
  - Since `θ^k = 1 + (θ−1)G_k > (θ−1)G_k`:
    `θ^k > c·j/log2 j` with `c = (θ−1) ln 2/(28.6 ln 3)`.
  - Take `log_θ`. ∎

**Remarks.**
- *Attribution.* For cycles, the same form with a better constant is
  Simons–de Weger Lemma 14 (`K < K_1(m) ~ 15.107·m·θ^m`). It is also
  implicit in Brox's proof (Section 11).
- The constant is not optimal. Side condition (a) gives away a factor 2,
  and `14.3` could be `13.3`. The same inequalities give, asymptotically,
  `C = log_θ(13.3 θ/(θ−1)) ≈ 7.783` (found by review R4). The certified
  value `C < 9.4454` is kept because it is the one proved here for all
  `j ≥ 32`.
- The bound is vacuous for small `j`: its right-hand side is `≤ 0` for
  `j < 739` and `≤ 1` for `j < 1266`. For small `j`, use the per-`j` table
  below or the classification of Section 8.
- The constant `C` is certified with rational enclosures: `C_upper` in
  `certified_constants.json`.
- A sharper, non-asymptotic, per-`j` statement is `certified_min_runs(j)`.
  It is the least `k` with `F_lower(j, k) < 0`; all smaller `k` are
  certified impossible at length `j` (`results/phase3/run_lower_bounds.csv`).
  For example, every paradoxical sequence with `j = 10^6` has at least 16
  runs, and with `j = 10^{12}` at least 45.

**Why the method stops at a logarithm.**
- The bound uses only sizes: run lengths are limited by `log2 z`, and `z`
  grows at most to the power `θ` per run.
- Geometric run growth `β_{i+1} ≈ θ β_i` is consistent with every size
  constraint used. With `k` runs it accommodates about `θ^k` ones.
- A linear lower bound on the run count would need arithmetic information
  about the realizations, such as the `y_r` in `z = 2^β y`. That is the
  content of Phase 2 Conjecture 16, which remains CONJECTURED.

## 8. PO-7: classification of paradoxical sequences with at most `K` runs

**Theorem 8.1 (P3.5; PROVEN given Rhin, with COMPUTATIONALLY VERIFIED exact
steps).** Let `K_final = 7`. The paradoxical sequences with at most `K_final`
runs of ones are exactly those in
`results/phase3/paradoxical_at_most_7_runs.csv`. For `K' < K_final`, they are
the rows with at most `K'` runs. The statement is made **only because** the
run reports `classification_status = COMPLETE`, i.e. every surviving cell was
scanned in full (see "Budget" below).

There are exactly **38** such sequences:
- the 5 with `(j,q) = (8,5)`, starts 7, 9, 18, 19, 25, each with 3 runs;
- 33 with `(j,q) = (27,17)`: 4 with 6 runs and 29 with 7 runs.

In particular:
- no paradoxical sequence has 1 or 2 runs;
- the only ones with 3, 4 or 5 runs are the five with `j = 8`.

The 1539 surviving cells reach `j = 550`. The scan used exactly the predicted
2.44·10^9 steps.

**Budget and completeness rule.**
- Before scanning, `plan_scan` computes `N(j,q,K)` for every surviving cell
  and the predicted work `W = Σ_j (max_q N − 2)·j` shortcut steps.
- Hard limits: `W ≤ 5·10^9` and a scan wall-clock of at most 90 minutes.
- If the prediction exceeds the budget, nothing is scanned
  (`OVER_BUDGET`) and `K` is lowered.
- A timeout leaves cells with `completed = false` (`INCOMPLETE`).
- A list is a theorem only under `COMPLETE`.
- Measured predictions:

| K | predicted W | decision |
|---|---|---|
| 6 | 3.77·10^8 | within budget |
| 7 | 2.44·10^9 | within budget |
| 8 | 6.87·10^9 | over budget, not scanned |

  Hence `K_final = 7`. No classification is claimed for `K = 8`.

**Lists for `K' < K_final`.** These follow from the single `K_final` scan:
- `F_k(j)` is decreasing in `k` for fixed `j`, and `j_mono(k)` is increasing.
  Hence the Rhin exclusion of `j ≥ J(K_final)` holds for every `K' ≤ K_final`.
- Lemma 5.4 shows that every cell surviving for `K'` survives for `K_final`,
  with `X(·,K') ≤ X(·,K_final)` and so `N(·,K') ≤ N(·,K_final)`.
- So the `K_final` scan covers every sequence with at most `K'` runs.

*Proof.* Let `(n, j)` be paradoxical with `k ≤ K` runs.
- (i) **Large `j`.** By Corollary 6.1, `j < J(K)`.
- (ii) **Cell exclusion.** By Proposition 3.1(a), `3^{q+k+1} > 2^j`, hence
  `3^{q+K+1} > 2^j`. Together with `3^q < 2^j`, only finitely many `q` per
  `j` remain. For each such cell `(j, q)` with `j < J(K)`, if
  `q > Q(j,q,K)` the cell contains no such sequence, by Theorem 5.3 and
  Lemma 5.4. This test uses exact integers only.
- (iii) **Exhaustive scan of the surviving cells.** For a surviving cell,
  Proposition 3.1(b),(c) and Lemma 5.4 give `x_s ≤ X(j,q,k) ≤ X(j,q,K)`
  and `1 ≤ s ≤ j`. So

      n ≤ T^j(n) = T^{j−s}(x_s) ≤ N(j,q,K) := max{ T^ℓ(m) : 1 ≤ m ≤ X(j,q,K), 0 ≤ ℓ ≤ j }.

  Every start `3 ≤ n ≤ N(j,q,K)` is then examined by exact iteration,
  recording `q`, `T^j(n)` and the run count. This covers **every** word of
  the cell: any paradoxical sequence in the cell with at most `K` runs has a
  start among the scanned integers, and its word is computed, not
  enumerated. The scan does not use the published census or R–T Thm 2.4.
- (iv) **Consistency check.** The scan also records every paradoxical
  sequence with at most `K` runs found at length `j` in any `q`. When every
  cell at that `j` was tested by step (ii) at the same `K` (i.e.
  `j < J(K)`), the code asserts that each lies in a surviving cell with
  `n ≤ N`; a violation would refute step (ii). The forced full scan of
  (92,58) at `k = 35` makes no such assertion, because the other `q` at
  `j = 92` were not tested at `k = 35`. ∎

**The cell (92, 58).** This is the only paradoxical group with `j > 80` known
from R–T, and it is outside the Phase 2 enumeration.
- It is scanned unconditionally (forced cell).
- A word of length 92 with 58 ones has at most `min(58, 92 − 58 + 1) = 35`
  runs, so the scan with `k = 35` covers **all** words of the cell.
- Result (`results/phase3/scan_92_58.json`): exactly the five starts
  3567, 4491, 4513, 4521, 4551, each with at least 22 runs. This agrees with
  R–T Appendix C (arXiv v5).
- The same bound `n ≤ N(j,q,k_max)` with `k_max = min(q, j − q + 1)` turns
  any single cell into a finite exhaustive scan. In the worst case this is
  the "small minimum plus excursion" method of R–T Thm 5.3, specialized to
  one cell.

**Cycles.** A nontrivial positive cycle with `m` runs of ones per period
gives a paradoxical sequence `(min, L)` with exactly `m` runs: the cycle's
minimum is odd and is preceded by an even term, so no runs merge. So
Theorem 8.1 implies there is no nontrivial cycle with at most 7 runs. This is
far weaker than Hercher (`m ≤ 91`), and consistent with it.

## 9. Certified arithmetic

- **`ln` enclosures.** `ln_enclosure(x)` reduces `x ≥ 1` to
  `x/2^e ∈ [1, 2]` and uses `ln x = 2 Σ_{m≥0} y^{2m+1}/(2m+1)` with
  `y = (x−1)/(x+1) ∈ [0, 1/3]`.
  - Powers of `y` are exact `Fraction`s.
  - Each term is rounded down into the lower sum and up into the upper sum
    (denominator `2^160`).
  - The exact tail bound `2 y^{2M+1}/((2M+1)(1−y^2))` is added to the upper
    sum.
  - This gives certified `lo ≤ ln x ≤ hi`, with width below `2^{−100}`
    (tested).
- **`θ`.** `θ ∈ [ln3_lo/ln2_hi, ln3_hi/ln2_lo]`. The interval is
  independently checked against integer certificates `3^a < 2^b` (or `>`)
  for nine convergents of `log2 3`, up to `(15601, 24727)`.
- **Directions.** Every inequality is evaluated with each enclosure in the
  safe direction:
  - `G_k` from above;
  - `j ln 2` from below;
  - `ln 3` in a denominator from above;
  - `log2 j` from above.
- **What uses no logarithm.** All cell decisions
  (`3^{q+K+1} > 2^j`, `Z* = ⌈(K+1)2^j/D⌉`, `Q`, the scans) are pure integer
  arithmetic.
- **Floats.** Floating-point values appear only in descriptive columns
  (`*_float`).

## 10. Direction A identities (PO-8)

**Lemma 10.1 (rotation covariance; PROVEN, elementary).** Let `v = e w` with
`|v| = j`, `q` ones, `D = 2^j − 3^q > 1`, and `σv = w e`. Then

    R(σv) ≡ 3^{e}·2^{−1}·R(v)   and   d(σv) ≡ 3^{e}·2^{−1}·d(v)   (mod D).

*Proof.*
- The concatenation identity `R(uw) = 3^{q(w)} R(u) + 2^{|u|} R(w)`
  (Phase 2, §5.2) with `R("1") = 1` and `R("0") = 0` gives:
  - `R(ew) = e·3^{q(w)} + 2R(w)`;
  - `R(we) = 3^e R(w) + e·2^{j−1}`.
- Hence `3^e R(ew) = e·3^q + 2·3^e R(w) = e·3^q + 2R(we) − e·2^j`, which is
  `≡ 2R(we) (mod D)`.
- `D` is odd, so 2 is invertible mod `D`.
- `q` is unchanged by rotation, so the same factor carries over to
  `d = R·3^{−q}`. ∎

**Lemma 10.2 (defect decomposition; PROVEN, elementary).** Let `n ≥ 1` have
word `v` of length `j` with `3^q ≠ 2^j`. Let `Δ_n = T^j(n) − n` (the integer
excess; not the residue `d(v)` of Lemma 10.1, although `Δ_n = d(v)` when
`(n,j)` is paradoxical, by Phase 2 Thm 3.1). Let `ξ_i = R(σ^i v)/D`, and let
`q_i` be the number of ones among `e_0, …, e_{i−1}`. Then for `0 ≤ i ≤ j`,

    T^i(n) = ξ_i − (Δ_n/D)·3^{q_i}·2^{j−i}.

*Proof.*
- Write `v = PS` with `|P| = i`, and let `A_P(x) = (3^{q_i}x + R(P))/2^i`.
  Then `T^i(n) = A_P(n)` and `A_v = A_S ∘ A_P`.
- `ξ_0 = R(v)/D` is the unique fixed point of `A_v`, because its slope is
  `3^q/2^j ≠ 1`.
- `A_P(ξ_0)` is a fixed point of `A_{SP} = A_P ∘ A_S`, so
  `A_P(ξ_0) = R(SP)/D = ξ_i`.
- From `2^j T^j(n) = 3^q n + R` we get `n = ξ_0 − 2^j Δ_n/D`.
- `A_P` is affine with slope `3^{q_i}/2^i`. ∎

Both identities are elementary consequences of the Böhm–Sontacchi / Lagarias
1990 description of rational cycles.

**Corollary 10.3 (comparison with the rational cycle).** If `(n, j)` is
paradoxical, then `T^i(n) ≤ ξ_i` for `0 ≤ i ≤ j`.

*Proof.* `Δ_n ≥ 0` and `D > 0` in Lemma 10.2. ∎

Their status as a restriction is given in the report (§5).

## 11. Comparison with Brox (2000) and Simons–de Weger (2005/2010)

Both papers were read in full. Brox: CC-BY copy from bibliotekanauki.pl. The
IMPAN mirror `matwbn.icm.edu.pl` returned HTTP 403 to this environment.
Simons–de Weger: v1.44 (2010) from deweger.net; lemma numbers refer to it.

**Translation.**
- For a cycle `Γ`, the window starting at its minimum, of length one period
  `L`, is paradoxical. The minimum is odd and preceded by an even term, so
  the window's word starts with 1, ends with 0, and has exactly as many runs
  of ones as the cyclic word.
- Brox's descending elements (`k(x) ≥ 2`) are exactly the last elements of
  runs of ones, so `δ(Γ) = k`.
- `|Γ| = q`. By Brox's Lemma 2.2, `θq < L ≤ 2q`.

**(a) What Brox's proof gives, with constants made explicit.**
- Brox's (4.3), before specializing `ν`, reads
  `3^{−n} min_j H_j < ν·2^{max(0,Δ) − A_ν n}` with
  `A_ν = (θ−1)/(θ^ν − 1) = 1/G_ν`.
- His (4.4) reads `3^{−n}|M| > (θn+1)^{−C_0}·2^{max(0,Δ)−1}`.
- A cycle needs `min_j H_j ≥ |M|`, so every cycle satisfies
  `A_ν n < log2(2ν) + C_0 log2(θn + 1)`. That is,

      θ^ν > 1 + (θ − 1)·n / (log2(2ν) + C_0·log2(θn + 1)),

  i.e. `ν > log_θ n − log_θ log n − O_{C_0}(1)`.
- With Rhin in place of Baker–Feldman: `|k ln2 − n ln3| ≥ k^{−13.3}`, and
  `k ≤ 2n`, so one may take `C_0 ≈ 13.3`.
- **So Brox's method gives leading coefficient `1/ln θ = 2.171266…`.** His
  stated `2 log|Γ|` is a convenient choice satisfying
  `γ = 1 − 2 ln θ > 0`, not the limit of the method.

**(b) Simons–de Weger.**
- Lemma 7: `0 < Λ < m·c_m·2^{−(δ−1)K/(δ^m − 1)}`, with `δ = θ`, `K = q`,
  `m = k` and `c_m < 0.77`. Equivalently,

      K < G_m · log2(m·c_m / Λ).

  This is the cycle form of Theorem 5.2 (P3.2), with the same `G_m` and no
  loss.
  - Its proof chains `x_{i+1} < b^δ x_i^δ` cyclically (Lemma 6) and chooses
    `x_0 = x_min` "because of the cyclicity".
  - Our Theorem 5.2 replaces both uses of cyclicity by the interior small
    time `s` and the inequality `z_0 ≤ z_j`. The price is `k+1` (and a `+1`)
    inside the logarithm instead of `m·c_m`.
- Lemma 14: `K < K_1(m)` with `K_1(m)/(m δ^m) → 15.107…`. Hence
  `m > log_δ K − log_δ m − O(1)`, the cycle form of Corollary 7.1 (P3.4).
- Theorem 3(a), attributed there to Brox: finitely many `m`-cycles. This is
  the cycle form of Corollary 6.1 (P3.3).

**(c) Conclusion.**
- Corollary 7.1 applied to cycles excludes cycles with
  `δ(Γ) < c·ln|Γ|` for every `c < 1/ln θ`, for large `|Γ|`. Formally this
  exceeds Brox's stated constant 2, but **the same coefficient is already
  implicit in Brox's proof (part (a)) and explicit in Simons–de Weger
  Lemma 14**. **No coefficient improvement is claimed.**
- Theorems 5.2 and 5.3 and Corollaries 6.1 and 7.1 are a **transfer of the
  Simons–de Weger / Brox cycle theory to non-periodic paradoxical windows**,
  as proposed in R–T Remark 5.5. The one step not taken from those papers is
  the two-sided split at the small time `s` together with `z_0 ≤ z_j`
  (Theorem 5.2, steps 1–4), which replaces cyclic closure.
- A direct transfer of Brox's own proof through Corollary 10.3 works for
  words that do not both start and end with `1`. For words `1…1` the merged
  cyclic run needs `ξ_{σ_k} + 1 ≥ 2^{β_k + β_1}`, which fails on data.
  - Example: `(n,j) = (2415, 46)`, where `ξ_{41} + 1 ≈ 392.79 < 512`. Four of
    247 such words with `n < 10^5` fail.
  - That route is therefore CONJECTURED (not available) for words of the
    form `1…1`.
