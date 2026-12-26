import Cycles.BlockACore
import Cycles.ShiftPowers

/-!
# No cycle made of few blocks (T0031-self): Theorem A of the manuscript in Lean

`SHyp.cover` (`BlockACore`) bounds `u log 2 ≤ (φ₀ + Q log 2) G(m)` for a cover by `m` blocks from
the minimum. As in `Shift.lean` we combine it with Lemma M, Bařina's `x₀ > 2⁷¹` (`hX`), the uniform
Farey bound for `u < 6 586 818 670`, T0022's segments (`u < 10³⁶`) and Marshall's `EffMeasure`.
`blockOK H Q N` is a rational inequality checked by the kernel. It gives: a cover of the cyclic
exponent word of a nontrivial cycle by blocks with shifts `≤ H` and gaps `≤ Q` has at least
`N - 1` blocks.

Corollary (`no_block_word_syr_cycle`): the cyclic exponent word of a nontrivial cycle is not
`v₀^{e₀} w₀ ⋯ v_{r-1}^{e_{r-1}} w_{r-1}` with `|v_i| ≤ H`, `|w_i| ≤ q`, `e_i ≥ 1`, `r + 1 < N`,
when `blockOK H (H - 1 + q) N`. The letters and the exponents `e_i` are arbitrary.
-/

namespace Cycles.Shift

open Finset Collatz Cycles.RunsOne

