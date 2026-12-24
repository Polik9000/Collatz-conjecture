import Cycles.RunsOneCore

/-!
# The shift theorem (T0029-self): nearly periodic and piecewise periodic exponent words

A cycle of `x ↦ (3x + 1)/2^{a}` through odd numbers, started at its minimum `x 0`, with minimal
period `u`, `E = 2^{A u}/3^u`.

* On an agreement segment `[p, p + L)` for a shift `0 < h < u` (`a j = a (j + h)`) the differences
  `Δ = x_{·+h} − x_·` satisfy `3^L Δ_p = 2^{S} Δ_{p+L}` (`S` = sum of the letters), so
  `2^S ≤ |Δ_p| < max(x_p, x_{p+h})` (Terras-type divisibility; `Δ_p ≠ 0` by minimality of `u`).
* With `x_k τ_k ≤ x_0 E` (Böhm–Sontacchi) this gives `S log 2 < log K + h_p`,
  `K = x_0 E² (3/2)^{Hm}` for `h ≤ Hm`, `h_p = −log τ_p` the height.
* Hence the potential `φ_p = log K + h_p + log 2` grows at most by the factor `α = log₂ 3` from one
  piece to the next, and a piece starting at `p` has fewer than `φ_p / log 2 − 1` letters.

**Theorem (`SHyp.shiftV`).** For any shift function `hs` with values in `[1, Hm]`, `Hm < u`, with
`b` breaks (positions `k < u` with `a k ≠ a (k + hs k)` or `hs (k + 1) ≠ hs k`):
`(u + 1) log 2 < φ_0 · Σ_{j ≤ b} α^j`, `φ_0 = log (2 x_0 E² (3/2)^{Hm})`.
`SHyp.shift` is the case of a constant shift (`b` = number of mismatches).
-/

namespace Cycles.Shift

open Finset Cycles.RunsOne

/-- Hypotheses: a cycle of the Syracuse map `3x + 1` with minimal period `u`, started at its
minimum, given as `u`-periodic sequences on `ℕ`. -/
structure SHyp (x a : ℕ → ℕ) (u : ℕ) : Prop where
  pos : 0 < u
  step : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1)
  per : ∀ k, x (k + u) = x k
  odd : ∀ k, x k % 2 = 1
  min : ∀ k, x 0 ≤ x k
  big : 1 < x 0
  inj : ∀ i j, i < u → j < u → x i = x j → i = j

