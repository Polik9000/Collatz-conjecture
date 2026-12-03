# Arithmetic of run realizers (Phase 4 proofs)

Report: `docs/phase4-report.md`. Literature: `docs/phase4-literature-audit.md`.
Code: `src/collatz_research/run_realizers.py`. Tests:
`tests/test_run_realizers.py`. Data: `results/phase4/`.

Labels: PROVEN, CONDITIONAL (on a named published theorem or a named
conjecture), COMPUTATIONALLY VERIFIED (finite, exact), CONJECTURED, KNOWN,
FAILED.

## 0. Conventions

- `T(x) = x/2` for even `x` and `(3x+1)/2` for odd `x`; `x_t = T^t(n)`,
  `z_t = x_t + 1`; `θ = log2 3`.
- A **window** is a pair `(n, j)` with `n ≥ 1`, `j ≥ 1`. Its parity word is
  `v = e_0 … e_{j−1}`, `e_t = x_t mod 2`, with `q` ones.
- **Paradoxical** (R–T Def. 1.1): `n ≥ 3`, `3^q < 2^j`, `x_j ≥ n`.
- If `q ≥ 1`, write uniquely

      v = 0^{α_0} 1^{β_1} 0^{α_1} 1^{β_2} ⋯ 0^{α_{k−1}} 1^{β_k} 0^{α_k},

  with `k ≥ 1`, `β_i ≥ 1`, `α_1, …, α_{k−1} ≥ 1` (internal gaps) and
  `α_0, α_k ≥ 0` (boundary gaps). Run `i` starts at
  `s_1 = α_0`, `s_{i+1} = s_i + β_i + α_i`. Then
  `j = α_0 + Σβ_i + Σ_{i=1}^{k} α_i` and `q = Σβ_i`.
- `Q_i = β_1 + … + β_{i−1}` (ones before run `i`) and
  `J_i = j − s_i − β_i` (steps after run `i`).
- `R(v)` is the integer with `2^j x_j = 3^q n + R(v)` for every `n` with
  word `v` (Phase 2; `word_remainder`). Recursively `R(∅) = 0`,
  `R(v'0) = R(v')`, `R(v'1) = 3R(v') + 2^{|v'|}`.

**Lemma 0.1 (shifted dynamics; KNOWN, Phase 3 Lemma 1.1).** If `e_t = 1`
then `z_{t+1} = 3z_t/2`; if `e_t = 0` then `z_{t+1} = (z_t+1)/2 ≤ z_t`. A run
of `β` ones starting at `t` forces `2^β | z_t` and `z_{t+β} = 3^β z_t/2^β`.
(Hercher Lemma 8; Simons–de Weger Lemma 6.)

## 1. The exact model (Theorem L1)

**Definition.** The **realizer** of run `i` is `y_i = z_{s_i}/2^{β_i}`, a
positive integer by Lemma 0.1.

**Theorem 1.1 (L1; PROVEN, elementary).** Let `k ≥ 1` and integers
`α_0 ≥ 0`, `β_1..β_k ≥ 1`, `α_1..α_{k−1} ≥ 1`, `α_k ≥ 0`, and positive
integers `y_1..y_k` be given. Put `n = 2^{α_0}(2^{β_1} y_1 − 1)` and
`j = α_0 + Σβ_i + Σα_i`. The following are equivalent.

1. `n` has parity word `0^{α_0}1^{β_1}0^{α_1}⋯1^{β_k}0^{α_k}` of length `j`,
   and its realizers are `y_1, …, y_k`.
2. (a) `y_i` is odd for `1 ≤ i < k`;
   (b) `2^{α_i+β_{i+1}} y_{i+1} = 3^{β_i} y_i + 2^{α_i} − 1` for `1 ≤ i < k`;
   (c) if `α_k ≥ 1` then `2^{α_k} | 3^{β_k} y_k − 1`.

Moreover, under these conditions:
- (d) `α_i = v2(3^{β_i}y_i − 1)` exactly for `1 ≤ i < k`;
- (e) `y_k` is odd when `α_k ≥ 1`; when `α_k = 0`, `y_k` may be even;
- (f) `z_j = (3^{β_k} y_k + 2^{α_k} − 1)/2^{α_k}`, an exact division;
- (g) `(n, j)` is paradoxical iff `n ≥ 3`, `3^q < 2^j` and
  `3^{β_k}y_k + 2^{α_k} − 1 ≥ 2^{α_k}(n + 1)`. All quantities are integers.

*Proof.*