/-- The frame shared by all applications, for a minimum bound `x₀ > 2^K` (`hX`) and a Farey
bound `Λ ≥ lam · u` for `u < U0` with `3 · 2^K · lam > 1` (T0034): rotation to the minimum,
`u ≥ U0` (Lemma M: `3 x₀ Λ ≤ u`), and the bound on the potential `φ₀`. -/
theorem cycle_frame_gen (K U0 : ℕ) (lam : ℚ) (hK2 : 2 ≤ K) (hK80 : K ≤ 80)
    (hX : ∀ n, 0 < n → n ≤ 2 ^ K → Reaches T n 1)
    (hF : ∀ n u : ℕ, 0 < u → u < U0 → 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 →
      ((lam : ℚ) : ℝ) * u ≤ (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3)
    (hlam : 1 < lam * (3 * 2 ^ K))
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j) :
    (∀ k, a (k + u) = a k) ∧ U0 ≤ u ∧ ∃ i0, i0 < u ∧
      SHyp (fun j => x (i0 + j)) (fun j => a (i0 + j)) u ∧ ∀ Hm : ℕ,
        0 ≤ phi (fun j => x (i0 + j)) (fun j => a (i0 + j)) u Hm 0 ∧
        phi (fun j => x (i0 + j)) (fun j => a (i0 + j)) u Hm 0 ≤
          (193 + Hm * (58497 / 100000)) * Real.log 2 + ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ (K - 1)) * u ∧
        2 * Real.log (tau (fun j => a (i0 + j)) u) ≤ (u : ℝ) / 2 ^ K := by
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
  -- the minimum is `> 2^K`
  have hbig : 2 ^ K < x' 0 := by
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
      big := lt_of_le_of_lt Nat.one_le_two_pow hbig
      inj := hinj' }
  have hE1 := HS.hyp.one_lt_E
  set n := A a' u with hn
  set Λ := Real.log (tau a' u) with hΛdef
  have hΛn : Λ = (n : ℝ) * Real.log 2 - u * Real.log 3 := log_E n u
  have hΛ0 : 0 < Λ := Real.log_pos hE1
  have hΛ0' : 0 < (n : ℝ) * Real.log 2 - u * Real.log 3 := by rw [← hΛn]; exact hΛ0
  have hM : 3 * (x' 0 : ℝ) * Λ ≤ u := HS.lamM
  have hXR : (2 : ℝ) ^ K < x' 0 := by exact_mod_cast hbig
  have hl2 := log_two_gt_q
  have hl2u := Real.log_two_lt_d9
  have hl2pos : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  -- `u ≥ U0`
  have hU : U0 ≤ u := by
    by_contra hsmall
    push Not at hsmall
    have hF' := hF n u hu hsmall hΛ0'
    rw [← hΛn] at hF'
    have f3R : (1 : ℝ) < ((lam : ℚ) : ℝ) * (3 * 2 ^ K) := by exact_mod_cast hlam
    have huR : (0 : ℝ) < u := by exact_mod_cast hu
    -- `u < 3 · 2^K · lam · u ≤ 3 · 2^K · Λ < 3 x₀ Λ ≤ u`
    have h1 : (u : ℝ) < ((lam : ℚ) : ℝ) * (3 * 2 ^ K) * u := by
      have := mul_lt_mul_of_pos_right f3R huR
      linarith
    have h2K : (0 : ℝ) ≤ 3 * 2 ^ K := by positivity
    have h2 : ((lam : ℚ) : ℝ) * (3 * 2 ^ K) * u ≤ 3 * 2 ^ K * Λ := by
      have := mul_le_mul_of_nonneg_left hF' h2K
      linarith
    have h3 : (3 : ℝ) * 2 ^ K * Λ ≤ 3 * (x' 0 : ℝ) * Λ := by
      have := mul_le_mul_of_nonneg_right hXR.le hΛ0.le
      linarith
    linarith
  refine ⟨hpa, hU, i0, hi0, HS, fun Hm => ?_⟩
  -- `φ₀ ≤ (193 + 0.58497 h) log 2 + slope · u`
  have hx0 : (0 : ℝ) < x' 0 := by linarith [show (0 : ℝ) < 2 ^ K by positivity]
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
  -- `2Λ ≤ u / 2^K`
  have hΛu : 2 * Λ ≤ (u : ℝ) / 2 ^ K := by
    rw [le_div_iff₀ (by positivity)]
    have : (2 : ℝ) ^ K * Λ ≤ x' 0 * Λ := mul_le_mul_of_nonneg_right hXR.le hΛ0.le
    nlinarith
  -- `Hm log (3/2) ≤ 0.58497 Hm log 2`
  have hh15 : (Hm : ℝ) * Real.log (3 / 2) ≤ Hm * (58497 / 100000) * Real.log 2 := by
    have e : Real.log (3 / 2) = (alpha - 1) * Real.log 2 := by
      rw [Real.log_div (by norm_num) (by norm_num), sub_mul, alpha_mul, one_mul]
    rw [e]
    have hα := alpha_lt
    have h0 : (0 : ℝ) ≤ Hm := Nat.cast_nonneg Hm
    have : (Hm : ℝ) * (alpha - 1) ≤ Hm * (58497 / 100000) :=
      mul_le_mul_of_nonneg_left (by linarith) h0
    nlinarith
  have hphi : phi x' a' u Hm 0 ≤ (193 + Hm * (58497 / 100000)) * Real.log 2 +
      ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ (K - 1)) * u := by
    unfold phi Kc
    rw [hgt_zero, Real.log_mul (by positivity) (by positivity),
      Real.log_mul (by positivity) (by have := tau_pos a' u; positivity), Real.log_pow,
      Real.log_pow, ← hΛdef]
    push_cast
    have hx80 : (u : ℝ) / 2 ^ 80 ≤ (u : ℝ) / 2 ^ K :=
      div_le_div_of_nonneg_left (Nat.cast_nonneg u) (by positivity)
        (pow_le_pow_right₀ (by norm_num) hK80)
    have e70 : (u : ℝ) / 2 ^ K + (u : ℝ) / 2 ^ K = 1 / 2 ^ (K - 1) * u := by
      have : (2 : ℝ) ^ K = 2 * 2 ^ (K - 1) := by rw [← pow_succ']; congr 1; omega
      rw [this]; field_simp; ring
    have e30 : (u : ℝ) / 2 ^ 30 = 1 / 2 ^ 30 * u := by ring
    linarith
  have hphi0 : 0 ≤ phi x' a' u Hm 0 := by
    unfold phi
    rw [hgt_zero, add_zero, ← Real.log_mul (HS.Kc_pos Hm).ne' (by norm_num)]
    apply Real.log_nonneg
    unfold Kc
    have : (1 : ℝ) ≤ x' 0 := by linarith [show (1 : ℝ) ≤ 2 ^ K from one_le_pow₀ (by norm_num)]
    have : (1 : ℝ) ≤ tau a' u ^ 2 := one_le_pow₀ HS.hyp.one_le_E
    have : (1 : ℝ) ≤ (3 / 2) ^ Hm := one_le_pow₀ (by norm_num)
    have : (1 : ℝ) ≤ x' 0 * tau a' u ^ 2 := by nlinarith
    have : (1 : ℝ) ≤ x' 0 * tau a' u ^ 2 * (3 / 2) ^ Hm := by nlinarith
    nlinarith
  exact ⟨hphi0, hphi, hΛu⟩

/-- The frame with Bařina's `x₀ > 2⁷¹` and the Farey pair `630138897/397573379`:
`u ≥ 6 586 818 670`. -/
theorem cycle_frame (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j) :
    (∀ k, a (k + u) = a k) ∧ 6586818670 ≤ u ∧ ∃ i0, i0 < u ∧
      SHyp (fun j => x (i0 + j)) (fun j => a (i0 + j)) u ∧ ∀ Hm : ℕ,
        0 ≤ phi (fun j => x (i0 + j)) (fun j => a (i0 + j)) u Hm 0 ∧
        phi (fun j => x (i0 + j)) (fun j => a (i0 + j)) u Hm 0 ≤
          (193 + Hm * (58497 / 100000)) * Real.log 2 + ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70) * u ∧
        2 * Real.log (tau (fun j => a (i0 + j)) u) ≤ (u : ℝ) / 2 ^ 71 :=
  cycle_frame_gen 71 6586818670 (BlockChristoffel.lam1 / 6586818670) (by norm_num) (by norm_num) hX
    (fun n u hu0 hu h => by
      have h1 := BlockChristoffel.farey_unif n u hu0 hu h
      have h0 : (0 : ℝ) < ((BlockChristoffel.lam1 : ℚ) : ℝ) := by
        have : (0 : ℚ) < BlockChristoffel.lam1 := by decide +kernel
        exact_mod_cast this
      have huR : (u : ℝ) < 6586818670 := by exact_mod_cast hu
      have e : (((BlockChristoffel.lam1 / 6586818670 : ℚ)) : ℝ) * u =
          ((BlockChristoffel.lam1 : ℚ) : ℝ) * (u / 6586818670) := by push_cast; ring
      rw [e]
      have : (u : ℝ) / 6586818670 ≤ 1 := by rw [div_le_one (by norm_num)]; exact huR.le
      nlinarith)
    (by have := BlockChristoffel.lam1_facts.2.2.1; linarith) x a u hu hrec hper hodd hnt hdist

/-- What a cycle frame provides (T0034): every nontrivial cycle has period `≥ U0`, and after
rotation to its minimum `φ₀ ≤ (193 + 0.58497 Hm) log 2 + s u` and `2 log E ≤ u / 2^K`. -/
def Frame (U0 : ℕ) (s : ℝ) (K : ℕ) : Prop :=
  ∀ (x a : ℕ → ℕ) (u : ℕ), 0 < u → (∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1)) →
    (∀ k, x (k + u) = x k) → (∀ k, x k % 2 = 1) → x 0 ≠ 1 →
    (∀ i j, i < u → j < u → x i = x j → i = j) →
    (∀ k, a (k + u) = a k) ∧ U0 ≤ u ∧ ∃ i0, i0 < u ∧
      SHyp (fun j => x (i0 + j)) (fun j => a (i0 + j)) u ∧ ∀ Hm : ℕ,
        0 ≤ phi (fun j => x (i0 + j)) (fun j => a (i0 + j)) u Hm 0 ∧
        phi (fun j => x (i0 + j)) (fun j => a (i0 + j)) u Hm 0 ≤
          (193 + Hm * (58497 / 100000)) * Real.log 2 + s * u ∧
        2 * Real.log (tau (fun j => a (i0 + j)) u) ≤ (u : ℝ) / 2 ^ K

/-- Bařina's frame: `u ≥ 6 586 818 670`, slope `2⁻³⁰ + 2⁻⁷⁰`, `2 log E ≤ u / 2⁷¹`. -/
theorem frame71 (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) :
    Frame 6586818670 ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70) 71 :=
  fun x a u hu hrec hper hodd hnt hdist => cycle_frame hX x a u hu hrec hper hodd hnt hdist

/-- The frame for a minimum bound `2^K` and a Farey bound `Λ ≥ lam · u` below `U0`. -/
theorem frame_gen (K U0 : ℕ) (lam : ℚ) (hK2 : 2 ≤ K) (hK80 : K ≤ 80)
    (hX : ∀ n, 0 < n → n ≤ 2 ^ K → Reaches T n 1)
    (hF : ∀ n u : ℕ, 0 < u → u < U0 → 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 →
      ((lam : ℚ) : ℝ) * u ≤ (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3)
    (hlam : 1 < lam * (3 * 2 ^ K)) :
    Frame U0 ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ (K - 1)) K :=
  fun x a u hu hrec hper hodd hnt hdist =>
    cycle_frame_gen K U0 lam hK2 hK80 hX hF hlam x a u hu hrec hper hodd hnt hdist

/-- The kernel-checked inequality for shifts `≤ H`, gaps `≤ Q` and `N - 1` blocks, for a frame
with minimum period `U0` and slope `sl`. -/
def blockOKg (U0 : ℕ) (sl : ℚ) (H Q N : ℕ) : Bool :=
  decide (H < U0 ∧ sl * gsum (158497 / 100000) N < l2Lo ∧
    (193 + Q + H * (58497 / 100000)) * l2Hi * gsum (158497 / 100000) N <
      U0 * (l2Lo - sl * gsum (158497 / 100000) N))

/-- The inequality for Bařina's frame. -/
def blockOK (H Q N : ℕ) : Bool := blockOKg 6586818670 slope H Q N

theorem blockOKg_H {U0 : ℕ} {sl : ℚ} {H Q N : ℕ} (hok : blockOKg U0 sl H Q N = true) : H < U0 := by
  simp only [blockOKg, decide_eq_true_eq] at hok
  exact hok.1

theorem blockOK_H {H Q N : ℕ} (hok : blockOK H Q N = true) : H < 6586818670 := blockOKg_H hok

/-- The numerical step: `ψ g < u log 2` for `u ≥ U0`. -/
theorem block_numeric_g {U0 : ℕ} {sl : ℚ} {s1 : ℝ} (hs : ((sl : ℚ) : ℝ) = s1) {H Q N : ℕ}
    (hok : blockOKg U0 sl H Q N = true) {u ψ g : ℝ} (hu : (U0 : ℝ) ≤ u)
    (hψ0 : 0 ≤ ψ) (hg0 : 0 ≤ g) (hg : g ≤ ((gsum (158497 / 100000) N : ℚ) : ℝ))
    (hψ : ψ ≤ (193 + Q + H * (58497 / 100000)) * Real.log 2 + s1 * u) :
    ψ * g < u * Real.log 2 := by
  simp only [blockOKg, decide_eq_true_eq] at hok
  obtain ⟨_, hsl, hmain⟩ := hok
  set q := ((gsum (158497 / 100000) N : ℚ) : ℝ) with hq
  have hslR : ((sl : ℚ) : ℝ) * q < ((l2Lo : ℚ) : ℝ) := by rw [hq]; exact_mod_cast hsl
  have hmainR : ((193 : ℝ) + Q + H * (58497 / 100000)) * ((l2Hi : ℚ) : ℝ) * q <
      (U0 : ℝ) * (((l2Lo : ℚ) : ℝ) - ((sl : ℚ) : ℝ) * q) := by
    have := (Rat.cast_lt (K := ℝ)).mpr hmain
    rw [hq]
    push_cast at this ⊢
    linarith
  rw [hs] at hslR hmainR
  have hl2Lo := l2Lo_le
  have hl2Hi := l2Hi_ge
  set c := (193 : ℝ) + Q + H * (58497 / 100000)
  have hc0 : 0 ≤ c := by positivity
  have hq0 : 0 ≤ q := le_trans hg0 hg
  have k1 : ψ * g ≤ (c * Real.log 2 + s1 * u) * q := by
    calc ψ * g ≤ ψ * q := mul_le_mul_of_nonneg_left hg hψ0
      _ ≤ (c * Real.log 2 + s1 * u) * q := mul_le_mul_of_nonneg_right hψ hq0
  have k2 : c * Real.log 2 * q ≤ c * ((l2Hi : ℚ) : ℝ) * q :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hl2Hi hc0) hq0
  have k3 : (U0 : ℝ) * (((l2Lo : ℚ) : ℝ) - s1 * q) ≤ u * (((l2Lo : ℚ) : ℝ) - s1 * q) :=
    mul_le_mul_of_nonneg_right hu (by linarith)
  have hU0 : (0 : ℝ) ≤ U0 := Nat.cast_nonneg _
  have k4 : u * ((l2Lo : ℚ) : ℝ) ≤ u * Real.log 2 :=
    mul_le_mul_of_nonneg_left hl2Lo (by linarith)
  nlinarith

/-- The numerical step for Bařina's frame. -/
theorem block_numeric {H Q N : ℕ} (hok : blockOK H Q N = true) {u ψ g : ℝ} (hu : 6586818670 ≤ u)
    (hψ0 : 0 ≤ ψ) (hg0 : 0 ≤ g) (hg : g ≤ ((gsum (158497 / 100000) N : ℚ) : ℝ))
    (hψ : ψ ≤ (193 + Q + H * (58497 / 100000)) * Real.log 2 +
      ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ 70) * u) :
    ψ * g < u * Real.log 2 :=
  block_numeric_g slope_eq hok (by exact_mod_cast hu) hψ0 hg0 hg hψ

