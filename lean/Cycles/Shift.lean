import Cycles.ShiftCore
import Cycles.RunsOne
import Cycles.BlockChristoffel

/-!
# No nearly periodic `3x + 1` cycle (T0029-self)

From the shift theorem `(u + 1) log 2 < log (2 x₀ E² (3/2)^h) · Σ_{j ≤ s} α^j` (`ShiftCore`), Lemma M
`3 x₀ Λ ≤ u`, Bařina's `x₀ > 2⁷¹` (`hX`), the uniform Farey bound for `u < 6 586 818 670`,
T0022's segments (`Λ ≥ 2⁻¹⁶³` for `u < 10³⁶`) and Marshall's `EffMeasure` (`u ≥ 10³⁶`).

`shiftOK H N` is a rational inequality checked by the kernel; it gives: for every shift
`1 ≤ h ≤ H`, the exponent word of a nontrivial cycle differs from its own shift by `h` in at least
`N` (cyclic) positions.
-/

namespace Cycles.Shift

open Finset Collatz Cycles.RunsOne

/-- The cyclic mismatch count `#{k < u : a k ≠ a (k + h)}`. -/
def misc (a : ℕ → ℕ) (h u : ℕ) : ℕ := ((range u).filter (fun k => a k ≠ a (k + h))).card

theorem mis_eq (a : ℕ → ℕ) (h : ℕ) : ∀ k, mis a h k = misc a h k := by
  intro k
  induction k with
  | zero => simp [mis, misc]
  | succ k ih =>
    unfold misc at *
    rw [card_filter, sum_range_succ, ← card_filter, ← ih]
    simp only [mis]
    split_ifs <;> simp_all

theorem misc_rotate {a : ℕ → ℕ} {u : ℕ} (hpa : ∀ j, a (j + u) = a j) (h i : ℕ) :
    misc (fun j => a (i + j)) h u = misc a h u := by
  unfold misc
  rw [card_filter, card_filter]
  let g : ℕ → ℕ := fun j => if a j ≠ a (j + h) then 1 else 0
  have hper : ∀ j, g (j + u) = g j := by
    intro j
    simp only [g, hpa, show j + u + h = (j + h) + u by omega]
  have e : ∀ j, (if a (i + j) ≠ a (i + (j + h)) then 1 else 0) = g (i + j) := by
    intro j
    simp only [g, show i + (j + h) = i + j + h by omega]
  rw [sum_congr rfl (fun j _ => e j)]
  exact Collatz.sum_range_rotate g hper i

theorem G_le_gsum (N : ℕ) : G N ≤ ((gsum (158497 / 100000) N : ℚ) : ℝ) := by
  have h0 : (0 : ℝ) ≤ alpha := by linarith [one_le_alpha]
  rw [gsum_cast]
  unfold G
  refine sum_le_sum (fun j _ => pow_le_pow_left₀ h0 ?_ j)
  push_cast; linarith [alpha_lt]

theorem G_mono {M N : ℕ} (h : M ≤ N) : G M ≤ G N := by
  have h0 : (0 : ℝ) ≤ alpha := by linarith [one_le_alpha]
  unfold G
  exact sum_le_sum_of_subset_of_nonneg (range_mono h) (fun j _ _ => pow_nonneg h0 j)

/-- `l₂⁻ = 0.6931471803 < log 2`. -/
def l2Lo : ℚ := 6931471803 / 10 ^ 10

/-- The slope `2⁻³⁰ + 2⁻⁷⁰`. -/
def slope : ℚ := 1 / 2 ^ 30 + 1 / 2 ^ 70

/-- The kernel-checked inequality for shifts `h ≤ H` and `N` mismatches. -/
def shiftOK (H N : ℕ) : Bool :=
  decide (H < 6586818670 ∧ slope * gsum (158497 / 100000) N < l2Lo ∧
    (193 + H * (58497 / 100000)) * l2Hi * gsum (158497 / 100000) N ≤
      6586818670 * (l2Lo - slope * gsum (158497 / 100000) N))

