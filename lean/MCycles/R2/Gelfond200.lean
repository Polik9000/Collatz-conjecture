-- Round 2 · K: the proof of `effMeasure100` of `MCycles/Gelfond100.lean` (itself a copy of Marshall's
-- `Collatz/Gelfond/Main.lean`, commit 4c5dfaf, Apache-2.0) with `2 ^ 80` replaced by `2 ^ 200`, using
-- `GelfondParams200.lean` (Marshall's parameters with the same replacement). Nothing else changed.
import Collatz.Gelfond.Core
import MCycles.R2.GelfondParams200
import Collatz.MidRange
namespace Collatz.Gelfond

/-- The effective measure at `10^100` with `2^200` in place of `2^80`. -/
def EffMeasure100_200 : Prop :=
  ∀ p K : ℕ, 10 ^ 100 ≤ K →
    Real.exp (-((K : ℝ) / 2 ^ 200)) < |(p : ℝ) * Real.log 2 - (K : ℝ) * Real.log 3|

theorem setup_exists200 {p K : ℕ} (hK : 10 ^ 100 ≤ K) (hpK : K ≤ p ∧ p ≤ 2 * K) :
    ∃ S : Setup, S.p = p ∧ S.K = K ∧ S.δ = Real.exp (-((K : ℝ) / 2 ^ 200)) :=
  Params200.setup_exists' hK hpK

/-- **`|p log 2 − K log 3| > exp(−K/2²⁰⁰)` for `K ≥ 10¹⁰⁰`.** -/
theorem effMeasure100_200 : EffMeasure100_200 := by
  intro p K hK
  have hK1 : 1 ≤ K := le_trans (Nat.one_le_pow _ _ (by norm_num)) hK
  by_contra hcon
  push Not at hcon
  have hcon' : |Lam p K| ≤ Real.exp (-((K : ℝ) / 2 ^ 200)) := hcon
  by_cases hr : K ≤ p ∧ p ≤ 2 * K
  · obtain ⟨S, hp, hK', hδ⟩ := setup_exists200 hK hr
    apply gelfond_core S
    rw [hp, hK', hδ]
    exact hcon'
  · have h3 := one_third_le_abs_lam_of_range (p := p) hK1 (by omega)
    have hKR : (10 : ℝ) ^ 100 ≤ K := by exact_mod_cast hK
    have hexp : Real.exp (-((K : ℝ) / 2 ^ 200)) < 1 / 3 := by
      have h1 : Real.exp (-((K : ℝ) / 2 ^ 200)) ≤ Real.exp (-2) := by
        apply Real.exp_le_exp.mpr
        have h22 : (2 : ℝ) ≤ (K : ℝ) / 2 ^ 200 := by
          rw [le_div_iff₀ (by positivity)]
          have : (2 : ℝ) * 2 ^ 200 ≤ 10 ^ 100 := by norm_num
          linarith
        linarith
      have h2 : Real.exp (-2) < 1 / 3 := by
        rw [Real.exp_neg]
        have h3 := Real.add_one_lt_exp (by norm_num : (2 : ℝ) ≠ 0)
        rw [inv_lt_comm₀ (Real.exp_pos 2) (by norm_num)]
        norm_num
        linarith
      linarith
    linarith

end Collatz.Gelfond
