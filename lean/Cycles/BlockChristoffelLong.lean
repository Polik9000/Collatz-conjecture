import Cycles.NoHX33

/-!
# Block-Christoffel words with long blocks (T0036)

`C` is a rotated mechanical word of length `m` (`BlockChristoffelCore`), `φ(a) = X`, `φ(b) = Y`
with `1 ≤ |X|, |Y| ≤ λ`, and the parity word of a cycle of `T` is `φ(C)`; `k = |φ(C)|`, `x` is
the number of odd steps and `Λ = k log 2 − x log 3 > 0`.

**Theorem (`thm_long`, no hypothesis).** For `m ≥ 3`: `x log 2 + log (3Λ) ≤ 2λ log 2 + log x`.

Proof.
1. *A repeated factor of length `m − 2`* (Lemma R of T0033, here by counting): the factor of `C`
   of length `M + 1` at block `j` is a function of `inv M j ∈ [base M, base M + M + 1]`, so for
   `M + 1 = m − 2` two of the `m` block starts `j ≠ j'` carry the same factor. Its image under `φ`
   is a parity factor of length `k − |B| − |B'| ≥ k − 2λ` read from both block starts.
2. *Terras*: the two block-start values are congruent mod `2^{k−2λ}` and distinct, so one of them
   is at least `2^{k−2λ}` (`blocks_long`).
3. *Every value is at most `X_min · 2^{k−x}`* (`le_min_two_pow`, from `Cyc.walk`).
4. *Lemma M*: `3 X_min Λ ≤ x`.

Combining: `2^{k−2λ} ≤ X_min 2^{k−x}`, i.e. `x − 2λ ≤ log₂ X_min ≤ log₂ (x/(3Λ))`.

With `log Λ ≥ −163 log 2 − x/2^80` (T0022's Farey segments for `x < 10^36`, Marshall's
`EffMeasure` beyond) this excludes every `φ(C)` with `2λ + log₂ x + 163 < x` (up to `x/2^80`):
* `no_long_block_christoffel_cycle_33`: no hypothesis at all (`hX33`, `x ≥ 190 537`), `λ ≤ 95 000`;
* `no_long_block_christoffel_cycle`: with Bařina's `hX` (`x ≥ 6 586 818 670`), `λ ≤ 3 · 10⁹`.
T0028 (`no_block_christoffel_cycle`) had `λ ≤ 10⁴` under `hX`.

`d = 1` enters through `T` (Terras), Lemma M (`3 X_min Λ ≤ d x` in general) and `hX33`.
-/

namespace Cycles.BlockChristoffel

open Collatz Cycles.Repeats Finset

variable {A m r lx ly : ℕ}