theorem shiftOK_H {H N : ℕ} (hok : shiftOK H N = true) : H < 6586818670 := by
  simp only [shiftOK, decide_eq_true_eq] at hok
  exact hok.1

theorem l2Lo_le : ((l2Lo : ℚ) : ℝ) ≤ Real.log 2 := by
  have h := log_two_gt_q
  have e : ((l2Lo : ℚ) : ℝ) = 6931471803 / 10 ^ 10 := by unfold l2Lo; push_cast; ring
  rw [e]; exact h.le

theorem l2Hi_ge : Real.log 2 ≤ ((l2Hi : ℚ) : ℝ) := by
  have h := Real.log_two_lt_d9
  have e : ((l2Hi : ℚ) : ℝ) = 6931471808 / 10 ^ 10 := by unfold l2Hi; push_cast; ring
  rw [e]; norm_num at h ⊢; linarith

theorem slope_eq : ((slope : ℚ) : ℝ) = (1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70 := by
  unfold slope; push_cast; ring

/-- The numerical step: `φ g ≤ u log 2` for `u ≥ 6 586 818 670`. -/
theorem shift_numeric {H N : ℕ} (hok : shiftOK H N = true) {u φ g : ℝ} (hu : 6586818670 ≤ u)
    (hφ0 : 0 ≤ φ) (hg0 : 0 ≤ g) (hg : g ≤ ((gsum (158497 / 100000) N : ℚ) : ℝ))
    (hφ : φ ≤ (193 + H * (58497 / 100000)) * Real.log 2 + ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70) * u) :
    φ * g ≤ u * Real.log 2 := by
  simp only [shiftOK, decide_eq_true_eq] at hok
  obtain ⟨_, hsl, hmain⟩ := hok
  set q := ((gsum (158497 / 100000) N : ℚ) : ℝ) with hq
  have hslR : ((slope : ℚ) : ℝ) * q < ((l2Lo : ℚ) : ℝ) := by rw [hq]; exact_mod_cast hsl
  have hmainR : ((193 : ℝ) + H * (58497 / 100000)) * ((l2Hi : ℚ) : ℝ) * q ≤
      6586818670 * (((l2Lo : ℚ) : ℝ) - ((slope : ℚ) : ℝ) * q) := by
    have := (Rat.cast_le (K := ℝ)).mpr hmain
    rw [hq]
    push_cast at this ⊢
    linarith
  rw [slope_eq] at hslR hmainR
  have hl2Lo := l2Lo_le
  have hl2Hi := l2Hi_ge
  set c := (193 : ℝ) + H * (58497 / 100000)
  set s1 := (1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70
  have hc0 : 0 ≤ c := by positivity
  have hs0 : 0 ≤ s1 := by positivity
  have hq0 : 0 ≤ q := le_trans hg0 hg
  have k1 : φ * g ≤ (c * Real.log 2 + s1 * u) * q := by
    calc φ * g ≤ φ * q := mul_le_mul_of_nonneg_left hg hφ0
      _ ≤ (c * Real.log 2 + s1 * u) * q := mul_le_mul_of_nonneg_right hφ hq0
  have k2 : c * Real.log 2 * q ≤ c * ((l2Hi : ℚ) : ℝ) * q :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hl2Hi hc0) hq0
  have k3 : 6586818670 * (((l2Lo : ℚ) : ℝ) - s1 * q) ≤ u * (((l2Lo : ℚ) : ℝ) - s1 * q) :=
    mul_le_mul_of_nonneg_right hu (by linarith)
  have k4 : u * ((l2Lo : ℚ) : ℝ) ≤ u * Real.log 2 :=
    mul_le_mul_of_nonneg_left hl2Lo (by linarith)
  nlinarith