/-- **No cycle made of few blocks** (abstract form). For a nontrivial cycle of
`x ↦ (3x + 1)/2^{a}` through `u` distinct odd positive integers, every cover `bs` of its exponent
word from position `0` by blocks with shifts in `[1, H]` and gaps `≤ Q` has at least `N - 1`
blocks, whenever `blockOK H Q N` (assuming only `hX`). -/
theorem no_block_cycle_F {U0 : ℕ} {s : ℝ} {K : ℕ} (hF : Frame U0 s K) {sl : ℚ} (hs : ((sl : ℚ) : ℝ) = s)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j)
    {H Q N : ℕ} (hok : blockOKg U0 sl H Q N = true) (bs : List Blk) (hc : Cover a H Q 0 bs)
    (hl : blen bs = u) :
    N ≤ bs.length + 1 := by
  obtain ⟨hpa, hU, i0, hi0, HS, hφ⟩ := hF x a u hu hrec hper hodd hnt hdist
  obtain ⟨bs', hc', hl', hlen'⟩ := cover_rotate hpa hc hl hi0
  have hc'' : Cover (fun j => a (i0 + j)) H Q 0 bs' :=
    (cover_shift a H Q i0 bs' 0).mpr (by simpa using hc')
  have hHu : H < u := by have := blockOKg_H hok; omega
  have hmain := HS.cover hHu hc'' hl'
  by_contra hlt
  push Not at hlt
  have hG : G bs'.length ≤ ((gsum (158497 / 100000) N : ℚ) : ℝ) :=
    le_trans (G_mono (by omega)) (G_le_gsum N)
  have hG0 : 0 ≤ G bs'.length := G_nonneg _
  obtain ⟨hφ0, hφ1, _⟩ := hφ H
  have hl2 : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  have hQ0 : (0 : ℝ) ≤ Q * Real.log 2 := by positivity
  have hψ : phi (fun j => x (i0 + j)) (fun j => a (i0 + j)) u H 0 + Q * Real.log 2 ≤
      (193 + Q + H * (58497 / 100000)) * Real.log 2 + s * u := by
    linarith
  have huR : (U0 : ℝ) ≤ u := by exact_mod_cast hU
  have := block_numeric_g hs hok huR (by linarith) hG0 hG hψ
  linarith