(1 ⇒ 2).
- Let `i < k`. Run `i` occupies `[s_i, s_i+β_i)` and is followed by
  `α_i ≥ 1` zeros. By Lemma 0.1, `z_{s_i+β_i} = 3^{β_i} y_i`. Hence
  `x_{s_i+β_i} = 3^{β_i}y_i − 1`.
- This value is even (its parity is `e_{s_i+β_i} = 0`), so `3^{β_i} y_i` is
  odd and `y_i` is odd. This is (a).
- During the gap, `x` is halved `α_i` times. Each of the first `α_i` values
  is even, and the value after the gap is odd, because run `i+1` starts
  there. Hence `v2(3^{β_i} y_i − 1) = α_i` exactly, which is (d), and
  `x_{s_{i+1}} = (3^{β_i}y_i − 1)/2^{α_i}`.
- By definition `x_{s_{i+1}} + 1 = 2^{β_{i+1}} y_{i+1}`. Multiplying by
  `2^{α_i}` gives (b).
- If `α_k ≥ 1`, the same argument for the final gap gives
  `2^{α_k} | 3^{β_k}y_k − 1`, which is (c). The parity of `x_j` is not part
  of the word, so nothing more is forced.
- Finally `x_{s_1} = 2^{β_1}y_1 − 1` is odd and is preceded by `α_0` even
  steps, so `n = 2^{α_0} x_{s_1}`.

(2 ⇒ 1). Induction along the word.
- `n = 2^{α_0} m` with `m = 2^{β_1}y_1 − 1` odd. So the first `α_0` steps
  are even and lead to `x_{α_0} = m`, with `z = 2^{β_1}y_1`.
- Suppose `z_{s_i} = 2^{β_i} y_i`. Then for `0 ≤ r < β_i`,
  `z_{s_i + r} = 3^r 2^{β_i − r} y_i` is even. So `x_{s_i+r}` is odd and the
  step is a one-step, by Lemma 0.1 applied forward. This gives `β_i` ones
  and `z_{s_i+β_i} = 3^{β_i} y_i`.
- If `i < k`, (b) gives `3^{β_i}y_i − 1 = 2^{α_i}(2^{β_{i+1}} y_{i+1} − 1)`,
  and the right-hand factor is odd since `β_{i+1} ≥ 1`. Hence
  `x_{s_i+β_i} = 3^{β_i}y_i − 1` has 2-adic valuation exactly `α_i`. So the
  next `α_i` steps are zeros, and they end at the odd value
  `2^{β_{i+1}}y_{i+1} − 1`. Thus run `i` is maximal on the right, run `i+1`
  starts at `s_{i+1}`, and `z_{s_{i+1}} = 2^{β_{i+1}} y_{i+1}`.
- If `i = k`, (c) makes the last `α_k` steps zeros, which completes the word.
  Maximality of run `k` on the right inside the window holds because either
  `α_k ≥ 1` or the run reaches the window end.
- Left maximality of each run holds because each run is preceded by a zero
  or by the window start.

Condition 2(a) is redundant given 2(b): `α_i ≥ 1` makes
`3^{β_i}y_i = 2^{α_i}(…) + 1 − 2^{α_i}` odd. It is kept for readability.
(e) follows from (c). (f): after the final gap,
`x_j = (3^{β_k}y_k − 1)/2^{α_k}`, so `z_j = x_j + 1` as stated. (g) is
Def. 1.1 rewritten with `z_j ≥ z_0 = n + 1`, multiplied by `2^{α_k}`. ∎

*Boundary cases (all tested).* `α_0 = 0` (window starts with a run);
`α_k = 0` with even `y_k` (e.g. `(n,j) = (7,2)`: `z_0 = 8`, `β_1 = 2`,
`y_1 = 2`); `k = 1`; windows ending at the first step of a run.

*Status.* Each ingredient is classical. The recurrence (b) appears, for
cycles and orbit segments, in the literature listed in the audit (Hercher;
De Jesús; many preprints). The precise "if and only if" with boundary
conditions is a bookkeeping statement. **KNOWN in substance; stated and
tested here because Phase 4 depends on it.**

## 2. Congruences carry no information beyond the parity-vector bijection (Theorem L2)

**Theorem 2.1 (L2; (a)–(c) PROVEN, elementary; (d) PROVEN given the Phase 2
start bound, which rests on R–T Thm 2.4 and Lemma B.1; KNOWN in substance).** Let `v` be a
word of length `j` with `q` ones. Put `c_v = R(v)·2^{−j} mod 3^q`.

