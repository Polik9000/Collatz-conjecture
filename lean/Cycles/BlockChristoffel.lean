import Cycles.BlockChristoffelSize
import Cycles.RunsOneLam
import Collatz.Cycles

/-!
# No `3x + 1` cycle whose parity word is a block-Christoffel word `φ(C)` (T0028)

**Theorem.** Assume Bařina's verification bound (`hX`: every `1 ≤ n ≤ 2^71` reaches `1`). Let `C`
be a rotated mechanical word of length `m` (every conjugate of a Christoffel word, i.e. every
primitive balanced cyclic word over `{a, b}`, is one) and `X, Y` binary words with
`1 ≤ |X|, |Y| ≤ 10⁴`. Then no nontrivial positive cycle of `T` has the parity word `φ(C)`.

Proof. All cycle elements exceed `2^71`, so Lemma M gives `3 · 2^71 · Λ < x` (`Λ = k log 2 − x log 3`).
* `x < 6 586 818 670`: the Farey pair `9809721694/6189245291 < log₂ 3 < 630138897/397573379`
  gives `Λ ≥ log 2 · (630138897 − 397573379 log₂ 3) > 1.05 · 10⁻¹⁰`, contradiction (this case does not
  use `φ(C)`: under `hX` no cycle has fewer odd steps);
* otherwise `m ≥ 658 682` (`x ≤ k ≤ 10⁴ m`), and Theorem B (`thmB`, `μ = 1`, `λ = 10⁴`) with
  `log Λ ≥ −163 log 2` (T0022's Farey segments, `x < 10³⁶`) or `log Λ > −x/2^80` (Marshall's
  unconditional `EffMeasure`, `x ≥ 10³⁶`) forces `m ≤ 30 500`, contradiction.
-/

namespace Cycles.BlockChristoffel

open Collatz Cycles.Repeats Finset

/-- `log 2 · (c − d δ⁺)` for the Farey pair `630138897/397573379`, rational lower bound. -/
def lam1 : ℚ := 6931471803 / 10 ^ 10 * (630138897 - 397573379 * deltaHi80)

theorem lam1_facts : 0 < (630138897 : ℚ) - 397573379 * deltaHi80 ∧
    (630138897 : ℚ) - 397573379 * deltaHi80 ≤ 1 / 397573379 ∧
    (6586818670 : ℚ) < lam1 * (3 * 2 ^ 71) ∧
    (9809721694 : ℚ) / 6189245291 < deltaLo80 := by decide +kernel

/-- Integer step: `c u = n d` forces `d ∣ u`, so `u ≥ d` (Bezout with the Farey pair). -/
theorem farey_int (n u : ℕ) (hu0 : 0 < u) (h : (630138897 : ℤ) * u = n * 397573379) :
    (397573379 : ℤ) ≤ u := by
  have hu' : (u : ℤ) = 397573379 * (n * 6189245291 - 9809721694 * u) := by
    linear_combination (6189245291 : ℤ) * h
  have hq : 1 ≤ (n : ℤ) * 6189245291 - 9809721694 * u := by
    by_contra hq
    push Not at hq
    have h1 : (n : ℤ) * 6189245291 - 9809721694 * u ≤ 0 := by linarith
    have : (u : ℤ) ≤ 0 := by
      calc (u : ℤ) = 397573379 * ((n : ℤ) * 6189245291 - 9809721694 * u) := hu'
        _ ≤ 397573379 * 0 := mul_le_mul_of_nonneg_left h1 (by norm_num)
        _ = 0 := by ring
    have : (0 : ℤ) < u := by exact_mod_cast hu0
    linarith
  calc (397573379 : ℤ) = 397573379 * 1 := by ring
    _ ≤ 397573379 * ((n : ℤ) * 6189245291 - 9809721694 * u) :=
      mul_le_mul_of_nonneg_left hq (by norm_num)
    _ = u := hu'.symm

