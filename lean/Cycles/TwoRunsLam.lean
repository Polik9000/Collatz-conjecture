import Collatz.FareyCertificate
import Collatz.LogTwoThreeBounds80
import Collatz.EffMeasure
import Collatz.MidRange
import MCycles.Gelfond100

/-!
# A lower bound for `Λ = n log 2 − u log 3 > 0` of the shape `Λ² 2^u ≥ 32` (T0019)

For `12 ≤ u < 10³⁶`: five Farey pairs `a/b < log₂ 3 < c/d` (Stern–Brocot path, checked against
Marshall's 80-digit enclosure). For `u` in a segment `[L, b + d)` and `n/u > log₂ 3`, Eliahou's
Farey lemma (`farey_den_bound_div`) gives `n/u ≥ c/d`, so `Λ ≥ 0.6931471803 · L (c/d − δ⁺)`.
For `u ≥ 10³⁶`: Marshall's unconditional `EffMeasure` (`effMeasure_of_100 Gelfond.effMeasure100`),
`Λ > exp(−u/2⁸⁰)`. No Rhin-type hypothesis is used.
-/

namespace Cycles.TwoRuns

open Collatz

/-- One segment `[L, b + d)`. -/
def lamSegOK (L : ℕ) (s : FSeg) : Bool :=
  decide (0 < s.b ∧ 0 < s.d ∧ s.c * s.b - s.a * s.d = 1 ∧ (s.a : ℚ) / s.b < deltaLo80 ∧
    deltaHi80 < (s.c : ℚ) / s.d ∧ 0 < L ∧
    32 ≤ (6931471803 / 10 ^ 10 * L * ((s.c : ℚ) / s.d - deltaHi80)) ^ 2 * 2 ^ (min L 1024))

/-- The chain of segments from `L` on, ending at or above `10³⁶`. -/
def lamChain : ℕ → List FSeg → Bool
  | L, [] => decide (10 ^ 36 ≤ L)
  | L, s :: rest =>
    if s.b + s.d ≤ L then lamChain L rest
    else lamSegOK L s && lamChain (s.b + s.d) rest

/-- Farey pairs along the Stern–Brocot path of `log₂ 3` (`research/loop/T0019-lean/gen_segs.py`). -/
def lamSegs : List FSeg := [
  ⟨19, 12, 8, 5⟩,
  ⟨19, 12, 27, 17⟩,
  ⟨84, 53, 401, 253⟩,
  ⟨2727782575569043909543559, 1721039188200292347893905, 49373105075258054570781, 31150961018190238869556⟩,
  ⟨10836329678541128070260110436700978507, 6836962813701024519375233692672084963, 12358405776284461678041210482150501395, 7797285910967231555816016771572875912⟩]

theorem lamChain_ok : lamChain 12 lamSegs = true := by decide +kernel

theorem two_pow_ge_min (u L : ℕ) (h : L ≤ u) : (2 : ℝ) ^ (min L 1024) ≤ 2 ^ u :=
  pow_le_pow_right₀ (by norm_num) (le_trans (min_le_left _ _) h)

/-- **Soundness of the chain.** -/
theorem lamChain_sound : ∀ (segs : List FSeg) (L : ℕ), lamChain L segs = true →
    ∀ n u : ℕ, L ≤ u → u < 10 ^ 36 → 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 →
      32 ≤ ((n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) ^ 2 * 2 ^ u := by
  intro segs
  induction segs with
  | nil =>
    intro L h n u hLu hu _
    simp only [lamChain, decide_eq_true_eq] at h
    omega
  | cons s rest ih =>
    intro L h n u hLu hu hΛ
    simp only [lamChain] at h
    split_ifs at h with hs
    · exact ih L h n u hLu hu hΛ
    rw [Bool.and_eq_true] at h
    by_cases hbd : s.b + s.d ≤ u
    · exact ih _ h.2 n u hbd hu hΛ
    push Not at hbd
    have hseg := h.1
    simp only [lamSegOK, decide_eq_true_eq] at hseg
    obtain ⟨hb, hd, hF, ha, hc, hL0, hineq⟩ := hseg
    have hu0 : 0 < u := by omega
    have huR : (0 : ℝ) < u := by exact_mod_cast hu0
    have hl2pos : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
    obtain ⟨hlo, hhi⟩ := logb_two_three_bounds80
    rw [lambda_eq] at hΛ ⊢
    have hδ : (u : ℝ) * Real.logb 2 3 < n := by
      have := (mul_pos_iff_of_pos_left hl2pos).mp hΛ; linarith
    -- `n/u > a/b`
    have hab : (s.a : ℚ) / s.b < (n : ℚ) / u := by
      have h1 : ((deltaLo80 : ℚ) : ℝ) < (n : ℝ) / u := by
        rw [lt_div_iff₀ huR]; nlinarith
      have h2 : (deltaLo80 : ℚ) < (n : ℚ) / u := by
        have h1' : ((deltaLo80 : ℚ) : ℝ) < (((n : ℚ) / u : ℚ) : ℝ) := by push_cast; exact h1
        exact (Rat.cast_lt (K := ℝ)).mp h1'
      exact lt_trans ha h2
    -- hence `n/u ≥ c/d`
    have hcd : (s.c : ℚ) / s.d ≤ (n : ℚ) / u := by
      by_contra hcon; push Not at hcon
      have := farey_den_bound_div hu0 hb hd hF hab hcon
      omega
    have hcdR : (s.c : ℝ) / s.d ≤ (n : ℝ) / u := by
      have := (Rat.cast_le (K := ℝ)).mpr hcd
      push_cast at this
      exact this
    have hn : (u : ℝ) * ((s.c : ℝ) / s.d) ≤ n := by rwa [le_div_iff₀ huR, mul_comm] at hcdR
    set g : ℚ := (s.c : ℚ) / s.d - deltaHi80 with hg
    have hgpos : (0 : ℚ) < g := by rw [hg]; linarith
    have hgR : (g : ℝ) ≤ (s.c : ℝ) / s.d - Real.logb 2 3 := by
      have : (g : ℝ) = (s.c : ℝ) / s.d - (deltaHi80 : ℝ) := by rw [hg]; push_cast; ring
      rw [this]; linarith
    have hLR : (L : ℝ) ≤ u := by exact_mod_cast hLu
    have hgR0 : (0 : ℝ) < g := by exact_mod_cast hgpos
    have hdist : (L : ℝ) * g ≤ (n : ℝ) - u * Real.logb 2 3 := by
      have h1 : (L : ℝ) * g ≤ u * g := mul_le_mul_of_nonneg_right hLR hgR0.le
      have h2 : (u : ℝ) * g ≤ u * ((s.c : ℝ) / s.d - Real.logb 2 3) :=
        mul_le_mul_of_nonneg_left hgR huR.le
      nlinarith
    have hl2 := log_two_gt_q
    have hφ : 6931471803 / 10 ^ 10 * (L : ℝ) * g ≤ Real.log 2 * ((n : ℝ) - u * Real.logb 2 3) := by
      have hLg : (0 : ℝ) ≤ L * g := by positivity
      calc 6931471803 / 10 ^ 10 * (L : ℝ) * g = 6931471803 / 10 ^ 10 * ((L : ℝ) * g) := by ring
        _ ≤ Real.log 2 * ((L : ℝ) * g) := mul_le_mul_of_nonneg_right hl2.le hLg
        _ ≤ Real.log 2 * ((n : ℝ) - u * Real.logb 2 3) := mul_le_mul_of_nonneg_left hdist hl2pos.le
    have hineqR : (32 : ℝ) ≤ (6931471803 / 10 ^ 10 * (L : ℝ) * g) ^ 2 * 2 ^ (min L 1024) := by
      have := (Rat.cast_le (K := ℝ)).mpr hineq
      push_cast at this
      rw [hg] at this ⊢; push_cast at this ⊢; linarith
    have hφ0 : (0 : ℝ) ≤ 6931471803 / 10 ^ 10 * (L : ℝ) * g := by positivity
    have hsq : (6931471803 / 10 ^ 10 * (L : ℝ) * g) ^ 2 ≤
        (Real.log 2 * ((n : ℝ) - u * Real.logb 2 3)) ^ 2 := pow_le_pow_left₀ hφ0 hφ 2
    have h2 := two_pow_ge_min u L hLu
    calc (32 : ℝ) ≤ (6931471803 / 10 ^ 10 * (L : ℝ) * g) ^ 2 * 2 ^ (min L 1024) := hineqR
      _ ≤ (Real.log 2 * ((n : ℝ) - u * Real.logb 2 3)) ^ 2 * 2 ^ u :=
        mul_le_mul hsq h2 (by positivity) (by positivity)

/-- The tail `u ≥ 10³⁶`, from Marshall's unconditional `EffMeasure`. -/
theorem lam_tail (n u : ℕ) (hu : 10 ^ 36 ≤ u)
    (hΛ : 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) :
    32 ≤ ((n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) ^ 2 * 2 ^ u := by
  have hE : EffMeasure := effMeasure_of_100 Gelfond.effMeasure100
  have h := hE n u hu
  rw [abs_of_pos hΛ] at h
  set Λ := (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3
  have huR : (10 : ℝ) ^ 36 ≤ u := by exact_mod_cast hu
  have hx0 : (0 : ℝ) < Real.exp (-((u : ℝ) / 2 ^ 80)) := Real.exp_pos _
  have hsq : Real.exp (-((u : ℝ) / 2 ^ 80)) ^ 2 ≤ Λ ^ 2 := pow_le_pow_left₀ hx0.le h.le 2
  have h2u : (2 : ℝ) ^ u = Real.exp (u * Real.log 2) := by
    rw [Real.exp_nat_mul, Real.exp_log (by norm_num)]
  have hprod : Real.exp (-((u : ℝ) / 2 ^ 80)) ^ 2 * 2 ^ u = Real.exp (u * Real.log 2 - 2 * (u / 2 ^ 80)) := by
    rw [h2u, ← Real.exp_nat_mul, ← Real.exp_add]; push_cast; ring_nf
  have hl2 := log_two_gt_q
  have hexp : (32 : ℝ) ≤ Real.exp (u * Real.log 2 - 2 * (u / 2 ^ 80)) := by
    have hlin : (32 : ℝ) ≤ u * Real.log 2 - 2 * (u / 2 ^ 80) + 1 := by
      have : (u : ℝ) / 2 ^ 80 ≤ u / 4 := div_le_div_of_nonneg_left (by positivity) (by norm_num) (by norm_num)
      nlinarith
    linarith [Real.add_one_le_exp (u * Real.log 2 - 2 * (u / 2 ^ 80))]
  calc (32 : ℝ) ≤ Real.exp (-((u : ℝ) / 2 ^ 80)) ^ 2 * 2 ^ u := by rw [hprod]; exact hexp
    _ ≤ Λ ^ 2 * 2 ^ u := mul_le_mul_of_nonneg_right hsq (by positivity)

/-- **`Λ² 2^u ≥ 32` for every `u ≥ 12` and `Λ = n log 2 − u log 3 > 0`.** -/
theorem lam_big (n u : ℕ) (hu : 12 ≤ u) (hΛ : 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) :
    32 ≤ ((n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) ^ 2 * 2 ^ u := by
  rcases Nat.lt_or_ge u (10 ^ 36) with h | h
  · exact lamChain_sound lamSegs 12 lamChain_ok n u hu h hΛ
  · exact lam_tail n u h hΛ

end Cycles.TwoRuns