- (a) Every `n ≥ 1` with word `v` has `x_j ≡ c_v (mod 3^q)`.
- (b) Conversely, for every integer `m ≥ 1` with `m ≡ c_v (mod 3^q)`, there
  is exactly one `n ≥ 1` with word `v` and `x_j = m`, namely
  `n = (2^j m − R(v))/3^q`.
- (c) Let `n_0 ∈ [1, 2^j]` be the canonical realizer (`n_0 ≡ −R(v)3^{−q}`
  mod `2^j`). The realizers of `v` are exactly `n_0 + 2^j t`, `t ≥ 0`, and
  their realizer vectors are exactly

      y_i(t) = y_i(0) + t · 3^{Q_i} 2^{J_i}      (1 ≤ i ≤ k, t ≥ 0).

- (d) If `(n, j)` is paradoxical then `t = 0`: every realizer `y_i` is the
  least member `y_i(0)` of its progression.

*Proof.*
- (a) Reduce `2^j x_j = 3^q n + R(v)` modulo `3^q`. Then `2` is invertible
  modulo `3^q`.
- (b) Induction on `j`. For `j = 0` take `n = m`. Write `v = v'e` with last
  bit `e`, and `q'` the number of ones in `v'`.
  - **`e = 0`.** Then `q = q'`, `R(v) = R(v')` and `c_{v'} = 2c_v`. Put
    `m' = 2m ≥ 1`. It is even and `T(m') = m`, and `m' ≡ 2c_v = c_{v'}`.
  - **`e = 1`.** Then `q = q'+1` and `R(v) = 3R(v') + 2^{j−1}`. Modulo 3,
    `c_v ≡ 2^{j−1}2^{−j} = 2^{−1} ≡ 2`, so `m ≡ 2 (mod 3)` and
    `m' = (2m − 1)/3` is an integer. It is odd, because `2m − 1` is odd, and
    `m' ≥ 1`, because `m ≥ 2`. And `T(m') = m`.
    Moreover `3m' = 2m − 1 ≡ 2c_v − 1 = 3R(v')2^{−(j−1)} (mod 3^q)`.
    Dividing by 3 gives `m' ≡ c_{v'} (mod 3^{q'})`.
  - By induction there is `n` with word `v'` and `T^{j−1}(n) = m'`. Since
    `m'` has parity `e` and `T(m') = m`, `n` has word `v` and `x_j = m`.
  - Uniqueness follows from `n = (2^j m − R(v))/3^q`.
- (c) The bijection `n mod 2^j ↔ v` (Terras/Everett; Phase 2) shows that the
  realizers are `n_0 + 2^j t`. By induction on `s ≤ j`, if `n' = n + 2^j t`
  then `x_s(n') = x_s(n) + 3^{q_s}2^{j−s} t`, where `q_s` is the number of
  ones among the first `s` bits: the increment is even for `s < j`, so both
  have the same parity, and `T` maps the increment `3^a 2^b t` (with `b ≥ 1`)
  to `3^{a+e} 2^{b−1} t`. With `s = s_i` and division by `2^{β_i}`:
  `y_i(n') = y_i(n) + 3^{Q_i} 2^{j − s_i − β_i} t`.
- (d) Every paradoxical start satisfies `n < 2^j` (Phase 2 start bound,
  PROVEN given R–T Thm 2.4 and Lemma B.1). So `n = n_0` and `t = 0`.
- Addendum (from review): `y_i(0) ≤ 3^{Q_i}2^{J_i}`, so `y_i(0)` is the
  least positive member of its class. At `t = −1` the start is
  `n_0 − 2^j ≤ 0`. The affine identity holds for all integers, and `T` maps
  nonpositive integers to nonpositive integers, so `z_{s_i} ≤ 1` and
  `y_i(−1) ≤ 0`. ∎

**Corollary 2.2 (the run congruences, iterated).**
- From (b) of Theorem 1.1: `y_{i+1} ≡ (2^{α_i} − 1)·2^{−(α_i+β_{i+1})}` (mod
  `3^{β_i}`).
- From Theorem 2.1(c): `y_{i+1}` is fixed modulo `3^{Q_{i+1}}` by the
  prefix up to its start together with its length `β_{i+1}` (divide
  the shifted start by `2^{β_{i+1}}`), and `y_i` is fixed modulo
  `2^{J_i}` by the subsequent steps and its own length.
- All these congruences hold along the common progression of Theorem 2.1(c).
  The exact recursion gives a common parameter for all coordinates; imposing
  only the individual congruences modulo `3^{β_i}` does not enforce it.