/-- Mismatches `a k ≠ a (k + h)` among positions `< k`. -/
def mis (a : ℕ → ℕ) (h : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => mis a h k + if a k = a (k + h) then 0 else 1

variable {x a : ℕ → ℕ} {u : ℕ}

theorem SHyp.hyp (H : SHyp x a u) : Hyp x a u where
  pos := H.pos
  step := fun k _ => H.step k
  cyc := by have := H.per 0; rwa [zero_add] at this
  odd := fun k _ => H.odd k
  min := fun k _ => H.min k
  big := H.big

theorem SHyp.x_pos (H : SHyp x a u) (k : ℕ) : 0 < x k := by have := H.odd k; omega

theorem SHyp.a_pos (H : SHyp x a u) (k : ℕ) : 1 ≤ a k := by
  by_contra h0
  have e := H.step k
  have h1 := H.odd k
  have h2 := H.odd (k + 1)
  rw [show a k = 0 by omega, pow_zero, one_mul] at e
  omega

theorem SHyp.a_per (H : SHyp x a u) (k : ℕ) : a (k + u) = a k := by
  have e1 := H.step (k + u)
  rw [H.per k, show k + u + 1 = (k + 1) + u by omega, H.per (k + 1), H.step k] at e1
  have e2 : 2 ^ a k = 2 ^ a (k + u) := Nat.eq_of_mul_eq_mul_right (H.x_pos (k + 1)) e1
  exact (Nat.pow_right_injective le_rfl e2).symm

theorem SHyp.A_add_u (H : SHyp x a u) : ∀ j, A a (j + u) = A a j + A a u := by
  intro j
  induction j with
  | zero => simp [A]
  | succ j ih =>
    rw [show j + 1 + u = (j + u) + 1 by omega]
    simp only [A]
    rw [ih, H.a_per]; ring

theorem SHyp.tau_add_u (H : SHyp x a u) (j : ℕ) : tau a (j + u) = tau a j * tau a u := by
  unfold tau
  rw [H.A_add_u, pow_add, pow_add]
  field_simp

theorem SHyp.tau_add_ge (H : SHyp x a u) (p : ℕ) :
    ∀ h, (2 / 3 : ℝ) ^ h * tau a p ≤ tau a (p + h) := by
  intro h
  induction h with
  | zero => simp
  | succ h ih =>
    rw [← add_assoc, tau_succ, pow_succ]
    have ha : (2 : ℝ) ≤ 2 ^ a (p + h) := by
      have : (2 : ℝ) ^ 1 ≤ 2 ^ a (p + h) := pow_le_pow_right₀ (by norm_num) (H.a_pos _)
      simpa using this
    have ht := tau_pos a (p + h)
    nlinarith

/-- `x_k ≠ x_{k+h}` for `0 < h < u`. -/
theorem SHyp.ne_shift (H : SHyp x a u) {h : ℕ} (hh0 : 0 < h) (hhu : h < u) (p : ℕ) :
    x (p + h) ≠ x p := by
  intro he
  have hP : Function.Periodic x u := H.per
  rw [← hP.map_mod_nat (p + h), ← hP.map_mod_nat p] at he
  have := H.inj _ _ (Nat.mod_lt _ H.pos) (Nat.mod_lt _ H.pos) he
  have h2 := Nat.sub_mod_eq_zero_of_mod_eq this
  rw [show p + h - p = h by omega, Nat.mod_eq_of_lt hhu] at h2
  omega

/-- **Agreement segments.** `3^L Δ_p = 2^{S} Δ_{p+L}`. -/
theorem SHyp.agree (H : SHyp x a u) (h p : ℕ) : ∀ L, (∀ j < L, a (p + j) = a (p + j + h)) →
    (3 : ℤ) ^ L * ((x (p + h) : ℤ) - x p) =
      2 ^ (∑ j ∈ range L, a (p + j)) * ((x (p + L + h) : ℤ) - x (p + L)) := by
  intro L
  induction L with
  | zero => intro _; simp
  | succ L ih =>
    intro hag
    have ih' := ih (fun j hj => hag j (by omega))
    have hL := hag L (by omega)
    have e1 := H.step (p + L)
    have e2 := H.step (p + L + h)
    rw [← hL] at e2
    have e1' : 3 * (x (p + L) : ℤ) + 1 = 2 ^ a (p + L) * x (p + L + 1) := by exact_mod_cast e1
    have e2' : 3 * (x (p + L + h) : ℤ) + 1 = 2 ^ a (p + L) * x (p + L + h + 1) := by
      exact_mod_cast e2
    rw [sum_range_succ, pow_succ, pow_add, show p + (L + 1) + h = p + L + h + 1 by ring,
      show p + (L + 1) = p + L + 1 by ring]
    calc (3 : ℤ) ^ L * 3 * ((x (p + h) : ℤ) - x p)
        = 3 * ((3 : ℤ) ^ L * ((x (p + h) : ℤ) - x p)) := by ring
      _ = 3 * (2 ^ (∑ j ∈ range L, a (p + j)) * ((x (p + L + h) : ℤ) - x (p + L))) := by rw [ih']
      _ = 2 ^ (∑ j ∈ range L, a (p + j)) * (3 * (x (p + L + h) : ℤ) + 1 - (3 * x (p + L) + 1)) := by
          ring
      _ = _ := by rw [e1', e2']; ring

/-- `2^S < max (x_p, x_{p+h})` on an agreement segment. -/
theorem SHyp.two_pow_lt (H : SHyp x a u) {h : ℕ} (hh0 : 0 < h) (hhu : h < u) (p L : ℕ)
    (hag : ∀ j < L, a (p + j) = a (p + j + h)) :
    (2 : ℝ) ^ (∑ j ∈ range L, a (p + j)) < max (x p : ℝ) (x (p + h)) := by
  set S := ∑ j ∈ range L, a (p + j)
  have he := H.agree h p L hag
  have hne : ((x (p + h) : ℤ) - x p) ≠ 0 := by
    have := H.ne_shift hh0 hhu p; omega
  have hdvd : (2 : ℤ) ^ S ∣ (x (p + h) : ℤ) - x p := by
    have h1 : (2 : ℤ) ^ S ∣ 3 ^ L * ((x (p + h) : ℤ) - x p) := by
      rw [he]; exact dvd_mul_right _ _
    have hc : IsCoprime ((2 : ℤ) ^ S) (3 ^ L) := by
      apply IsCoprime.pow
      rw [Int.isCoprime_iff_gcd_eq_one]; rfl
    exact hc.dvd_of_dvd_mul_left h1
  have hle : (2 : ℤ) ^ S ≤ |(x (p + h) : ℤ) - x p| :=
    Int.le_of_dvd (abs_pos.mpr hne) ((dvd_abs _ _).mpr hdvd)
  have h1 := H.x_pos p
  have h2 := H.x_pos (p + h)
  have hlt : |(x (p + h) : ℤ) - x p| < max (x p : ℤ) (x (p + h)) := by
    rw [abs_lt]; constructor
    · have := le_max_left (x p : ℤ) (x (p + h)); omega
    · have := le_max_right (x p : ℤ) (x (p + h)); omega
  have := lt_of_le_of_lt hle hlt
  have hR : ((2 : ℤ) ^ S : ℝ) < ((max (x p : ℤ) (x (p + h)) : ℤ) : ℝ) := by exact_mod_cast this
  push_cast at hR
  exact hR

/-- `K = x_0 E² (3/2)^h`. -/
noncomputable def Kc (x a : ℕ → ℕ) (u h : ℕ) : ℝ := (x 0 : ℝ) * tau a u ^ 2 * (3 / 2) ^ h

/-- **Size.** `max (x_p, x_{p+h}) τ_p ≤ K` for `p ≤ u`, `h ≤ u`. -/
theorem SHyp.size (H : SHyp x a u) {p h : ℕ} (hp : p ≤ u) (hh : h ≤ u) :
    max (x p : ℝ) (x (p + h)) * tau a p ≤ Kc x a u h := by
  have Hy := H.hyp
  have hE := Hy.one_le_E
  have hx0 := Hy.x0_pos
  have hτp := tau_pos a p
  have h32 : (1 : ℝ) ≤ (3 / 2) ^ h := one_le_pow₀ (by norm_num)
  have hge := H.tau_add_ge p h
  have h23 : (2 / 3 : ℝ) ^ h * (3 / 2) ^ h = 1 := by rw [← mul_pow]; norm_num
  have hK0 : (x 0 : ℝ) * tau a u ≤ Kc x a u h := by
    unfold Kc
    have : (x 0 : ℝ) * tau a u * 1 ≤ x 0 * tau a u * (tau a u * (3 / 2) ^ h) :=
      mul_le_mul_of_nonneg_left (by nlinarith) (by positivity)
    nlinarith
  rw [max_mul_of_nonneg _ _ hτp.le, max_le_iff]
  constructor
  · calc (x p : ℝ) * tau a p ≤ x 0 * tau a u := Hy.xtau_le hp
      _ ≤ Kc x a u h := hK0
  · rcases le_or_gt (p + h) u with hph | hph
    · -- `x_{p+h} τ_{p+h} ≤ x_0 E` and `τ_{p+h} ≥ (2/3)^h τ_p`
      have h1 := Hy.xtau_le hph
      have hx := (Nat.cast_nonneg (x (p + h)) : (0 : ℝ) ≤ x (p + h))
      have h2 : (x (p + h) : ℝ) * ((2 / 3) ^ h * tau a p) ≤ x 0 * tau a u :=
        le_trans (mul_le_mul_of_nonneg_left hge hx) h1
      have h3 : (x (p + h) : ℝ) * tau a p = (x (p + h) * ((2 / 3) ^ h * tau a p)) * (3 / 2) ^ h := by
        rw [show (x (p + h) : ℝ) * ((2 / 3) ^ h * tau a p) * (3 / 2) ^ h =
          x (p + h) * tau a p * ((2 / 3) ^ h * (3 / 2) ^ h) by ring, h23, mul_one]
      rw [h3]
      unfold Kc
      have : (x (p + h) * ((2 / 3) ^ h * tau a p)) * (3 / 2) ^ h ≤ (x 0 * tau a u) * (3 / 2) ^ h :=
        mul_le_mul_of_nonneg_right h2 (by positivity)
      have h4 : (x 0 * tau a u) * (3 / 2) ^ h ≤ (x 0 : ℝ) * tau a u ^ 2 * (3 / 2) ^ h := by
        have h5 : (x 0 : ℝ) * tau a u * 1 ≤ x 0 * tau a u * tau a u :=
          mul_le_mul_of_nonneg_left hE (by have := tau_pos a u; positivity)
        have := mul_le_mul_of_nonneg_right h5 (show (0 : ℝ) ≤ (3 / 2) ^ h by positivity)
        nlinarith
      linarith
    · -- wrap around: `x_{p+h} = x_j`, `j = p + h − u ≤ u`, `τ_{p+h} = τ_j E`
      set j := p + h - u with hj
      have hju : j ≤ u := by omega
      have hxe : x (p + h) = x j := by rw [show p + h = j + u by omega, H.per]
      have h1 := Hy.xtau_le hju
      have hτ : tau a (p + h) = tau a j * tau a u := by rw [show p + h = j + u by omega, H.tau_add_u]
      have hx := (Nat.cast_nonneg (x j) : (0 : ℝ) ≤ x j)
      have h2 : (x j : ℝ) * ((2 / 3) ^ h * tau a p) ≤ x 0 * tau a u * tau a u := by
        calc (x j : ℝ) * ((2 / 3) ^ h * tau a p) ≤ x j * tau a (p + h) :=
              mul_le_mul_of_nonneg_left hge hx
          _ = (x j * tau a j) * tau a u := by rw [hτ]; ring
          _ ≤ (x 0 * tau a u) * tau a u :=
              mul_le_mul_of_nonneg_right h1 (by have := tau_pos a u; positivity)
      rw [hxe]
      have h3 : (x j : ℝ) * tau a p = (x j * ((2 / 3) ^ h * tau a p)) * (3 / 2) ^ h := by
        rw [show (x j : ℝ) * ((2 / 3) ^ h * tau a p) * (3 / 2) ^ h =
          x j * tau a p * ((2 / 3) ^ h * (3 / 2) ^ h) by ring, h23, mul_one]
      rw [h3]
      unfold Kc
      have := mul_le_mul_of_nonneg_right h2 (show (0 : ℝ) ≤ (3 / 2) ^ h by positivity)
      nlinarith

/-- The potential `φ_p = log K + h_p + log 2`. -/
noncomputable def phi (x a : ℕ → ℕ) (u h p : ℕ) : ℝ :=
  Real.log (Kc x a u h) + hgt a p + Real.log 2

theorem hgt_add (a : ℕ → ℕ) (p : ℕ) : ∀ L, hgt a (p + L) =
    hgt a p + L * Real.log 3 - (∑ j ∈ range L, a (p + j) : ℕ) * Real.log 2 := by
  intro L
  induction L with
  | zero => simp
  | succ L ih =>
    rw [← add_assoc, hgt_succ, ih, sum_range_succ]
    push_cast; ring

theorem SHyp.Kc_pos (H : SHyp x a u) (h : ℕ) : 0 < Kc x a u h := by
  unfold Kc; have := H.hyp.x0_pos; have := tau_pos a u; positivity

theorem Kc_mono (x a : ℕ → ℕ) (u : ℕ) {h Hm : ℕ} (hhm : h ≤ Hm) : Kc x a u h ≤ Kc x a u Hm := by
  unfold Kc
  have : (3 / 2 : ℝ) ^ h ≤ (3 / 2) ^ Hm := pow_le_pow_right₀ (by norm_num) hhm
  have : (0 : ℝ) ≤ (x 0 : ℝ) * tau a u ^ 2 := by positivity
  exact mul_le_mul_of_nonneg_left (by assumption) this

/-- **One segment.** -/
theorem SHyp.segment (H : SHyp x a u) {h Hm : ℕ} (hh0 : 0 < h) (hhu : h < u) (hhm : h ≤ Hm)
    {p L : ℕ} (hp : p ≤ u) (hag : ∀ j < L, a (p + j) = a (p + j + h)) :
    ((L : ℝ) + 1) * Real.log 2 < phi x a u Hm p ∧
      phi x a u Hm (p + L + 1) ≤ alpha * phi x a u Hm p := by
  set S := ∑ j ∈ range L, a (p + j) with hS
  have hl2 := log_two_pos'
  have hlt := H.two_pow_lt hh0 hhu p L hag
  have hsz := le_trans (H.size hp hhu.le) (Kc_mono x a u hhm)
  have hτ := tau_pos a p
  have hK := H.Kc_pos Hm
  -- `S log 2 < log K + h_p`
  have h1 : (2 : ℝ) ^ S * tau a p < Kc x a u Hm :=
    lt_of_lt_of_le (mul_lt_mul_of_pos_right hlt hτ) hsz
  have h2 : (S : ℝ) * Real.log 2 - hgt a p < Real.log (Kc x a u Hm) := by
    have := Real.log_lt_log (by positivity) h1
    rw [Real.log_mul (by positivity) hτ.ne', Real.log_pow] at this
    unfold hgt; linarith
  have hLS : (L : ℝ) ≤ S := by
    have : L ≤ S := by
      calc L = ∑ j ∈ range L, 1 := by simp
        _ ≤ S := sum_le_sum (fun j _ => H.a_pos (p + j))
    exact_mod_cast this
  have hα2 := alpha_mul
  have hα1 := one_le_alpha
  refine ⟨?_, ?_⟩
  · unfold phi
    nlinarith
  · have hg := hgt_add a p L
    have hg1 := hgt_succ a (p + L)
    have ha1 : (1 : ℝ) ≤ a (p + L) := by exact_mod_cast H.a_pos (p + L)
    unfold phi
    rw [hg1, hg]
    rw [← hS]
    -- `L (log 3 − log 2) = L log 2 (α − 1) ≤ (φ_p − log 2)(α − 1)`
    have h3 : (L : ℝ) * Real.log 2 ≤ Real.log (Kc x a u Hm) + hgt a p := by nlinarith
    have h4 : (L : ℝ) * Real.log 2 * (alpha - 1) ≤ (Real.log (Kc x a u Hm) + hgt a p) * (alpha - 1) :=
      mul_le_mul_of_nonneg_right h3 (by linarith)
    have h5 : (a (p + L) : ℝ) * Real.log 2 ≥ Real.log 2 := by nlinarith
    nlinarith

/-- Breaks of a shift function `hs` among positions `< k`: the letter differs from its copy `hs k`
further on, or the shift changes. -/
def brk (a hs : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => brk a hs k + if a k = a (k + hs k) ∧ hs (k + 1) = hs k then 0 else 1

/-- Start of the current piece. -/
def segv (a hs : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => if a k = a (k + hs k) ∧ hs (k + 1) = hs k then segv a hs k else k + 1

/-- **The invariant** (variable shifts `1 ≤ hs k ≤ Hm < u`). -/
theorem SHyp.inv (H : SHyp x a u) {hs : ℕ → ℕ} {Hm : ℕ} (hs1 : ∀ k, 1 ≤ hs k)
    (hsH : ∀ k, hs k ≤ Hm) (hHu : Hm < u) : ∀ k ≤ u,
    segv a hs k ≤ k ∧ (∀ j, segv a hs k ≤ j → j < k → a j = a (j + hs (segv a hs k))) ∧
      (∀ j, segv a hs k ≤ j → j ≤ k → hs j = hs (segv a hs k)) ∧
      phi x a u Hm (segv a hs k) ≤ alpha ^ brk a hs k * phi x a u Hm 0 ∧
      (segv a hs k : ℝ) * Real.log 2 ≤ phi x a u Hm 0 * G (brk a hs k) := by
  intro k
  induction k with
  | zero =>
    intro _
    refine ⟨le_rfl, fun j _ hj => by omega, fun j _ hj => ?_, by simp [segv, brk], by simp [segv, brk, G]⟩
    rw [show j = 0 by omega]; rfl
  | succ k ih =>
    intro hk
    obtain ⟨i1, i2, i5, i3, i4⟩ := ih (by omega)
    by_cases hag : a k = a (k + hs k) ∧ hs (k + 1) = hs k
    · have hs' : segv a hs (k + 1) = segv a hs k := by simp only [segv, ite_eq_left hag]
      have hm : brk a hs (k + 1) = brk a hs k := by simp only [brk, ite_eq_left hag, add_zero]
      rw [hs', hm]
      have hk5 := i5 k i1 le_rfl
      refine ⟨by omega, fun j hj1 hj2 => ?_, fun j hj1 hj2 => ?_, i3, i4⟩
      · rcases Nat.lt_or_ge j k with hjk | hjk
        · exact i2 j hj1 hjk
        · rw [show j = k by omega, ← hk5]; exact hag.1
      · rcases Nat.lt_or_ge j (k + 1) with hjk | hjk
        · exact i5 j hj1 (by omega)
        · rw [show j = k + 1 by omega, hag.2, hk5]
    · have hs' : segv a hs (k + 1) = k + 1 := by simp only [segv, ite_eq_right hag]
      have hm : brk a hs (k + 1) = brk a hs k + 1 := by simp only [brk, ite_eq_right hag]
      rw [hs', hm]
      set p := segv a hs k
      set M := brk a hs k
      have hseg := H.segment (h := hs p) (Hm := Hm) (hs1 p) (by have := hsH p; omega) (hsH p)
        (p := p) (L := k - p) (by omega) (fun j hj => i2 (p + j) (by omega) (by omega))
      rw [show p + (k - p) + 1 = k + 1 by omega] at hseg
      obtain ⟨s1, s2⟩ := hseg
      have hα0 : 0 ≤ alpha := le_trans zero_le_one one_le_alpha
      refine ⟨le_rfl, fun j hj1 hj2 => by omega, fun j hj1 hj2 => by rw [show j = k + 1 by omega],
        ?_, ?_⟩
      · calc phi x a u Hm (k + 1) ≤ alpha * phi x a u Hm p := s2
          _ ≤ alpha * (alpha ^ M * phi x a u Hm 0) := mul_le_mul_of_nonneg_left i3 hα0
          _ = alpha ^ (M + 1) * phi x a u Hm 0 := by ring
      · have hG : G (M + 1) = G M + alpha ^ M := by unfold G; rw [sum_range_succ]
        have hcast : ((k - p : ℕ) : ℝ) = (k : ℝ) - p := by rw [Nat.cast_sub i1]
        rw [hcast] at s1
        rw [hG]
        push_cast
        nlinarith

/-- **Shift theorem, piecewise form.** If the shift function `hs` takes values in `[1, Hm]`,
`Hm < u`, and `b` is its number of breaks among positions `< u`, then
`(u + 1) log 2 < φ_0 · G (b + 1)`, `φ_0 = log (2 x_0 E² (3/2)^{Hm})`. -/
theorem SHyp.shiftV (H : SHyp x a u) {hs : ℕ → ℕ} {Hm : ℕ} (hs1 : ∀ k, 1 ≤ hs k)
    (hsH : ∀ k, hs k ≤ Hm) (hHu : Hm < u) :
    ((u : ℝ) + 1) * Real.log 2 < phi x a u Hm 0 * G (brk a hs u + 1) := by
  obtain ⟨i1, i2, _, i3, i4⟩ := H.inv hs1 hsH hHu u le_rfl
  set p := segv a hs u
  set M := brk a hs u
  have hseg := H.segment (h := hs p) (Hm := Hm) (hs1 p) (by have := hsH p; omega) (hsH p)
    (p := p) (L := u - p) i1 (fun j hj => i2 (p + j) (by omega) (by omega))
  obtain ⟨s1, _⟩ := hseg
  have hG : G (M + 1) = G M + alpha ^ M := by unfold G; rw [sum_range_succ]
  have hcast : ((u - p : ℕ) : ℝ) = (u : ℝ) - p := by rw [Nat.cast_sub i1]
  rw [hcast] at s1
  rw [hG]
  nlinarith

theorem brk_const (a : ℕ → ℕ) (h : ℕ) : ∀ k, brk a (fun _ => h) k = mis a h k := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih => simp only [brk, mis, ih, and_true]

/-- **Shift theorem.** `(u + 1) log 2 < φ_0 · G (s + 1)` with `s` mismatches. -/
theorem SHyp.shift (H : SHyp x a u) {h : ℕ} (hh0 : 0 < h) (hhu : h < u) :
    ((u : ℝ) + 1) * Real.log 2 < phi x a u h 0 * G (mis a h u + 1) := by
  have := H.shiftV (hs := fun _ => h) (Hm := h) (fun _ => hh0) (fun _ => le_rfl) hhu
  rwa [brk_const] at this

/-- **Lemma M (Syracuse form).** `x_k τ_k ≤ x_0 (1 + 1/(3 x_0))^k`, hence `3 x_0 log E ≤ u`. -/
theorem SHyp.xtau_pow (H : SHyp x a u) :
    ∀ k, (x k : ℝ) * tau a k ≤ x 0 * (1 + 1 / (3 * x 0)) ^ k := by
  have hx0 := H.hyp.x0_pos
  intro k
  induction k with
  | zero => simp [tau_zero]
  | succ k ih =>
    have e := H.step k
    have eR : (3 : ℝ) * x k + 1 = 2 ^ a k * x (k + 1) := by exact_mod_cast e
    have hτ := tau_pos a k
    have hxk : (x 0 : ℝ) ≤ x k := by exact_mod_cast H.min k
    have e2 : (x (k + 1) : ℝ) * tau a (k + 1) = x k * tau a k + tau a k / 3 := by
      rw [tau_succ]
      have : (x (k + 1) : ℝ) * (tau a k * 2 ^ a k / 3) = tau a k * (2 ^ a k * x (k + 1)) / 3 := by
        ring
      rw [this, ← eR]; ring
    rw [e2, pow_succ]
    have h1 : tau a k / 3 ≤ (x k * tau a k) * (1 / (3 * x 0)) := by
      rw [show (x k * tau a k) * (1 / (3 * (x 0 : ℝ))) = tau a k / 3 * (x k / x 0) by
        field_simp]
      have : (1 : ℝ) ≤ x k / x 0 := by rw [le_div_iff₀ hx0]; linarith
      nlinarith
    have h2 : (x k : ℝ) * tau a k * (1 + 1 / (3 * x 0)) ≤
        x 0 * (1 + 1 / (3 * x 0)) ^ k * (1 + 1 / (3 * x 0)) :=
      mul_le_mul_of_nonneg_right ih (by positivity)
    nlinarith

theorem SHyp.lamM (H : SHyp x a u) : 3 * (x 0 : ℝ) * Real.log (tau a u) ≤ u := by
  have hx0 := H.hyp.x0_pos
  have h := H.xtau_pow u
  have hc : (x u : ℝ) = x 0 := by have := H.per 0; rw [zero_add] at this; exact_mod_cast this
  rw [hc] at h
  have hE : tau a u ≤ (1 + 1 / (3 * x 0)) ^ u := le_of_mul_le_mul_left h hx0
  have hl := Real.log_le_log (tau_pos a u) hE
  rw [Real.log_pow] at hl
  have hq := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 1 + 1 / (3 * x 0) by positivity)
  have hu : (0 : ℝ) ≤ u := Nat.cast_nonneg u
  have h3 : Real.log (tau a u) ≤ u * (1 / (3 * x 0)) := by
    calc Real.log (tau a u) ≤ u * Real.log (1 + 1 / (3 * x 0)) := hl
      _ ≤ u * (1 + 1 / (3 * x 0) - 1) := mul_le_mul_of_nonneg_left hq hu
      _ = u * (1 / (3 * x 0)) := by ring
  have : 3 * (x 0 : ℝ) * (u * (1 / (3 * x 0))) = u := by field_simp
  have h4 : 3 * (x 0 : ℝ) * Real.log (tau a u) ≤ 3 * x 0 * (u * (1 / (3 * x 0))) :=
    mul_le_mul_of_nonneg_left h3 (by positivity)
  linarith

end Cycles.Shift