theorem no_block_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1)
    (hdist : ∀ i j, i < u → j < u → x i = x j → i = j)
    {H Q N : ℕ} (hok : blockOK H Q N = true) (bs : List Blk) (hc : Cover a H Q 0 bs)
    (hl : blen bs = u) :
    N ≤ bs.length + 1 :=
  no_block_cycle_F (frame71 hX) slope_eq x a u hu hrec hper hodd hnt hdist hok bs hc hl

/-- The Syracuse orbit of an odd `x ≠ 1` with minimal period `u` satisfies the hypotheses of
`no_block_cycle`. -/
theorem syr_cycle_hyps {x u : ℕ} (hx : x % 2 = 1) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x) :
    (∀ k, 3 * Collatz.syr^[k] x + 1 =
      2 ^ padicValNat 2 (3 * Collatz.syr^[k] x + 1) * Collatz.syr^[k + 1] x) ∧
    (∀ k, Collatz.syr^[k + u] x = Collatz.syr^[k] x) ∧ (∀ k, Collatz.syr^[k] x % 2 = 1) ∧
    (∀ i j, i < u → j < u → Collatz.syr^[i] x = Collatz.syr^[j] x → i = j) := by
  refine ⟨fun k => ?_, fun k => ?_, fun k => ?_, ?_⟩
  · rw [Function.iterate_succ_apply']
    exact three_mul_add_one_eq _
  · rw [Function.iterate_add_apply, hcyc]
  · rcases k with _ | k
    · simpa using hx
    · rw [Function.iterate_succ_apply']
      exact Cycles.TwoRuns.syr_odd _
  · intro i j hi hj he
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with hij | hij
    · have : Collatz.syr^[u - j + i] x = x := by
        rw [Function.iterate_add_apply, he, ← Function.iterate_add_apply,
          show u - j + j = u by omega, hcyc]
      exact hmin (u - j + i) (by omega) (by omega) this
    · have : Collatz.syr^[u - i + j] x = x := by
        rw [Function.iterate_add_apply, ← he, ← Function.iterate_add_apply,
          show u - i + i = u by omega, hcyc]
      exact hmin (u - i + j) (by omega) (by omega) this

/-- **No cycle made of few blocks** (Syracuse form). If the Syracuse orbit of an odd `x ≠ 1` has
minimal period `u`, every cover of its exponent word `ν₂(3 syr^k(x) + 1)` (read from `x`) by
blocks with shifts in `[1, H]` and gaps `≤ Q` has at least `N - 1` blocks, whenever
`blockOK H Q N` (assuming `hX`). -/
theorem no_block_syr_cycle_F {U0 : ℕ} {s : ℝ} {K : ℕ} (hF : Frame U0 s K) {sl : ℚ} (hs : ((sl : ℚ) : ℝ) = s)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {H Q N : ℕ} (hok : blockOKg U0 sl H Q N = true) (bs : List Blk)
    (hc : Cover (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) H Q 0 bs)
    (hl : blen bs = u) :
    N ≤ bs.length + 1 := by
  obtain ⟨h1, h2, h3, h4⟩ := syr_cycle_hyps hx hcyc hmin
  exact no_block_cycle_F hF hs (fun k => Collatz.syr^[k] x) _ u hu h1 h2 h3 (by simpa using hx1)
    h4 hok bs hc hl

theorem no_block_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {H Q N : ℕ} (hok : blockOK H Q N = true) (bs : List Blk)
    (hc : Cover (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) H Q 0 bs)
    (hl : blen bs = u) :
    N ≤ bs.length + 1 :=
  no_block_syr_cycle_F (frame71 hX) slope_eq hx hx1 hu hcyc hmin hok bs hc hl

/-! ## Products of powers with windows -/

/-- Block starts `P_i = Σ_{j<i} (ℓ_j e_j + w_j)`. -/
def wP (ℓ e w : ℕ → ℕ) (i : ℕ) : ℕ := ∑ j ∈ range i, (ℓ j * e j + w j)

/-- The blocks `v_i^{e_i} w_i`, `|v_i| = ℓ_i`, `|w_i| = w_i`. -/
def pwBlocks (ℓ e w : ℕ → ℕ) (r : ℕ) : List Blk :=
  (List.range r).map (fun i => (⟨ℓ i * e i - ℓ i, ℓ i - 1 + w i, ℓ i⟩ : Blk))

theorem pwBlocks_succ (ℓ e w : ℕ → ℕ) (r : ℕ) :
    pwBlocks ℓ e w (r + 1) = pwBlocks ℓ e w r ++ [⟨ℓ r * e r - ℓ r, ℓ r - 1 + w r, ℓ r⟩] := by
  simp [pwBlocks, List.range_succ]

theorem pwBlocks_len (ℓ e w : ℕ → ℕ) (r : ℕ) : (pwBlocks ℓ e w r).length = r := by
  simp [pwBlocks]

theorem pwBlocks_cover {a : ℕ → ℕ} {ℓ e w : ℕ → ℕ} {H q : ℕ} (r : ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ H) (he : ∀ i < r, 1 ≤ e i)
    (hw : ∀ i < r, w i ≤ q)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i → a (wP ℓ e w i + t) = a (wP ℓ e w i + t + ℓ i)) :
    Cover a H (H - 1 + q) 0 (pwBlocks ℓ e w r) ∧ blen (pwBlocks ℓ e w r) = wP ℓ e w r := by
  induction r with
  | zero => exact ⟨trivial, by simp [pwBlocks, blen, wP]⟩
  | succ r ih =>
    obtain ⟨c1, l1⟩ := ih (fun i hi => hℓ1 i (by omega)) (fun i hi => hℓH i (by omega))
      (fun i hi => he i (by omega)) (fun i hi => hw i (by omega))
      (fun i hi => hword i (by omega))
    have hℓe : ℓ r ≤ ℓ r * e r := Nat.le_mul_of_pos_right _ (by have := he r (by omega); omega)
    have hℓr1 := hℓ1 r (by omega)
    have hlen : (⟨ℓ r * e r - ℓ r, ℓ r - 1 + w r, ℓ r⟩ : Blk).len = ℓ r * e r + w r := by
      simp only [Blk.len]; omega
    rw [pwBlocks_succ]
    refine ⟨(cover_append a H (H - 1 + q) _ _ 0).mpr ⟨c1, ?_⟩, ?_⟩
    · rw [l1, zero_add]
      simp only [Cover, and_true]
      refine ⟨hℓr1, hℓH r (by omega), by have := hℓH r (by omega); have := hw r (by omega); omega,
        fun j hj => ?_⟩
      exact hword r (by omega) j (by omega)
    · rw [blen_append, l1]
      simp only [blen, add_zero, hlen, wP, sum_range_succ]

/-- **No cycle made of few powers with windows** (Syracuse form; Theorem A of the manuscript).
If the Syracuse orbit of an odd `x ≠ 1` has minimal period `u`, its exponent word read from `x`
is not `v₀^{e₀} w₀ ⋯ v_{r-1}^{e_{r-1}} w_{r-1}` with `1 ≤ |v_i| ≤ H`, `e_i ≥ 1`, `|w_i| ≤ q` and
`r + 1 < N`, whenever `blockOK H (H - 1 + q) N` (assuming `hX`). Here block `i` occupies
`[P_i, P_i + ℓ_i e_i + w_i)`, and `v_i^{e_i}` means: `ℓ_i`-periodic on its first `ℓ_i e_i`
letters. The letters, the exponents and the window contents are arbitrary. -/
theorem no_block_word_syr_cycle_F {U0 : ℕ} {s : ℝ} {K : ℕ} (hF : Frame U0 s K) {sl : ℚ} (hs : ((sl : ℚ) : ℝ) = s)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {H q N : ℕ} (hok : blockOKg U0 sl H (H - 1 + q) N = true) (r : ℕ) (ℓ e w : ℕ → ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ H) (he : ∀ i < r, 1 ≤ e i)
    (hw : ∀ i < r, w i ≤ q) (hlen : wP ℓ e w r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[wP ℓ e w i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[wP ℓ e w i + t + ℓ i] x + 1)) :
    N ≤ r + 1 := by
  obtain ⟨hc, hl⟩ := pwBlocks_cover (a := fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1))
    (H := H) (q := q) r hℓ1 hℓH he hw hword
  have := no_block_syr_cycle_F hF hs hx hx1 hu hcyc hmin hok _ hc (by rw [hl, hlen])
  rwa [pwBlocks_len] at this