/-- **Uniform Farey bound** for `u < 6 586 818 670`: `Λ ≥ lam1`. -/
theorem farey_unif (n u : ℕ) (hu0 : 0 < u) (hu : u < 6586818670)
    (hΛ : 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) :
    ((lam1 : ℚ) : ℝ) ≤ (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 := by
  obtain ⟨hlo, hhi⟩ := logb_two_three_bounds80
  obtain ⟨f1, f2, _, f4⟩ := lam1_facts
  have hl2pos : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  have hl2 := log_two_gt_q
  have huR : (0 : ℝ) < u := by exact_mod_cast hu0
  rw [lambda_eq] at hΛ ⊢
  set δ := Real.logb 2 3
  have hδ : (u : ℝ) * δ < n := by
    have := (mul_pos_iff_of_pos_left hl2pos).mp hΛ; linarith
  have hab : (9809721694 : ℤ) * u < (n : ℤ) * 6189245291 := by
    have h1 : ((((9809721694 : ℚ) / 6189245291 : ℚ)) : ℝ) < ((deltaLo80 : ℚ) : ℝ) := by
      exact_mod_cast f4
    push_cast at h1
    have h2 : (9809721694 : ℝ) * u < n * 6189245291 := by nlinarith
    exact_mod_cast h2
  have hcd : (630138897 : ℤ) * u ≤ (n : ℤ) * 397573379 := by
    by_contra hcon
    push Not at hcon
    have := farey_den_bound (a := 9809721694) (b := 6189245291) (c := 630138897) (d := 397573379)
      (N := n) (K := u) (by norm_num) (by norm_num) (by norm_num) hab hcon
    omega
  have f1R : (0 : ℝ) < 630138897 - 397573379 * ((deltaHi80 : ℚ) : ℝ) := by exact_mod_cast f1
  have f2R : (630138897 : ℝ) - 397573379 * ((deltaHi80 : ℚ) : ℝ) ≤ 1 / 397573379 := by
    have := (Rat.cast_le (K := ℝ)).mpr f2
    push_cast at this
    exact this
  have hcδ : (630138897 : ℝ) - 397573379 * ((deltaHi80 : ℚ) : ℝ) < 630138897 - 397573379 * δ := by
    linarith
  have key : (630138897 : ℝ) - 397573379 * ((deltaHi80 : ℚ) : ℝ) ≤ n - u * δ := by
    rcases lt_or_eq_of_le hcd with h | h
    · have h' : (630138897 : ℤ) * u + 1 ≤ n * 397573379 := Int.add_one_le_of_lt h
      have hR : (630138897 : ℝ) * u + 1 ≤ n * 397573379 := by exact_mod_cast h'
      have : (1 : ℝ) / 397573379 ≤ n - u * δ := by
        rw [div_le_iff₀ (by norm_num)]
        have := mul_pos huR (show (0 : ℝ) < 630138897 - 397573379 * δ by linarith)
        linarith
      linarith
    · have hudR : (397573379 : ℝ) ≤ u := by exact_mod_cast farey_int n u hu0 h
      have hR : (630138897 : ℝ) * u = n * 397573379 := by exact_mod_cast h
      -- `(n − u δ) d = u (c − d δ) ≥ d (c − d δ)`
      have h4 : (397573379 : ℝ) * (630138897 - 397573379 * δ) ≤ 397573379 * (n - u * δ) := by
        have e : 397573379 * ((n : ℝ) - u * δ) = u * (630138897 - 397573379 * δ) := by linarith
        rw [e]
        exact mul_le_mul_of_nonneg_right hudR (by linarith)
      have h5 : (630138897 : ℝ) - 397573379 * δ ≤ n - u * δ := le_of_mul_le_mul_left h4 (by norm_num)
      linarith
  unfold lam1; push_cast
  calc 6931471803 / 10 ^ 10 * (630138897 - 397573379 * ((deltaHi80 : ℚ) : ℝ))
      ≤ Real.log 2 * (630138897 - 397573379 * ((deltaHi80 : ℚ) : ℝ)) :=
        mul_le_mul_of_nonneg_right hl2.le f1R.le
    _ ≤ Real.log 2 * (n - u * δ) := mul_le_mul_of_nonneg_left key hl2pos.le

/-- `θ = 2⁻¹⁶³`. -/
def thetaB : ℚ := 1 / 2 ^ 163

/-- T0022's Farey segments, now checked against the threshold `θ`. -/
def chainT : ℕ → List (FSeg × ℕ) → Bool
  | L, [] => decide (10 ^ 36 ≤ L)
  | L, (s, _) :: rest =>
    if s.b + s.d ≤ L then chainT L rest
    else decide (0 < s.b ∧ 0 < s.d ∧ s.c * s.b - s.a * s.d = 1 ∧ (s.a : ℚ) / s.b < deltaLo80 ∧
      deltaHi80 < (s.c : ℚ) / s.d ∧ 0 < L ∧ thetaB ≤ RunsOne.segLam L s) &&
      chainT (s.b + s.d) rest

theorem chainT_ok : chainT 1 RunsOne.segs = true := by decide +kernel

theorem chainT_sound : ∀ (sg : List (FSeg × ℕ)) (L : ℕ), chainT L sg = true →
    ∀ n u : ℕ, L ≤ u → u < 10 ^ 36 → 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 →
      ((thetaB : ℚ) : ℝ) ≤ (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 := by
  intro sg
  induction sg with
  | nil =>
    intro L h n u hLu hu _
    simp only [chainT, decide_eq_true_eq] at h
    omega
  | cons sk rest ih =>
    obtain ⟨s, k⟩ := sk
    intro L h n u hLu hu hΛ
    simp only [chainT] at h
    split_ifs at h with hs
    · exact ih L h n u hLu hu hΛ
    rw [Bool.and_eq_true] at h
    by_cases hbd : s.b + s.d ≤ u
    · exact ih _ h.2 n u hbd hu hΛ
    push Not at hbd
    have hseg := h.1
    simp only [decide_eq_true_eq] at hseg
    obtain ⟨hb, hd, hF, ha, hc, hL0, hθ⟩ := hseg
    have hlow := RunsOne.seg_lower s L n u hb hd hF ha hc hLu hbd (by omega) hΛ
    have : ((thetaB : ℚ) : ℝ) ≤ ((RunsOne.segLam L s : ℚ) : ℝ) := by exact_mod_cast hθ
    linarith

/-- **No block-Christoffel cycle** (`hX`, `1 ≤ |X|, |Y| ≤ 10⁴`, any rotated mechanical `C`). -/
theorem no_block_christoffel_cycle (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {A m r lx ly x₀ : ℕ} {wX wY : ℕ → ℕ} (hA : A ≤ m)
    (hlx : 1 ≤ lx) (hly : 1 ≤ ly) (hlx' : lx ≤ 10000) (hly' : ly ≤ 10000)
    (hc : Cyc x₀ (P A m r lx ly m)) (hw : IsWord A m r lx ly x₀ wX wY)
    (hx₀ : 0 < x₀) (h1 : x₀ ≠ 1) (h2 : x₀ ≠ 2) : False := by
  have hm : 0 < m := by
    rcases Nat.eq_zero_or_pos m with h | h
    · have := hc.pos; rw [h] at this; simp [P] at this
    · exact h
  -- Bařina: every element of the cycle exceeds `2^71`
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
  have hkm : k ≤ m * 10000 := P_le (A := A) (r := r) hlx' hly' m
  have hx0 : 0 < x := by
    have : (0 : ℝ) < x := by nlinarith
    exact_mod_cast this
  rcases Nat.lt_or_ge x 6586818670 with hsmall | hlarge
  · have hF := farey_unif k x hx0 hsmall hΛ
    have f3 := lam1_facts.2.2.1
    have f3R : (6586818670 : ℝ) < ((lam1 : ℚ) : ℝ) * (3 * 2 ^ 71) := by exact_mod_cast f3
    have hxR : (x : ℝ) < 6586818670 := by exact_mod_cast hsmall
    nlinarith
  · have hm3 : 3 ≤ m := by omega
    have hmR : (658682 : ℝ) ≤ m := by
      have : 658682 ≤ m := by omega
      exact_mod_cast this
    have hB := thmB (μ := 1) (lam := 10000) hm3 hA hlx hly hlx hly hlx' hly' hc hw hx₀
    rw [← hkdef, ← hxdef, ← hΛdef] at hB
    have hl2 := log_two_gt_q
    have hl2u := Real.log_two_lt_d9
    have hl2pos : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
    have hxR : (x : ℝ) ≤ m * 10000 := by
      have : x ≤ m * 10000 := le_trans hxk hkm
      exact_mod_cast this
    -- `log Λ ≥ −163 log 2 − x/2^80`
    have hlogΛ : -(163 * Real.log 2) - (x : ℝ) / 2 ^ 80 ≤ Real.log Λ := by
      have hx80 : (0 : ℝ) ≤ (x : ℝ) / 2 ^ 80 := by positivity
      rcases Nat.lt_or_ge x (10 ^ 36) with h36 | h36
      · have hθ := chainT_sound RunsOne.segs 1 chainT_ok k x (by omega) h36 hΛ
        have hθ0 : (0 : ℝ) < ((thetaB : ℚ) : ℝ) := by unfold thetaB; push_cast; positivity
        have := Real.log_le_log hθ0 hθ
        have e : Real.log ((thetaB : ℚ) : ℝ) = -(163 * Real.log 2) := by
          unfold thetaB; push_cast
          rw [one_div, Real.log_inv, Real.log_pow]; push_cast; ring
        linarith
      · have hE := (effMeasure_of_100 Gelfond.effMeasure100) k x h36
        rw [← hΛdef, abs_of_pos hΛ] at hE
        have := Real.log_lt_log (Real.exp_pos _) hE
        rw [Real.log_exp] at this
        linarith
    -- `log x ≤ 24 log 2 + m/1024 − 1`
    have hlogx : Real.log x ≤ 24 * Real.log 2 + (m : ℝ) / 1024 - 1 := by
      have hmpos : (0 : ℝ) < m := by linarith
      have h1 : Real.log x ≤ Real.log ((m : ℝ) * 10000) :=
        Real.log_le_log (by exact_mod_cast hx0) hxR
      rw [Real.log_mul hmpos.ne' (by norm_num)] at h1
      have h2 : Real.log (10000 : ℝ) ≤ 14 * Real.log 2 := by
        have e : Real.log ((2 : ℝ) ^ 14) = 14 * Real.log 2 := by rw [Real.log_pow]; norm_num
        rw [← e]; exact Real.log_le_log (by norm_num) (by norm_num)
      have h3 := Real.log_le_sub_one_of_pos (show (0 : ℝ) < (m : ℝ) / 1024 by positivity)
      rw [Real.log_div hmpos.ne' (by norm_num)] at h3
      have h4 : Real.log (1024 : ℝ) = 10 * Real.log 2 := by
        rw [show (1024 : ℝ) = 2 ^ 10 by norm_num, Real.log_pow]; push_cast; ring
      linarith
    have hlog6 : Real.log 6 ≤ 3 * Real.log 2 := by
      have e : Real.log ((2 : ℝ) ^ 3) = 3 * Real.log 2 := by rw [Real.log_pow]; norm_num
      rw [← e]; exact Real.log_le_log (by norm_num) (by norm_num)
    have hlog3 : 0 ≤ Real.log 3 := Real.log_nonneg (by norm_num)
    have hlog3Λ : Real.log (3 * Λ) = Real.log 3 + Real.log Λ :=
      Real.log_mul (by norm_num) hΛ.ne'
    -- `3 · 2^71 · Λ ≤ 10⁴ m`
    have hΛup : (3 * 2 ^ 71 : ℝ) * Λ ≤ m * 10000 := by nlinarith
    have hx80 : (x : ℝ) / 2 ^ 80 ≤ (m : ℝ) / 2 ^ 66 := by
      rw [div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
    rw [hlog3Λ] at hB
    push_cast at hB
    have hmul : (m : ℝ) * (6931471803 / 10 ^ 10) ≤ m * Real.log 2 :=
      mul_le_mul_of_nonneg_left hl2.le (by linarith)
    linarith

end Cycles.BlockChristoffel