/-- **No nearly periodic cycle** (abstract form). For a nontrivial cycle of `x ↦ (3x + 1)/2^{a}`
through `u` distinct odd positive integers and a shift `1 ≤ h ≤ H`, the cyclic exponent word differs
from its shift by `h` in at least `N` positions, whenever `shiftOK H N` (assuming only `hX`). -/
theorem no_near_periodic_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j)
    {H N h : ℕ} (hok : shiftOK H N = true) (hh0 : 0 < h) (hhH : h ≤ H) :
    N ≤ misc a h u := by
  have hH := shiftOK_H hok
  have hxpos : ∀ k, 0 < x k := fun k => by have := hodd k; omega
  have ha1 : ∀ k, 1 ≤ a k := by
    intro k
    by_contra h0
    have e := hrec k
    rw [show a k = 0 by omega, pow_zero, one_mul] at e
    have := hodd k; have := hodd (k + 1); omega
  have hpa : ∀ k, a (k + u) = a k := by
    intro k
    have e1 := hrec (k + u)
    rw [hper k, show k + u + 1 = (k + 1) + u by omega, hper (k + 1), hrec k] at e1
    have e2 : 2 ^ a (k + u) = 2 ^ a k :=
      (Nat.eq_of_mul_eq_mul_right (hxpos (k + 1)) e1).symm
    exact Nat.pow_right_injective le_rfl e2
  have hP : Function.Periodic x u := hper
  -- rotate to the minimum
  obtain ⟨i0, hi0, hmin⟩ := exists_min_image (range u) x (nonempty_range_iff.mpr hu.ne')
  rw [mem_range] at hi0
  set x' : ℕ → ℕ := fun j => x (i0 + j) with hx'
  set a' : ℕ → ℕ := fun j => a (i0 + j) with ha'
  have hrec' : ∀ k, 3 * x' k + 1 = 2 ^ a' k * x' (k + 1) := fun k => by
    simp only [hx', ha']; rw [hrec (i0 + k)]; rfl
  have hodd' : ∀ k, x' k % 2 = 1 := fun k => hodd _
  have ha1' : ∀ k, 1 ≤ a' k := fun k => ha1 _
  have hmin' : ∀ k, x' 0 ≤ x' k := by
    intro k
    simp only [hx', Nat.add_zero]
    rw [← hP.map_mod_nat (i0 + k)]
    exact hmin _ (mem_range.mpr (Nat.mod_lt _ hu))
  have hper' : ∀ k, x' (k + u) = x' k := fun k => by
    simp only [hx', show i0 + (k + u) = (i0 + k) + u by omega, hper]
  have hcyc' : x' u = x' 0 := by have := hper' 0; rwa [zero_add] at this
  have hinj' : ∀ i j, i < u → j < u → x' i = x' j → i = j := by
    intro i j hi hj he
    simp only [hx'] at he
    rw [← hP.map_mod_nat (i0 + i), ← hP.map_mod_nat (i0 + j)] at he
    have := hdist _ _ (Nat.mod_lt _ hu) (Nat.mod_lt _ hu) he
    have h2 : (i0 + i) % u = (i0 + j) % u := this
    have h3 : i ≡ j [MOD u] := Nat.ModEq.add_left_cancel' i0 h2
    unfold Nat.ModEq at h3
    rwa [Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hj] at h3
  -- the minimum is not `1`
  have hne1 : x' 0 ≠ 1 := by
    intro h1
    have hall : ∀ k, x' k = 1 := by
      intro k
      induction k with
      | zero => exact h1
      | succ k ih =>
        have e := hrec' k
        rw [ih] at e
        exact odd_dvd_four (hodd' (k + 1)) (by simpa using e)
    have := hall (u - i0)
    simp only [hx', show i0 + (u - i0) = 0 + u by omega, hper 0] at this
    exact hnt this
  -- Bařina: the minimum is `> 2^71`
  have hbig : 2 ^ 71 < x' 0 := by
    by_contra hle
    push Not at hle
    have hT := iterate_A hrec' hodd' ha1' u
    rw [hcyc'] at hT
    have hA := A_ge a' u (fun j _ => ha1' j)
    have hreach := hX (x' 0) (hxpos _) hle
    have hx2 : x' 0 ≠ 2 := by have := hodd' 0; omega
    exact cycle_not_reaches_one (by omega) hT hne1 hx2 0 (by simpa using hreach)
  have HS : SHyp x' a' u :=
    { pos := hu
      step := hrec'
      per := hper'
      odd := hodd'
      min := hmin'
      big := lt_of_le_of_lt (by norm_num) hbig
      inj := hinj' }
  have hE1 := HS.hyp.one_lt_E
  set n := A a' u with hn
  set Λ := Real.log (tau a' u) with hΛdef
  have hΛn : Λ = (n : ℝ) * Real.log 2 - u * Real.log 3 := log_E n u
  have hΛ0 : 0 < Λ := Real.log_pos hE1
  have hΛ0' : 0 < (n : ℝ) * Real.log 2 - u * Real.log 3 := by rw [← hΛn]; exact hΛ0
  have hM : 3 * (x' 0 : ℝ) * Λ ≤ u := HS.lamM
  have hXR : (2 : ℝ) ^ 71 < x' 0 := by exact_mod_cast hbig
  have hl2 := log_two_gt_q
  have hl2u := Real.log_two_lt_d9
  have hl2pos : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  -- `u ≥ 6 586 818 670`
  have hU : 6586818670 ≤ u := by
    by_contra hsmall
    push Not at hsmall
    have hF := BlockChristoffel.farey_unif n u hu hsmall hΛ0'
    rw [← hΛn] at hF
    have f3 := BlockChristoffel.lam1_facts.2.2.1
    have f3R : (6586818670 : ℝ) < ((BlockChristoffel.lam1 : ℚ) : ℝ) * (3 * 2 ^ 71) := by
      exact_mod_cast f3
    have huR : (u : ℝ) < 6586818670 := by exact_mod_cast hsmall
    have hlam0 : (0 : ℝ) < ((BlockChristoffel.lam1 : ℚ) : ℝ) := by
      have : (0 : ℝ) < ((BlockChristoffel.lam1 : ℚ) : ℝ) * (3 * 2 ^ 71) := by linarith
      nlinarith
    have : ((BlockChristoffel.lam1 : ℚ) : ℝ) * (3 * 2 ^ 71) ≤ 3 * (x' 0 : ℝ) * Λ := by nlinarith
    linarith
  have huR : (6586818670 : ℝ) ≤ u := by exact_mod_cast hU
  have hhu : h < u := by omega
  -- the shift theorem
  have hsh := HS.shift hh0 hhu
  have hmis : mis a' h u = misc a h u := by rw [mis_eq, misc_rotate hpa]
  rw [hmis] at hsh
  -- by contradiction: fewer than `N` mismatches
  by_contra hlt
  push Not at hlt
  have hG : G (misc a h u + 1) ≤ ((gsum (158497 / 100000) N : ℚ) : ℝ) :=
    le_trans (G_mono (by omega)) (G_le_gsum N)
  have hG0 : 0 ≤ G (misc a h u + 1) := G_nonneg _
  -- `φ₀ ≤ (193 + 0.58497 h) log 2 + slope · u`
  have hx0 : (0 : ℝ) < x' 0 := by linarith [show (0 : ℝ) < 2 ^ 71 by positivity]
  have hlogΛ : -(163 * Real.log 2) - (u : ℝ) / 2 ^ 80 ≤ Real.log Λ := by
    rcases Nat.lt_or_ge u (10 ^ 36) with h36 | h36
    · have hθ := BlockChristoffel.chainT_sound RunsOne.segs 1 BlockChristoffel.chainT_ok n u
        (by omega) h36 hΛ0'
      rw [← hΛn] at hθ
      have hθ0 : (0 : ℝ) < ((BlockChristoffel.thetaB : ℚ) : ℝ) := by
        unfold BlockChristoffel.thetaB; push_cast; positivity
      have := Real.log_le_log hθ0 hθ
      have e : Real.log ((BlockChristoffel.thetaB : ℚ) : ℝ) = -(163 * Real.log 2) := by
        unfold BlockChristoffel.thetaB; push_cast
        rw [one_div, Real.log_inv, Real.log_pow]; push_cast; ring
      have hx80 : (0 : ℝ) ≤ (u : ℝ) / 2 ^ 80 := by positivity
      linarith
    · have hE := (effMeasure_of_100 Gelfond.effMeasure100) n u h36
      rw [← hΛn, abs_of_pos hΛ0] at hE
      have := Real.log_lt_log (Real.exp_pos _) hE
      rw [Real.log_exp] at this
      have : 0 ≤ 163 * Real.log 2 := by positivity
      linarith
  have hlogu : Real.log u ≤ 30 * Real.log 2 + (u : ℝ) / 2 ^ 30 - 1 := by
    have h3 := Real.log_le_sub_one_of_pos (show (0 : ℝ) < (u : ℝ) / 2 ^ 30 by positivity)
    rw [Real.log_div (by positivity) (by positivity), Real.log_pow] at h3
    push_cast at h3
    linarith
  -- `log 2 + log x₀ ≤ log u − log Λ`
  have hlogx : Real.log 2 + Real.log (x' 0) ≤ Real.log u - Real.log Λ := by
    have h1 : Real.log (3 * (x' 0 : ℝ) * Λ) ≤ Real.log u := Real.log_le_log (by positivity) hM
    rw [Real.log_mul (by positivity) hΛ0.ne', Real.log_mul (by norm_num) hx0.ne'] at h1
    have : Real.log 2 ≤ Real.log 3 := Real.log_le_log (by norm_num) (by norm_num)
    linarith
  -- `2Λ ≤ u / 2^71`
  have hΛu : 2 * Λ ≤ (u : ℝ) / 2 ^ 71 := by
    rw [le_div_iff₀ (by positivity)]
    have : (2 : ℝ) ^ 71 * Λ ≤ x' 0 * Λ := mul_le_mul_of_nonneg_right hXR.le hΛ0.le
    nlinarith
  -- `h log (3/2) ≤ 0.58497 H log 2`
  have hh15 : (h : ℝ) * Real.log (3 / 2) ≤ H * (58497 / 100000) * Real.log 2 := by
    have e : Real.log (3 / 2) = (alpha - 1) * Real.log 2 := by
      rw [Real.log_div (by norm_num) (by norm_num), sub_mul, alpha_mul, one_mul]
    rw [e]
    have hα := alpha_lt
    have hα1 := one_le_alpha
    have hhR : (h : ℝ) ≤ H := by exact_mod_cast hhH
    have h0 : (0 : ℝ) ≤ h := Nat.cast_nonneg h
    have : (h : ℝ) * (alpha - 1) ≤ H * (58497 / 100000) := by
      calc (h : ℝ) * (alpha - 1) ≤ H * (alpha - 1) := mul_le_mul_of_nonneg_right hhR (by linarith)
        _ ≤ H * (58497 / 100000) := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    nlinarith
  have hphi : phi x' a' u h 0 ≤ (193 + H * (58497 / 100000)) * Real.log 2 +
      ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70) * u := by
    unfold phi Kc
    rw [hgt_zero, Real.log_mul (by positivity) (by positivity),
      Real.log_mul (by positivity) (by have := tau_pos a' u; positivity), Real.log_pow,
      Real.log_pow, ← hΛdef]
    push_cast
    have hx80 : (u : ℝ) / 2 ^ 80 ≤ (u : ℝ) / 2 ^ 71 :=
      div_le_div_of_nonneg_left (Nat.cast_nonneg u) (by positivity) (by norm_num)
    have e70 : (u : ℝ) / 2 ^ 71 + (u : ℝ) / 2 ^ 71 = 1 / 2 ^ 70 * u := by ring
    have e30 : (u : ℝ) / 2 ^ 30 = 1 / 2 ^ 30 * u := by ring
    linarith
  have hphi0 : 0 ≤ phi x' a' u h 0 := by
    unfold phi
    rw [hgt_zero, add_zero, ← Real.log_mul (HS.Kc_pos h).ne' (by norm_num)]
    apply Real.log_nonneg
    unfold Kc
    have : (1 : ℝ) ≤ x' 0 := by linarith [show (1 : ℝ) ≤ 2 ^ 71 by norm_num]
    have : (1 : ℝ) ≤ tau a' u ^ 2 := one_le_pow₀ HS.hyp.one_le_E
    have : (1 : ℝ) ≤ (3 / 2) ^ h := one_le_pow₀ (by norm_num)
    have : (1 : ℝ) ≤ x' 0 * tau a' u ^ 2 := by nlinarith
    have : (1 : ℝ) ≤ x' 0 * tau a' u ^ 2 * (3 / 2) ^ h := by nlinarith
    nlinarith
  have hfin := shift_numeric hok huR hphi0 hG0 hG hphi
  have e : ((u : ℝ) + 1) * Real.log 2 = u * Real.log 2 + Real.log 2 := by ring
  linarith

/-- **No nearly periodic cycle** (Syracuse form). If the Syracuse orbit of an odd `x ≠ 1` has
minimal period `u`, then for every shift `1 ≤ h ≤ H` its exponent word `ν₂(3 syr^k(x) + 1)`
differs from its shift by `h` in at least `N` cyclic positions, whenever `shiftOK H N`
(assuming `hX`). -/
theorem no_near_periodic_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {H N h : ℕ} (hok : shiftOK H N = true) (hh0 : 0 < h) (hhH : h ≤ H) :
    N ≤ misc (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) h u := by
  refine no_near_periodic_cycle hX (fun k => Collatz.syr^[k] x) _ u hu (fun k => ?_) (fun k => ?_)
    (fun k => ?_) (by simpa using hx1) ?_ hok hh0 hhH
  · show 3 * Collatz.syr^[k] x + 1 =
      2 ^ padicValNat 2 (3 * Collatz.syr^[k] x + 1) * Collatz.syr^[k + 1] x
    rw [Function.iterate_succ_apply']
    exact three_mul_add_one_eq _
  · show Collatz.syr^[k + u] x = Collatz.syr^[k] x
    rw [Function.iterate_add_apply, hcyc]
  · show Collatz.syr^[k] x % 2 = 1
    rcases k with _ | k
    · simpa using hx
    · rw [Function.iterate_succ_apply']
      exact Cycles.TwoRuns.syr_odd _
  · intro i j hi hj he
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with hij | hij
    · -- `syr^[u - j + i] x = x`
      have : Collatz.syr^[u - j + i] x = x := by
        rw [Function.iterate_add_apply, he, ← Function.iterate_add_apply,
          show u - j + j = u by omega, hcyc]
      exact hmin (u - j + i) (by omega) (by omega) this
    · have : Collatz.syr^[u - i + j] x = x := by
        rw [Function.iterate_add_apply, ← he, ← Function.iterate_add_apply,
          show u - i + i = u by omega, hcyc]
      exact hmin (u - i + j) (by omega) (by omega) this

/-- `h ≤ 10`: at least `36` mismatches. -/
theorem shiftOK_10 : shiftOK 10 36 = true := by decide +kernel

/-- `h ≤ 10⁴`: at least `29` mismatches. -/
theorem shiftOK_10000 : shiftOK 10000 29 = true := by decide +kernel

/-- `h ≤ 10⁶`: at least `19` mismatches. -/
theorem shiftOK_1000000 : shiftOK 1000000 19 = true := by decide +kernel

end Cycles.Shift