/-- **A long repeated factor.** For `m ≥ 3` some block-start value is at least `2^{k − 2λ}`. -/
theorem blocks_long {x₀ lam : ℕ} {wX wY : ℕ → ℕ} (hm3 : 3 ≤ m) (hlx : 1 ≤ lx)
    (hly : 1 ≤ ly) (hlamx : lx ≤ lam) (hlamy : ly ≤ lam) (hc : Cyc x₀ (P A m r lx ly m))
    (hw : IsWord A m r lx ly x₀ wX wY) :
    ∃ j < m, 2 ^ (P A m r lx ly m - 2 * lam) ≤ T^[P A m r lx ly j] x₀ := by
  have hm : 0 < m := by omega
  by_contra hcon
  push Not at hcon
  have hmono := P_strictMono (A := A) (m := m) (r := r) hlx hly
  have key : ∀ i, P A m r lx ly (i + 1 + 1) =
      P A m r lx ly i + blen A m r lx ly i + blen A m r lx ly (i + 1) := fun i => rfl
  have hinj : Set.InjOn (fun j => inv A m r (m - 3) j - base A m (m - 3)) (range m : Set ℕ) := by
    intro j hj j' hj' he
    simp only [coe_range, Set.mem_Iio] at hj hj'
    simp only at he
    have h1 := base_le_inv (r := r) (A := A) (m := m) (m - 3) j
    have h2 := base_le_inv (r := r) (A := A) (m := m) (m - 3) j'
    have hinv : inv A m r (m - 3) j = inv A m r (m - 3) j' := by omega
    obtain ⟨_, hpar⟩ := factor_agree hm hc hw j j' (m - 3 + 1) (inv_eq hm hinv)
    -- the agreeing parity segment has length at least `k − 2λ`
    have hlong : P A m r lx ly j + (P A m r lx ly m - 2 * lam) ≤
        P A m r lx ly (j + (m - 3 + 1)) := by
      have e1 : P A m r lx ly (j + m) = P A m r lx ly j + P A m r lx ly m := P_add_m hm j
      have e2 := key (j + (m - 3 + 1))
      rw [show j + (m - 3 + 1) + 1 + 1 = j + m by omega] at e2
      have b1 := blen_le (A := A) (m := m) (r := r) hlamx hlamy (j + (m - 3 + 1))
      have b2 := blen_le (A := A) (m := m) (r := r) hlamx hlamy (j + (m - 3 + 1) + 1)
      have hmon : P A m r lx ly j ≤ P A m r lx ly (j + (m - 3 + 1)) := hmono.monotone (by omega)
      omega
    have hdiv : (2 : ℤ) ^ (P A m r lx ly m - 2 * lam) ∣
        ((T^[P A m r lx ly j] x₀ : ℕ) : ℤ) - (T^[P A m r lx ly j'] x₀ : ℕ) := by
      apply terras
      intro t ht
      rw [← par_add, ← par_add]
      exact hpar t (by omega)
    have heq : T^[P A m r lx ly j] x₀ = T^[P A m r lx ly j'] x₀ := by
      have a1 := hcon j hj
      have a2 := hcon j' hj'
      exact eq_of_dvd_of_close (lo := 0) (hi := 2 ^ (P A m r lx ly m - 2 * lam) - 1)
        (Nat.zero_le _) (by omega) (Nat.zero_le _) (by omega) (by omega) hdiv
    have hPj : P A m r lx ly j < P A m r lx ly m := hmono hj
    have hPj' : P A m r lx ly j' < P A m r lx ly m := hmono hj'
    exact hmono.injective (hc.inj _ _ hPj hPj' heq)
  have hmaps : ∀ j ∈ range m,
      (fun j => inv A m r (m - 3) j - base A m (m - 3)) j ∈ range (m - 3 + 2) := by
    intro j _
    simp only [mem_range]
    have := inv_le (r := r) (A := A) hm (m - 3) j
    omega
  have := card_le_card_of_injOn _ hmaps hinj
  simp only [card_range] at this
  omega

/-- **Every value of the cycle is at most `X_{i0} · 2^{k − x}`:** `X_j · 2^x ≤ X_{i0} · 2^k`. -/
theorem le_min_two_pow {x₀ k : ℕ} (hc : Cyc x₀ k) (i0 j : ℕ) :
    T^[j] x₀ * 2 ^ ones x₀ 0 k ≤ T^[i0] x₀ * 2 ^ k := by
  have hk := hc.pos
  rw [hc.iter_mod j, hc.iter_mod i0]
  have ha := Nat.mod_lt i0 hk
  have hb := Nat.mod_lt j hk
  rcases le_or_gt (i0 % k) (j % k) with h | h
  · have := hc.walk (i0 % k) (j % k - i0 % k) (by omega)
    rwa [show i0 % k + (j % k - i0 % k) = j % k by omega] at this
  · have := hc.walk (i0 % k) (j % k + k - i0 % k) (by omega)
    rwa [show i0 % k + (j % k + k - i0 % k) = j % k + k by omega, hc.iter_per] at this

/-- **Theorem (T0036), no hypothesis.** If the parity word of a cycle of `T` through `x₀ > 0` is
`φ(C)` with `m ≥ 3` blocks of length `1 ≤ |X|, |Y| ≤ λ`, then with `k = |φ(C)|`, `x` odd steps and
`Λ = k log 2 − x log 3`: `x log 2 + log (3Λ) ≤ 2λ log 2 + log x`. -/
theorem thm_long {x₀ lam : ℕ} {wX wY : ℕ → ℕ} (hm3 : 3 ≤ m) (hlx : 1 ≤ lx)
    (hly : 1 ≤ ly) (hlamx : lx ≤ lam) (hlamy : ly ≤ lam)
    (hc : Cyc x₀ (P A m r lx ly m)) (hw : IsWord A m r lx ly x₀ wX wY) (hx₀ : 0 < x₀) :
    (ones x₀ 0 (P A m r lx ly m) : ℝ) * Real.log 2 +
        Real.log (3 * ((P A m r lx ly m : ℝ) * Real.log 2 -
          (ones x₀ 0 (P A m r lx ly m) : ℝ) * Real.log 3)) ≤
      2 * lam * Real.log 2 + Real.log (ones x₀ 0 (P A m r lx ly m)) := by
  obtain ⟨j, -, hj⟩ := blocks_long hm3 hlx hly hlamx hlamy hc hw
  set k := P A m r lx ly m with hkdef
  set x := ones x₀ 0 k with hxdef
  set Λ := (k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3 with hΛdef
  have hΛ : 0 < Λ := lam_pos hc hx₀
  obtain ⟨i0, _, hmin⟩ := exists_min_image (range k) (fun i => T^[i] x₀)
    (nonempty_range_iff.mpr hc.pos.ne')
  set Xmin := T^[i0] x₀ with hXmindef
  have hminall : ∀ j, Xmin ≤ T^[j] x₀ := fun j => by
    rw [hc.iter_mod j]; exact hmin _ (mem_range.mpr (Nat.mod_lt _ hc.pos))
  have hXmin0 : 0 < Xmin := iter_pos hx₀ i0
  have hM := lemmaM_real hc hx₀ hXmin0 hminall
  have hup := le_min_two_pow hc i0 (P A m r lx ly j)
  have hN : 2 ^ (k - 2 * lam) * 2 ^ x ≤ Xmin * 2 ^ k :=
    le_trans (Nat.mul_le_mul_right _ hj) hup
  have hR : ((2 : ℝ) ^ (k - 2 * lam) * 2 ^ x) ≤ (Xmin : ℝ) * 2 ^ k := by exact_mod_cast hN
  have hl := Real.log_le_log (by positivity) hR
  rw [Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by exact_mod_cast hXmin0.ne') (by positivity),
    Real.log_pow, Real.log_pow, Real.log_pow] at hl
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hcast : ((k : ℝ) - 2 * lam) ≤ ((k - 2 * lam : ℕ) : ℝ) := by
    rcases le_or_gt (2 * lam) k with h | h
    · rw [Nat.cast_sub h]; push_cast; linarith
    · have : (k : ℝ) < 2 * lam := by exact_mod_cast h
      have : (0 : ℝ) ≤ ((k - 2 * lam : ℕ) : ℝ) := Nat.cast_nonneg _
      linarith
  have hcl := mul_le_mul_of_nonneg_right hcast hl2.le
  have hA1 : (x : ℝ) * Real.log 2 ≤ 2 * lam * Real.log 2 + Real.log Xmin := by
    nlinarith
  have hXR : (0 : ℝ) < Xmin := by exact_mod_cast hXmin0
  have h4 : Real.log Xmin + Real.log (3 * Λ) ≤ Real.log x := by
    rw [← Real.log_mul hXR.ne' (by positivity)]
    exact Real.log_le_log (by positivity) (by linarith)
  linarith

/-- **Repeated parity factors (general form, no hypothesis).** If the parity word of a cycle of `T`
(length `k`, `x` odd steps, `Λ = k log 2 − x log 3`) carries the same factor of length `L` at two
distinct positions, then `L log 2 + x log 2 + log (3Λ) ≤ k log 2 + log x`. -/
theorem repeat_parity_long {x₀ k p q L : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) (hp : p < k)
    (hq : q < k) (hpq : p ≠ q) (hag : ∀ t < L, par x₀ (p + t) = par x₀ (q + t)) :
    (L : ℝ) * Real.log 2 + (ones x₀ 0 k : ℝ) * Real.log 2 +
        Real.log (3 * ((k : ℝ) * Real.log 2 - (ones x₀ 0 k : ℝ) * Real.log 3)) ≤
      (k : ℝ) * Real.log 2 + Real.log (ones x₀ 0 k) := by
  set x := ones x₀ 0 k with hxdef
  set Λ := (k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3 with hΛdef
  have hΛ : 0 < Λ := lam_pos hc hx₀
  -- one of the two values is at least `2^L`
  have hbig : ∃ s, s < k ∧ 2 ^ L ≤ T^[s] x₀ := by
    by_contra hcon
    push Not at hcon
    have a1 := hcon p hp
    have a2 := hcon q hq
    have hdiv : (2 : ℤ) ^ L ∣ ((T^[p] x₀ : ℕ) : ℤ) - (T^[q] x₀ : ℕ) := by
      apply terras
      intro t ht
      rw [← par_add, ← par_add]
      exact hag t ht
    have heq : T^[p] x₀ = T^[q] x₀ :=
      eq_of_dvd_of_close (lo := 0) (hi := 2 ^ L - 1) (Nat.zero_le _) (by omega) (Nat.zero_le _)
        (by omega) (by omega) hdiv
    exact hpq (hc.inj p q hp hq heq)
  obtain ⟨s, -, hs⟩ := hbig
  obtain ⟨i0, _, hmin⟩ := exists_min_image (range k) (fun i => T^[i] x₀)
    (nonempty_range_iff.mpr hc.pos.ne')
  set Xmin := T^[i0] x₀ with hXmindef
  have hminall : ∀ j, Xmin ≤ T^[j] x₀ := fun j => by
    rw [hc.iter_mod j]; exact hmin _ (mem_range.mpr (Nat.mod_lt _ hc.pos))
  have hXmin0 : 0 < Xmin := iter_pos hx₀ i0
  have hM := lemmaM_real hc hx₀ hXmin0 hminall
  have hup := le_min_two_pow hc i0 s
  have hN : 2 ^ L * 2 ^ x ≤ Xmin * 2 ^ k := le_trans (Nat.mul_le_mul_right _ hs) hup
  have hR : ((2 : ℝ) ^ L * 2 ^ x) ≤ (Xmin : ℝ) * 2 ^ k := by exact_mod_cast hN
  have hl := Real.log_le_log (by positivity) hR
  rw [Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by exact_mod_cast hXmin0.ne') (by positivity),
    Real.log_pow, Real.log_pow, Real.log_pow] at hl
  have hXR : (0 : ℝ) < Xmin := by exact_mod_cast hXmin0
  have h4 : Real.log Xmin + Real.log (3 * Λ) ≤ Real.log x := by
    rw [← Real.log_mul hXR.ne' (by positivity)]
    exact Real.log_le_log (by positivity) (by linarith)
  linarith

/-- `log Λ ≥ −163 log 2 − x/2^80` for `Λ = k log 2 − x log 3 > 0`, `x ≥ 1` (T0022's Farey
segments below `10^36`, Marshall's `EffMeasure` above). -/
theorem log_lam_lower {k x : ℕ} (hx0 : 0 < x)
    (hΛ : 0 < (k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3) :
    -(163 * Real.log 2) - (x : ℝ) / 2 ^ 80 ≤
      Real.log ((k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3) := by
  have hx80 : (0 : ℝ) ≤ (x : ℝ) / 2 ^ 80 := by positivity
  have hl2pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  rcases Nat.lt_or_ge x (10 ^ 36) with h36 | h36
  · have hθ := chainT_sound RunsOne.segs 1 chainT_ok k x (by omega) h36 hΛ
    have hθ0 : (0 : ℝ) < ((thetaB : ℚ) : ℝ) := by unfold thetaB; push_cast; positivity
    have := Real.log_le_log hθ0 hθ
    have e : Real.log ((thetaB : ℚ) : ℝ) = -(163 * Real.log 2) := by
      unfold thetaB; push_cast
      rw [one_div, Real.log_inv, Real.log_pow]; push_cast; ring
    linarith
  · have hE := (effMeasure_of_100 Gelfond.effMeasure100) k x h36
    rw [abs_of_pos hΛ] at hE
    have := Real.log_lt_log (Real.exp_pos _) hE
    rw [Real.log_exp] at this
    linarith

/-- `log x ≤ x / 2^e + e log 2 − 1`. -/
theorem log_le_lin {x : ℝ} (hx : 0 < x) (e : ℕ) :
    Real.log x ≤ x / 2 ^ e + e * Real.log 2 - 1 := by
  have h3 := Real.log_le_sub_one_of_pos (show (0 : ℝ) < x / 2 ^ e by positivity)
  rw [Real.log_div hx.ne' (by positivity), Real.log_pow] at h3
  linarith

/-- **Scale-free form, no hypothesis at all.** No cycle of `T` has parity word `φ(C)` with blocks
of length `≤ λ` when `2λ + ⌊log₂ x⌋ + ⌊x/2^79⌋ + 200 ≤ x` (`x` = number of odd steps; for a
nontrivial cycle `x/k ∈ (0.6309, log 2 / log 3)` by Lemma M and `hX33`; not used here).
So blocks shorter than about `x/2 ≈ 0.315 k` are excluded, with no minimum bound. -/
theorem no_short_block_christoffel_cycle {A m r lx ly x₀ lam : ℕ} {wX wY : ℕ → ℕ}
    (hlx : 1 ≤ lx) (hly : 1 ≤ ly) (hlamx : lx ≤ lam) (hlamy : ly ≤ lam)
    (hc : Cyc x₀ (P A m r lx ly m)) (hw : IsWord A m r lx ly x₀ wX wY) (hx₀ : 0 < x₀)
    (hsmall : 2 * lam + Nat.log 2 (ones x₀ 0 (P A m r lx ly m)) +
      ones x₀ 0 (P A m r lx ly m) / 2 ^ 79 + 200 ≤ ones x₀ 0 (P A m r lx ly m)) : False := by
  set k := P A m r lx ly m with hkdef
  set x := ones x₀ 0 k with hxdef
  have hxk : x ≤ k := ones_le _ _ _
  rcases Nat.lt_or_ge m 3 with hm2 | hm3
  · have hkm : k ≤ m * lam := P_le (A := A) (r := r) hlamx hlamy m
    have : m * lam ≤ 2 * lam := Nat.mul_le_mul_right _ (by omega)
    omega
  have hΛ := lam_pos hc hx₀
  set Λ := (k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3 with hΛdef
  have hx0 : 0 < x := by omega
  have hT := thm_long hm3 hlx hly hlamx hlamy hc hw hx₀
  rw [← hkdef, ← hxdef, ← hΛdef] at hT
  have hlogΛ := log_lam_lower (k := k) hx0 hΛ
  rw [← hΛdef] at hlogΛ
  have hl3 : Real.log (3 * Λ) = Real.log 3 + Real.log Λ := Real.log_mul (by norm_num) hΛ.ne'
  rw [hl3] at hT
  have hlog3 : 0 ≤ Real.log 3 := Real.log_nonneg (by norm_num)
  have hl2 := Real.log_two_gt_d9
  have hl2p : 0 < Real.log 2 := by linarith
  -- `log x < (⌊log₂ x⌋ + 1) log 2`
  set N := Nat.log 2 x with hNdef
  have hxN : x < 2 ^ (N + 1) := Nat.lt_pow_succ_log_self (by norm_num) x
  have hxR : (0 : ℝ) < x := by exact_mod_cast hx0
  have hlogx : Real.log x < ((N : ℝ) + 1) * Real.log 2 := by
    have : (x : ℝ) < (2 : ℝ) ^ (N + 1) := by exact_mod_cast hxN
    have := Real.log_lt_log hxR this
    rw [Real.log_pow] at this; push_cast at this; linarith
  -- `⌊x/2^79⌋ ≥ x/2^79 − 1`
  set q := x / 2 ^ 79 with hqdef
  have hqx : q * 2 ^ 79 + x % 2 ^ 79 = x := by rw [hqdef]; exact Nat.div_add_mod' x _
  have hrem : x % 2 ^ 79 < 2 ^ 79 := Nat.mod_lt _ (by positivity)
  have hq : (x : ℝ) / 2 ^ 79 - 1 ≤ q := by
    have e : (q : ℝ) * 2 ^ 79 + ((x % 2 ^ 79 : ℕ) : ℝ) = x := by exact_mod_cast hqx
    have r : ((x % 2 ^ 79 : ℕ) : ℝ) < 2 ^ 79 := by exact_mod_cast hrem
    rw [div_sub_one (by positivity), div_le_iff₀ (by positivity)]
    linarith
  have hsR : 2 * (lam : ℝ) + N + q + 200 ≤ x := by exact_mod_cast hsmall
  have p1 := mul_le_mul_of_nonneg_right hsR hl2p.le
  have p2 := mul_le_mul_of_nonneg_right hq hl2p.le
  have p3 : (x : ℝ) / 2 ^ 79 * 0.6931471803 ≤ (x : ℝ) / 2 ^ 79 * Real.log 2 :=
    mul_le_mul_of_nonneg_left hl2.le (by positivity)
  nlinarith

/-- **Long factors of the parity word are unique (no hypothesis).** In the parity word of a cycle of
`T` (length `k`, `x` odd steps), a factor of length `L` with
`k + ⌊log₂ x⌋ + ⌊x/2^79⌋ + 200 ≤ L + x` occurs at only one position. (`k − x ≈ 0.369 k`.) -/
theorem unique_long_parity_factor {x₀ k p q L : ℕ} (hc : Cyc x₀ k) (hx₀ : 0 < x₀) (hp : p < k)
    (hq : q < k) (hag : ∀ t < L, par x₀ (p + t) = par x₀ (q + t))
    (hL : k + Nat.log 2 (ones x₀ 0 k) + ones x₀ 0 k / 2 ^ 79 + 200 ≤ L + ones x₀ 0 k) :
    p = q := by
  by_contra hpq
  set x := ones x₀ 0 k with hxdef
  have hΛ := lam_pos hc hx₀
  set Λ := (k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3 with hΛdef
  have hx0 : 0 < x := by
    have hM1 := lemmaM_real hc hx₀ (b := 1) one_pos (fun j => iter_pos hx₀ j)
    have : (0 : ℝ) < x := by push_cast at hM1; linarith
    exact_mod_cast this
  have hT := repeat_parity_long hc hx₀ hp hq hpq hag
  rw [← hxdef, ← hΛdef] at hT
  have hlogΛ := log_lam_lower (k := k) hx0 hΛ
  rw [← hΛdef] at hlogΛ
  have hl3 : Real.log (3 * Λ) = Real.log 3 + Real.log Λ := Real.log_mul (by norm_num) hΛ.ne'
  rw [hl3] at hT
  have hlog3 : 0 ≤ Real.log 3 := Real.log_nonneg (by norm_num)
  have hl2 := Real.log_two_gt_d9
  have hl2p : 0 < Real.log 2 := by linarith
  set N := Nat.log 2 x with hNdef
  have hxN : x < 2 ^ (N + 1) := Nat.lt_pow_succ_log_self (by norm_num) x
  have hxR : (0 : ℝ) < x := by exact_mod_cast hx0
  have hlogx : Real.log x < ((N : ℝ) + 1) * Real.log 2 := by
    have : (x : ℝ) < (2 : ℝ) ^ (N + 1) := by exact_mod_cast hxN
    have := Real.log_lt_log hxR this
    rw [Real.log_pow] at this; push_cast at this; linarith
  set q' := x / 2 ^ 79 with hqdef
  have hqx : q' * 2 ^ 79 + x % 2 ^ 79 = x := by rw [hqdef]; exact Nat.div_add_mod' x _
  have hrem : x % 2 ^ 79 < 2 ^ 79 := Nat.mod_lt _ (by positivity)
  have hq' : (x : ℝ) / 2 ^ 79 - 1 ≤ q' := by
    have e : (q' : ℝ) * 2 ^ 79 + ((x % 2 ^ 79 : ℕ) : ℝ) = x := by exact_mod_cast hqx
    have r : ((x % 2 ^ 79 : ℕ) : ℝ) < 2 ^ 79 := by exact_mod_cast hrem
    rw [div_sub_one (by positivity), div_le_iff₀ (by positivity)]
    linarith
  have hLR : (k : ℝ) + N + q' + 200 ≤ L + x := by exact_mod_cast hL
  have p1 := mul_le_mul_of_nonneg_right hLR hl2p.le
  have p2 := mul_le_mul_of_nonneg_right hq' hl2p.le
  have p3 : (x : ℝ) / 2 ^ 79 * 0.6931471803 ≤ (x : ℝ) / 2 ^ 79 * Real.log 2 :=
    mul_le_mul_of_nonneg_left hl2.le (by positivity)
  nlinarith

/-- **No block-Christoffel cycle with blocks of length `≤ 95 000`, without any hypothesis.**
Uses the kernel-checked `hX33` (T0034) for `x ≥ 190 537`. Any rotated mechanical `C`, any `m`. -/
theorem no_long_block_christoffel_cycle_33 {A m r lx ly x₀ : ℕ} {wX wY : ℕ → ℕ}
    (hlx : 1 ≤ lx) (hly : 1 ≤ ly) (hlx' : lx ≤ 95000) (hly' : ly ≤ 95000)
    (hc : Cyc x₀ (P A m r lx ly m)) (hw : IsWord A m r lx ly x₀ wX wY)
    (hx₀ : 0 < x₀) (h1 : x₀ ≠ 1) (h2 : x₀ ≠ 2) : False := by
  have hbig : ∀ j, 2 ^ 33 + 1 ≤ T^[j] x₀ := by
    intro j
    by_contra hle
    push Not at hle
    exact cycle_not_reaches_one hc.pos hc.per h1 h2 j
      (MinBound33.hX33 _ (iter_pos hx₀ j) (by omega))
  set k := P A m r lx ly m with hkdef
  set x := ones x₀ 0 k with hxdef
  have hΛ := lam_pos hc hx₀
  set Λ := (k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3 with hΛdef
  have hM := lemmaM_real hc hx₀ (b := 2 ^ 33 + 1) (by positivity) hbig
  push_cast at hM
  have hxk : x ≤ k := ones_le _ _ _
  have hx0 : 0 < x := by
    have : (0 : ℝ) < x := by nlinarith
    exact_mod_cast this
  -- the frame: `x ≥ 190 537`
  have hx190 : 190537 ≤ x := by
    by_contra hsmall
    push Not at hsmall
    obtain ⟨_, _, _, _, _, hlam, _⟩ := Shift.frameOK_spec NoHX33.frameOK33
    have hF := Shift.farey_gen NoHX33.frameOK33 k x hx0 (by omega) hΛ
    set L := ((Shift.lamS 125743 79335 : ℚ) : ℝ) with hLdef
    have hlamR : 1 < L * (3 * 2 ^ 33) := by rw [hLdef]; exact_mod_cast hlam
    have hxR : (0 : ℝ) < x := by exact_mod_cast hx0
    have hL0 : 0 < L := by nlinarith
    have hmul : (3 * (2 ^ 33 + 1) : ℝ) * (L * x) ≤ 3 * (2 ^ 33 + 1) * Λ :=
      mul_le_mul_of_nonneg_left hF (by positivity)
    nlinarith
  have hm : 0 < m := by
    rcases Nat.eq_zero_or_pos m with h | h
    · have := hc.pos; rw [hkdef, h] at this; simp [P] at this
    · exact h
  rcases Nat.lt_or_ge m 3 with hm2 | hm3
  · -- `m ≤ 2`: `x ≤ k ≤ 2 · 95 000`
    have hkm : k ≤ m * 95000 := P_le (A := A) (r := r) hlx' hly' m
    have : m * 95000 ≤ 2 * 95000 := Nat.mul_le_mul_right _ (by omega)
    omega
  · have hT := thm_long (lam := 95000) hm3 hlx hly hlx' hly' hc hw hx₀
    rw [← hkdef, ← hxdef, ← hΛdef] at hT
    have hlogΛ := log_lam_lower (k := k) hx0 hΛ
    rw [← hΛdef] at hlogΛ
    have hxR : (190537 : ℝ) ≤ x := by exact_mod_cast hx190
    have hlx := log_le_lin (x := (x : ℝ)) (by linarith) 20
    have hl3 : Real.log (3 * Λ) = Real.log 3 + Real.log Λ := Real.log_mul (by norm_num) hΛ.ne'
    have hlog3 : 0 ≤ Real.log 3 := Real.log_nonneg (by norm_num)
    have hl2 := Real.log_two_gt_d9
    have hl2u := Real.log_two_lt_d9
    have hxl : (x : ℝ) * 0.6931471803 ≤ (x : ℝ) * Real.log 2 :=
      mul_le_mul_of_nonneg_left hl2.le (by linarith)
    push_cast at hT hlx
    rw [hl3] at hT
    nlinarith

/-- **No block-Christoffel cycle with blocks of length `≤ 3 · 10⁹`** under Bařina's `hX`
(T0028 had `≤ 10⁴`). Any rotated mechanical `C`, any `m`. -/
theorem no_long_block_christoffel_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {A m r lx ly x₀ : ℕ} {wX wY : ℕ → ℕ}
    (hlx : 1 ≤ lx) (hly : 1 ≤ ly) (hlx' : lx ≤ 3000000000) (hly' : ly ≤ 3000000000)
    (hc : Cyc x₀ (P A m r lx ly m)) (hw : IsWord A m r lx ly x₀ wX wY)
    (hx₀ : 0 < x₀) (h1 : x₀ ≠ 1) (h2 : x₀ ≠ 2) : False := by
  have hbig : ∀ j, 2 ^ 71 + 1 ≤ T^[j] x₀ := by
    intro j
    by_contra hle
    push Not at hle
    exact cycle_not_reaches_one hc.pos hc.per h1 h2 j (hX _ (iter_pos hx₀ j) (by omega))
  set k := P A m r lx ly m with hkdef
  set x := ones x₀ 0 k with hxdef
  have hΛ := lam_pos hc hx₀
  set Λ := (k : ℝ) * Real.log 2 - (x : ℝ) * Real.log 3 with hΛdef
  have hM := lemmaM_real hc hx₀ (b := 2 ^ 71 + 1) (by positivity) hbig
  push_cast at hM
  have hxk : x ≤ k := ones_le _ _ _
  have hx0 : 0 < x := by
    have : (0 : ℝ) < x := by nlinarith
    exact_mod_cast this
  have hxbig : 6586818670 ≤ x := by
    by_contra hsmall
    push Not at hsmall
    have hF := farey_unif k x hx0 hsmall hΛ
    have f3 := lam1_facts.2.2.1
    have f3R : (6586818670 : ℝ) < ((lam1 : ℚ) : ℝ) * (3 * 2 ^ 71) := by exact_mod_cast f3
    have hxR : (x : ℝ) < 6586818670 := by exact_mod_cast hsmall
    nlinarith
  have hm : 0 < m := by
    rcases Nat.eq_zero_or_pos m with h | h
    · have := hc.pos; rw [hkdef, h] at this; simp [P] at this
    · exact h
  rcases Nat.lt_or_ge m 3 with hm2 | hm3
  · have hkm : k ≤ m * 3000000000 := P_le (A := A) (r := r) hlx' hly' m
    have : m * 3000000000 ≤ 2 * 3000000000 := Nat.mul_le_mul_right _ (by omega)
    omega
  · have hT := thm_long (lam := 3000000000) hm3 hlx hly hlx' hly' hc hw hx₀
    rw [← hkdef, ← hxdef, ← hΛdef] at hT
    have hlogΛ := log_lam_lower (k := k) hx0 hΛ
    rw [← hΛdef] at hlogΛ
    have hxR : (6586818670 : ℝ) ≤ x := by exact_mod_cast hxbig
    have hlx := log_le_lin (x := (x : ℝ)) (by linarith) 40
    have hl3 : Real.log (3 * Λ) = Real.log 3 + Real.log Λ := Real.log_mul (by norm_num) hΛ.ne'
    have hlog3 : 0 ≤ Real.log 3 := Real.log_nonneg (by norm_num)
    have hl2 := Real.log_two_gt_d9
    have hl2u := Real.log_two_lt_d9
    have hxl : (x : ℝ) * 0.6931471803 ≤ (x : ℝ) * Real.log 2 :=
      mul_le_mul_of_nonneg_left hl2.le (by linarith)
    push_cast at hT hlx
    rw [hl3] at hT
    nlinarith

end Cycles.BlockChristoffel