theorem no_block_word_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {H q N : ℕ} (hok : blockOK H (H - 1 + q) N = true) (r : ℕ) (ℓ e w : ℕ → ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ H) (he : ∀ i < r, 1 ≤ e i)
    (hw : ∀ i < r, w i ≤ q) (hlen : wP ℓ e w r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[wP ℓ e w i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[wP ℓ e w i + t + ℓ i] x + 1)) :
    N ≤ r + 1 :=
  no_block_word_syr_cycle_F (frame71 hX) slope_eq hx hx1 hu hcyc hmin hok r ℓ e w hℓ1 hℓH he hw
    hlen hword

/-- Products of powers (`q = 0`): fewer than `N - 1` powers of words of length `≤ H` are
impossible, whenever `blockOK H (H - 1) N`. -/
theorem no_power_blocks_syr_cycle_F {U0 : ℕ} {s : ℝ} {K : ℕ} (hF : Frame U0 s K) {sl : ℚ} (hs : ((sl : ℚ) : ℝ) = s)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {H N : ℕ} (hok : blockOKg U0 sl H (H - 1) N = true) (r : ℕ) (ℓ e : ℕ → ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ H) (he : ∀ i < r, 1 ≤ e i)
    (hlen : bP ℓ e r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t + ℓ i] x + 1)) :
    N ≤ r + 1 := by
  have hwP : ∀ i, wP ℓ e (fun _ => 0) i = bP ℓ e i := fun i => by simp [wP, bP]
  refine no_block_word_syr_cycle_F hF hs hx hx1 hu hcyc hmin (q := 0) (by simpa using hok) r ℓ e
    (fun _ => 0) hℓ1 hℓH he (fun _ _ => le_rfl) (by rw [hwP, hlen]) ?_
  intro i hi t ht
  rw [hwP]
  exact hword i hi t ht