**Corollary 2.3 (PROVEN).** Every parity word is realized by infinitely many
positive integers. Consequently any congruences necessary for **ordinary
realization**, even imposed jointly, admit at least one realizer for every
word. This leaves open restrictions specific to paradoxical realizers.

For paradoxical words the Phase 2 near-cycle criterion includes the size
inequality `2^j d(v) ≤ R(v) − 3D` in the contracting regime. The Phase 2
start bound gives `n = n_0 < 2^{0.37j+O(log j)}` using Rhin. In all 593
known cases `x_j < 0.107·3^q`, so those endpoints are the least positive
members of their classes. This finite observation motivates studying
simultaneously small residues of the same word.

## 3. Per-run linear forms and realizer floors (L3)

Fix an internal transition `i → i+1`. Write `α = α_i`, `β = β_i`,
`β' = β_{i+1}`, `y = y_i` (odd), `y' = y_{i+1}`, and put

    Γ_i = (α + β') ln 2 + ln y' − β ln 3 − ln y.

**Lemma 3.1 (PROVEN, elementary).**
- (a) `e^{Γ_i} = 1 + (2^α − 1)/(3^β y) = (1 − (2^α − 1)/(2^{α+β'} y'))^{−1}`.
- (b) `0 < Γ_i < (2^α − 1)/(3^β y)` and `0 < Γ_i < 2^{1−β'}/y'`.
- (c) **2-adic:** `v2(3^β y − (1 − 2^α)) = α + β' + v2(y')`. This equals
  `α + β'` when `y'` is odd, i.e. unless `i+1 = k` and `α_k = 0`.
- (d) **3-adic:** `v3(2^{α+β'} y' − (2^α − 1)) = β + v3(y) ≥ β`.
- (e) **Floors.** `y' ≡ f_3(α,β,β') (mod 3^β)`, where `f_3` is the least
  positive member of the class in Corollary 2.2, so `y' ≥ f_3`. Likewise
  `y ≡ f_2 (mod 2^{α+β'+1})`, with `f_2` the least positive member of the
  class making `y'` odd (`mod 2^{α+β'}` in the boundary case), so `y ≥ f_2`.

*Proof.*
- (a) Divide (b) of Theorem 1.1 by `3^β y`, respectively by
  `2^{α+β'} y'`.
- (b) Use `ln(1+u) < u` for the first bound. For the second, set
  `u = (2^α−1)/(2^{α+β'}y') < 2^{−β'}/y' ≤ 1/2`, and use `−ln(1−u) ≤ 2u` for
  `0 < u ≤ 1/2`.
- (c), (d): read off Theorem 1.1(b).
- (e): Corollary 2.2, and Theorem 1.1(b) read modulo `2^{α+β'+1}`. ∎

`linear_form_holds`, `floor2` and `floor3` implement these with exact
integers. The tests compare the floors with brute-force search, and check
(a)–(e) on every transition of the 593 known sequences and of 3000 windows of
length 40.

**Proposition 3.2 (CONDITIONAL on Matveev 2000, Thm 2.1, rational case).**
For every internal transition,

    β_{i+1} < 1 + 1.73·10^{13} · (1 + ln B) · A_i · A_{i+1},
    B = max(α_i + β_{i+1}, β_i),   A_r = max(ln y_r, 0.16).

*Proof.* Apply the real case of Bugeaud–Mignotte–Siksek, Theorem 9.4
(their explicit form of Matveev), to the product minus one
`Λ = 3^β y · 2^{−(α+β′)} (y′)^{−1} − 1`. The rational bases are positive,
the field degree is `D = 1`, and the absolute exponents are at most `B`.
For each positive integer base `u`, its logarithmic height is `ln u` and
we may take `A(u) = max(ln u, 0.16)`. The recurrence gives

    0 < |Λ| = (2^α − 1)/(2^{α+β′} y′) < 2^{−β′}.

Thus `Λ ≠ 0` as required. The theorem gives
`ln|Λ| > −1.4·30^7·4^{4.5}(1+ln B)(ln 2)(ln 3)A_i A_{i+1}`.
After division by `ln 2` the constant
`1.4·30^7·4^{4.5}·ln 3 < 1.73·10^{13}` gives the stated result, even
without the additive 1. If a base `y` or `y′` equals 1, omit it. At each
omission the constant decreases by more than the removed factor 0.16:
`30^{r+2}(r−1)^{4.5} < 0.16·30^{r+3}r^{4.5}` for `r=3,4`. ∎

Lemma 3.1(d) suggests an analogous application of a 3-adic logarithm
estimate. No explicit specialization of Yu's theorem is used below.
See the literature audit for related one-sided work.

**Remark 3.3 (vacuity).** In Proposition 3.2 the right side exceeds
`1.73·10^{13}·0.0256 > 4·10^{11}`. Since `β_{i+1} ≤ j`, the bound says
nothing for any window with `j ≤ 4·10^{11}`. Every known paradoxical word
has `j ≤ 92`.

**Proposition 3.4 (the log term cannot be removed; PROVEN by explicit
families).**
- (a) **2-adic.** For each `m ≥ 3`, let `β(m)` be the least `β ≥ 1` with
  `5·3^β ≡ −1 (mod 2^{m+1})`. It exists because `−1/5 ≡ 3 (mod 8)` lies in
  the subgroup generated by 3. The transition starting at `y = 5` with this
  `β` has `α = 1` (since `5·3^β − 1 ≡ −2`) and `β' = v2(5·3^β + 1) − 1 ≥ m`.
  So `β' − log2 y ≥ m − 2.33` is unbounded. In the computed range
  `m ≤ 21`, `β' − log2 β ≤ 5.5` (table in the report).
- (b) **3-adic.** For each `β ≥ 1`, put `β' = 2·3^{β−1} − 1`,
  `y = (2^{β'+1} − 1)/3^β` and `y' = 1`. This is an internal transition with
  `α = 1`: `y` is an odd integer because `ord_{3^β}(2) = 2·3^{β−1}`. Here
  `θβ − log2 y' = θβ` is unbounded, while `θβ ≤ θ(log3 β' + 1)`.

In (a) the least exponent is at most the order of 3 modulo `2^{m+1}`, hence
`β ≤ 2^m`. The gap `β′−log2 y ≥ m−log2 5 ≥ log2 β−log2 5` occurs
for unbounded `β` (each fixed `5·3^β+1` has finite valuation).
So any "storage" inequality of the form `β_{i+1} ≤ log2 y_i + C` or
`θβ_i ≤ log2 y_{i+1} + C` is **false** in general. A logarithmic term in
`β` is necessary.

## 4. The storage hypotheses

**Conjecture S2(ε) (2-adic storage).** Every internal transition of a window
of length `j` satisfies `β_{i+1} ≤ log2 y_i + ε(j)`, with `ε(j) = C·log2 j`
for an absolute constant `C`.

**Conjecture S3(ε) (3-adic storage).** Every internal transition satisfies
`θβ_i ≤ log2 y_{i+1} + ε(j)`.

*Heuristic.* Over `β ≤ B` and odd `y ≤ Y`, the congruence
`3^β y ≡ 1 − 2^α (mod 2^{M})` has about `BY/2^{M}` solutions. So the largest
valuation is about `log2(BY)` up to `O(log log)`. The same count applies
3-adically. Proposition 3.4 shows the log term is needed.

**Lemma 4.1 (S3 ⇒ S2; PROVEN).** If a transition satisfies
`θβ_i ≤ log2 y_{i+1} + ε`, then it satisfies `β_{i+1} ≤ log2 y_i + ε`.

*Proof.* `z_{s_{i+1}} ≤ z_{s_i+β_i} = 3^{β_i}y_i` (zeros do not increase
`z`). So `β_{i+1} + log2 y_{i+1} ≤ θβ_i + log2 y_i`. Substituting
`log2 y_{i+1} ≥ θβ_i − ε` gives the claim. ∎

**Evidence (COMPUTATIONALLY VERIFIED, finite sample).** Counts and witness integers are exact. E2 ranks candidate defects by floating-point logarithms. Its orbit scan omits a transition when the next run extends beyond the window end.
`results/phase4/e2_storage_maxima.json`:

| sample | transitions | max `β'−log2 y` | max `β'−log2 y−log2 β` | max `θβ−log2 y'` | max `θβ−log2 y'−log2(α+β')` |
|---|---|---|---|---|---|
| 593 known paradoxical | 7,702 | 2.19 | 1.19 | 6.34 | 2.76 |
| complete runs in windows `n < 10^6`, `j = 200` | 77,139,794 | 6.00 | 2.42 | 10.00 | 6.68 |

E3 (`e3_min_floor3.csv`): for every `β ≤ 40`, `α ≤ 20` and
`β' ≤ bitlength(3^β)+1`, the 3-adic floor satisfies `f_3 ≥ 3^β·2^{−14.42}`.
So in the size-extremal regime, a run of length `β ≤ 40` forces the next
realizer to carry at least `θβ − 14.42` bits. The 40 integer minima satisfy `2^721 f_3^50 ≥ 3^{50β}`, which certifies the rounded bound.

## 5. What storage would buy, and that it buys no more (L4)

### 5.1 Two-step chain lemma

Let `[t, t')` be aligned (Phase 3 §0), with `r` runs `τ_1 < … < τ_r`,
lengths `β_i` and realizers `y_i`. Put `ℓ_i = log2 y_i`,
`L_i = log2 z_{τ_i} = β_i + ℓ_i`, and fix `ε ≥ 0`.

**Lemma 5.1 (PROVEN, elementary).**
- (i) `L_1 ≤ log2 z_t`;
- (ii) `L_{i+1} ≤ θβ_i + ℓ_i` for `1 ≤ i < r`;
- (iii) `log2 z_{t'} ≤ θβ_r + ℓ_r` if `r ≥ 1`.

*Proof.* Zeros do not increase `z`, and `z_{τ_i+β_i} = 3^{β_i}y_i`. ∎

**Lemma 5.2 (two-step growth; PROVEN given S2 on the transitions in
`[t,t')`).** Assume `β_{i+1} ≤ ℓ_i + ε` for `1 ≤ i < r`. Put
`M_i = L_i + ε`. Then `M_{i+1} ≤ θM_i` and `M_{i+2} ≤ θM_i`. Hence
`M_i ≤ θ^{⌈(i−1)/2⌉} M_1`, and

    β_1 + … + β_r ≤ H_r · (log2 z_t + ε),     H_r = Σ_{i=1}^{r} θ^{⌈(i−1)/2⌉},
    log2 z_{t'} + ε ≤ θ^{1+⌈(r−1)/2⌉} (log2 z_t + ε)   (r ≥ 1).

*Proof.*
- `M_{i+1} ≤ θβ_i + ℓ_i + ε ≤ θ(β_i + ℓ_i + ε)`, because `θ ≥ 1` and
  `ℓ_i, ε ≥ 0`.
- For two steps, by (ii) twice and S2:
  `L_{i+2} ≤ θβ_{i+1} + ℓ_{i+1} = L_{i+1} + (θ−1)β_{i+1}
  ≤ (θβ_i + ℓ_i) + (θ−1)(ℓ_i + ε) = θL_i + (θ−1)ε`.
  Adding `ε` gives `M_{i+2} ≤ θM_i`.
- Induction gives the power of `θ`. Then `β_i ≤ L_i ≤ M_i`, and summing
  with (i) gives the bound on ones.
- For the endpoint, (iii) gives `log2 z_{t'} + ε ≤ θL_r + ε ≤ θM_r`. ∎

Bounds: `⌈(m−1)/2⌉ ≤ m/2` and
`H_r ≤ 1 + 2θ(θ^{⌈(r−1)/2⌉} − 1)/(θ−1) < (2θ/(θ−1))·θ^{r/2}`.

### 5.2 Conditional run bound for paradoxical windows

**Theorem 5.3 (PROVEN implication: S2 ⇒ bound; S2 itself CONJECTURED).** Let
`(n, j)` be paradoxical with `k` runs, `D = 2^j − 3^q` and
`Z* = ⌈(k+1)2^j/D⌉`. Suppose that, for some `ε ≥ 0`, every internal
transition of the window satisfies `β_{i+1} ≤ log2 y_i + ε`. Then

    q  <  W · θ^{k/2} · (log2 Z* + ε),     W = (2θ² + 2θ)/(θ − 1) < 14.01.

*Proof.* Take the small time `s`, with `z_s ≤ Z*`, and the split
`k = k_1 + k_2` of Phase 3 Prop. 3.1. Both `[0,s)` and `[s,j)` are aligned,
and their transitions are internal transitions of the window.
- **After `s`.** Lemma 5.2 on `[s,j)` gives
  `q_2 ≤ H_{k_2}(log2 Z* + ε)` and
  `log2 z_j + ε ≤ θ^{1+⌈(k_2−1)/2⌉}(log2 Z* + ε)`. If `k_2 = 0`, then
  `z_j ≤ z_s` directly.
- **Paradox.** `z_0 ≤ z_j`.
- **Before `s`.** Lemma 5.2 on `[0,s)` gives
  `q_1 ≤ H_{k_1}(log2 z_0 + ε) ≤ H_{k_1}θ^{1+⌈(k_2−1)/2⌉}(log2 Z* + ε)`.
- **Sum.** With `A = log2 Z* + ε`, `H_r < (2θ/(θ−1))θ^{r/2}` (strict for
  `r ≥ 1`, and `H_0 = 0`) and `⌈(k_2−1)/2⌉ ≤ k_2/2`:
  `q < (2θ/(θ−1))[θ^{k_1/2}·θ^{1+k_2/2} + θ^{k_2/2}]·A
  ≤ (2θ/(θ−1))(θ + 1)·θ^{k/2}·A`. ∎

**Corollary 5.4 (CONDITIONAL on S2 with `ε = C log2 j`, and on Rhin).**
- Write `Λ = j ln 2 − q ln 3 > 0`. For `j ≥ 2`, Rhin as quoted in
  R–T Prop. 6.3 applies with height `max(j,q) = j`. Then `2^j/D = 1/(1 − e^{−Λ}) < 1/Λ + 1`, and Rhin gives `Λ ≥ j^{−13.3}`. So
  `2^j/D < j^{13.3} + 1`, hence `Z* ≤ (k+1)(j^{13.3}+1) + 1 ≤ 4j^{14.3}` for
  `j ≥ 3` (using `k + 1 ≤ j`), and `log2 Z* ≤ 14.3 log2 j + 2`. (An earlier
  draft wrote `2^j/D < 1/Λ`. That is false, since `Λ > D/2^j`; corrected
  after review.)
- Also `q > (j ln 2 − (k+1))/ln 3` (Phase 3 Prop. 3.1(a)).
- If `k+1 ≥ j ln 2/2`, the desired logarithmic lower bound holds for
  all sufficiently large `j`. Otherwise `q > j ln 2/(2 ln 3)`, so
  Theorem 5.3 gives `θ^{k/2} ≫_C j/log2 j`. Taking logarithms gives

      k  ≥  2 log_θ j − 2 log_θ log2 j − O_C(1).

This doubles the leading coefficient of Phase 3's P3.4
(`k > log_θ j − log_θ log2 j − 9.45`, unconditional given Rhin). It is
still logarithmic.

### 5.3 Barriers

Call a sequence `(β_i, ℓ_i)` with real `ℓ_i ≥ 0` a **relaxed chain** if it
satisfies Lemma 5.1(ii), i.e. `β_{i+1} + ℓ_{i+1} ≤ θβ_i + ℓ_i`. Here the run lengths are allowed to be real. These are the
only size facts that the forward chains of Phase 3 and of §5.1 use.

**Proposition 5.5 (storage barrier; PROVEN).** Fix `b > 0`. The chain
`β_i = b θ^{i/2}`, `ℓ_i = b θ^{(i+1)/2}` satisfies, with equality:
- Lemma 5.1(ii);
- S2 with `ε = 0` (`β_{i+1} = ℓ_i`);
- S3 with `ε = 0` (`θβ_i = ℓ_{i+1}`).

Its ones grow like `θ^{k/2}`. **Hence no argument whose only inputs are the
size facts of Lemma 5.1 together with S2 and S3 (with any `ε ≥ 0`) can prove
more than `k ≥ (2 + o(1)) log_θ q`.** Theorem 5.3 is sharp for these inputs.

*Exact integer witness* (`storage_chain`, E4):
`b_{i+1} = l_i`, `l_{i+1} = ⌊log2(3^{b_i}2^{l_i})⌋ − b_{i+1}`. It satisfies
size, S2 (`ε = 0`) and S3 (`ε = 1`) in exact integer arithmetic. From
`L_1 = 20` (`b_1 = l_1 = 10`), after 24 runs it has `q = 7,652` ones, where
the size-only chain from `β_1 = 20` has `q = 2,071,751`
(`results/phase4/e4_relaxed_chains.csv`).

**Proposition 5.6 (fixed-coefficient barrier for relaxed chains; PROVEN).** Let `K > 0`. The chain
`β_i = bρ^i`, `ℓ_i = γβ_i` with `γ = θ/K` and `ρ = (θ+γ)/(1+γ)` satisfies:
- Lemma 5.1(ii), with equality;
- the 2-adic Baker-shape constraint `β_{i+1} ≤ K·ℓ_i`;
- the 3-adic Baker-shape constraint `β_i ≤ K·ℓ_{i+1}`.

Moreover `ρ = θ(K+1)/(K+θ) = θ(1 − (θ−1)/(K+θ))`.

*Relation to Proposition 3.2.* `A_y ≥ ln 2·ℓ_i` and `A_{y'} ≥ 0.16`. So
every chain with `β_{i+1} ≤ Kℓ_i` and
`K = 0.16·ln 2·1.73·10^{13} ≈ 1.9·10^{12}` satisfies the numerical
inequality of Proposition 3.2 when its height expressions are evaluated at
`y=2^{ℓ_i}, y′=2^{ℓ_{i+1}}` and `B ≥ 1`. The reverse constraint in the
proposition is an explicitly assumed Baker-shaped inequality; the choice
of this same `K` for it is independent of Yu's theorem.

**What this proves.** Normalize both real chains to the same initial run
length. Put `δ = (θ−1)/(K+θ)`, so `ρ/θ = 1−δ`. We have `0 < δ < 3.1·10^{−13}`
(using `1.5849 < θ < 1.5850` and `0.6931 < ln 2 < 0.6932`).
For `k ≤ 10^{12}`, every run length in the witness is at least
`exp(−0.4)` times its counterpart growing at rate `θ`, since
`ln(1−δ) ≥ −δ/(1−δ)`. The same bound holds for the sum of the run lengths.
For fixed `K`, `q ≍ ρ^k`. Relative to `1/ln θ`, the coefficient
`1/ln ρ` exceeds it by a fraction `−ln(1−δ)/ln ρ < 6.7·10^{−13}`
(using `δ < 3.05·10^{−13}` from the same enclosures and `ln ρ > 0.46`).
These limits concern the two displayed constraints and size.

**Remark (not proved here).** Letting `K_i = K(1 + ln B_i)` grow along the
chain, as Matveev's `(1 + ln B)` factor allows, should give `ρ_i → θ` and
`k = log_θ q + O(log log q)`, i.e. coefficient exactly 1. Checking the 3-adic
constraint for a varying `K_i` needs care. This is a proof sketch only,
suggested by the reviewer.

*Proof.*
- Size: `(1+γ)β_{i+1} = (θ+γ)β_i` is the equality case.
- 2-adic: `β_{i+1} = ρβ_i ≤ θβ_i = Kγβ_i = Kℓ_i`.
- 3-adic: `β_i ≤ Kγρβ_i = Kℓ_{i+1}` iff `θρ ≥ 1`, which is true.
- The formula for `ρ` is algebra. ∎

**Remark 5.7 (scope of the barriers).** The barriers concern inference from
the stated inequalities. They do not assert that integer orbits realizing
these chains exist. Whether actual orbits can follow near-geometric run
growth from a small value is exactly the open, Collatz-type question.
- Corollary 2.3 shows ordinary realization congruences admit every word.
- Propositions 5.5–5.6 show it cannot be settled by the inequalities of
  Lemma 5.1 paired with S2/S3 (5.5) or with the two fixed-coefficient
  inequalities (5.6), respectively.
- The barriers do **not** cover the exact recurrence of Theorem 1.1(b). That
  is an exact characterization, and with size it reproduces Phase 2's exact
  criterion. Nor do they cover the realizer floors of Lemma 3.1(e): the
  barrier chains are not checked against them.
- The integer witness of Proposition 5.5 uses integer exponents, i.e.
  `y_i = 2^{l_i}`. These are not odd realizers. It witnesses consistency of
  the inequalities, not an orbit.

## 6. Status summary

| # | Statement | Label |
|---|---|---|
| 1.1 | exact model, iff, boundary cases | PROVEN; KNOWN in substance |
| 2.1 | congruence completeness; realizer progression; `t = 0` on paradoxes | PROVEN; KNOWN in substance (parity-vector bijection, 3-adic backward class) |
| 2.3 | congruences alone exclude no word | PROVEN (answers Question A negatively) |
| 3.1 | per-run linear form, valuations, floors | PROVEN, elementary |
| 3.2 | `β_{i+1} < 1 + 1.73·10^{13}(1+ln B)A_iA_{i+1}` | CONDITIONAL on Matveev; vacuous for `j ≤ 4·10^{11}` |
| 3.4 | naive storage fails; log term necessary | PROVEN (explicit families) |
| 4.1 | S3 ⇒ S2 | PROVEN |
| S2, S3 | storage with `ε = C log j` | CONJECTURED (E2 gives finite numerical evidence) |
| 5.3/5.4 | S2 ⇒ `k ≥ 2 log_θ j − 2 log_θ log2 j − O(1)` | PROVEN implication; CONDITIONAL on S2 (+ Rhin) |
| 5.5 | storage barrier: from size + S2 + S3 alone, nothing beyond factor 2 | PROVEN (for those inputs) |
| 5.6 | Baker barrier: no visible gain for `k ≤ 10^{12}`; asymptotic coefficient gain `< 6.7·10^{−13}` | PROVEN (for those inputs); coefficient exactly 1 only sketched |
