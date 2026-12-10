-- Copy of the proof of `effMeasure100` from `Collatz/Gelfond/Main.lean` of
-- LeeMarshall1113/collatz-m-cycles at commit 4c5dfafd793e408578ef41d1608aee876587e40d
-- (Apache-2.0, see lean/LICENSE and lean/NOTICE). Phase 5.43: copied because that file imports
-- `Collatz.NoRhin`, which cannot be built at that commit (import cycle, see NoRhinEff.lean).
-- Statements and proofs of `EffMeasure100`, `setup_exists`, `effMeasure100` are verbatim.
import Collatz.Gelfond.Core
import Collatz.Gelfond.Params
import Collatz.MidRange
namespace Collatz.Gelfond

/-- The effective measure at `10^100`. -/
def EffMeasure100 : Prop :=
  ∀ p K : ℕ, 10 ^ 100 ≤ K →
    Real.exp (-((K : ℝ) / 2 ^ 80)) < |(p : ℝ) * Real.log 2 - (K : ℝ) * Real.log 3|

/-- **L9.** The concrete parameters satisfy every inequality of `Setup`. -/
theorem setup_exists {p K : ℕ} (hK : 10 ^ 100 ≤ K) (hpK : K ≤ p ∧ p ≤ 2 * K) :
    ∃ S : Setup, S.p = p ∧ S.K = K ∧ S.δ = Real.exp (-((K : ℝ) / 2 ^ 80)) :=
  Params.setup_exists' hK hpK

/-- **L10.** The effective measure for `p log 2 − K log 3`, `K ≥ 10^100`. -/
theorem effMeasure100 : EffMeasure100 := by
  intro p K hK
  have hK1 : 1 ≤ K := le_trans (Nat.one_le_pow _ _ (by norm_num)) hK
  by_contra hcon
  push Not at hcon
  have hcon' : |Lam p K| ≤ Real.exp (-((K : ℝ) / 2 ^ 80)) := hcon
  by_cases hr : K ≤ p ∧ p ≤ 2 * K
  · obtain ⟨S, hp, hK', hδ⟩ := setup_exists hK hr
    apply gelfond_core S
    rw [hp, hK', hδ]
    exact hcon'
  · have h3 := one_third_le_abs_lam_of_range (p := p) hK1 (by omega)
    have hKR : (10 : ℝ) ^ 100 ≤ K := by exact_mod_cast hK
    have hexp : Real.exp (-((K : ℝ) / 2 ^ 80)) < 1 / 3 := by
      have h1 : Real.exp (-((K : ℝ) / 2 ^ 80)) ≤ Real.exp (-2) := by
        apply Real.exp_le_exp.mpr
        have h22 : (2 : ℝ) ≤ (K : ℝ) / 2 ^ 80 := by
          rw [le_div_iff₀ (by positivity)]
          have : (2 : ℝ) * 2 ^ 80 ≤ 10 ^ 100 := by norm_num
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