theorem no_power_blocks_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    {H N : ℕ} (hok : blockOK H (H - 1) N = true) (r : ℕ) (ℓ e : ℕ → ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ H) (he : ∀ i < r, 1 ≤ e i)
    (hlen : bP ℓ e r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t + ℓ i] x + 1)) :
    N ≤ r + 1 :=
  no_power_blocks_syr_cycle_F (frame71 hX) slope_eq hx hx1 hu hcyc hmin hok r ℓ e hℓ1 hℓH he hlen
    hword

/-- Periods `≤ 10`: at least `35` blocks (`blockOK 10 9 36`). -/
theorem blockOK_10 : blockOK 10 9 36 = true := by decide +kernel

/-- Periods `≤ 10⁴`: at least `25` blocks. -/
theorem blockOK_10000 : blockOK 10000 9999 26 = true := by decide +kernel

/-- Periods `≤ 10⁶`: at least `15` blocks. -/
theorem blockOK_1000000 : blockOK 1000000 999999 16 = true := by decide +kernel

/-- Periods `≤ 10`, windows `≤ 1000`: at least `31` blocks. -/
theorem blockOK_10_1000 : blockOK 10 1009 32 = true := by decide +kernel

/-- **No cycle is a product of at most `34` powers of words of length `≤ 10`** (assuming `hX`). -/
theorem no_34_powers_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    (r : ℕ) (hr : r ≤ 34) (ℓ e : ℕ → ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ 10) (he : ∀ i < r, 1 ≤ e i)
    (hlen : bP ℓ e r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t + ℓ i] x + 1)) : False := by
  have := no_power_blocks_syr_cycle hX hx hx1 hu hcyc hmin blockOK_10 r ℓ e hℓ1 hℓH he hlen hword
  omega

/-- **No cycle is a product of at most `24` powers of words of length `≤ 10⁴`** (assuming `hX`). -/
theorem no_24_powers_syr_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x)
    (hmin : ∀ i, 0 < i → i < u → Collatz.syr^[i] x ≠ x)
    (r : ℕ) (hr : r ≤ 24) (ℓ e : ℕ → ℕ)
    (hℓ1 : ∀ i < r, 1 ≤ ℓ i) (hℓH : ∀ i < r, ℓ i ≤ 10000) (he : ∀ i < r, 1 ≤ e i)
    (hlen : bP ℓ e r = u)
    (hword : ∀ i < r, ∀ t, t + ℓ i < ℓ i * e i →
      padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t] x + 1) =
        padicValNat 2 (3 * Collatz.syr^[bP ℓ e i + t + ℓ i] x + 1)) : False := by
  have := no_power_blocks_syr_cycle hX hx hx1 hu hcyc hmin blockOK_10000 r ℓ e hℓ1 hℓH he hlen
    hword
  omega

end Cycles.Shift
