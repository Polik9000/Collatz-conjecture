import Cycles.BlockU

/-!
# Cycle frames for a general minimum bound `x₀ > 2^K` (T0034)

`cycle_frame_gen` (`BlockA`) needs a Farey bound `Λ ≥ lam · u` for `u < U0` with
`3 · 2^K · lam > 1`. `farey_gen` gives it for any Farey pair `a/b < log₂ 3 < c/d`
(`cb − ad = 1`) and `U0 = b + d`, with `lam = 0.6931471803 (c/d − δ⁺)`: for `u < b + d` the
fraction `n/u > log₂ 3` has `n/u ≥ c/d`. `frameOK` collects the side conditions (kernel).
-/

namespace Cycles.Shift

open Collatz

/-- `0.6931471803 (c/d − δ⁺)`: `Λ ≥ lamS c d · u` for `u < b + d`. -/
def lamS (c : ℤ) (d : ℕ) : ℚ := 6931471803 / 10 ^ 10 * ((c : ℚ) / d - deltaHi80)

/-- The Farey pair `a/b < δ⁻ < δ⁺ < c/d` and `3 · 2^K · lamS c d > 1`. -/
def frameOK (K : ℕ) (a : ℤ) (b : ℕ) (c : ℤ) (d : ℕ) : Bool :=
  decide (0 < b ∧ 0 < d ∧ c * b - a * d = 1 ∧ (a : ℚ) / b < deltaLo80 ∧
    deltaHi80 < (c : ℚ) / d ∧ 1 < lamS c d * (3 * 2 ^ K) ∧ 2 ≤ K ∧ K ≤ 80)

theorem frameOK_spec {K : ℕ} {a : ℤ} {b : ℕ} {c : ℤ} {d : ℕ} (h : frameOK K a b c d = true) :
    0 < b ∧ 0 < d ∧ c * b - a * d = 1 ∧ (a : ℚ) / b < deltaLo80 ∧
    deltaHi80 < (c : ℚ) / d ∧ 1 < lamS c d * (3 * 2 ^ K) ∧ 2 ≤ K ∧ K ≤ 80 := by
  simpa [frameOK] using h

/-- **Farey bound** for `u < b + d`: `n/u ≥ c/d`, so `Λ ≥ 0.6931471803 · u (c/d − δ⁺)`
(`RunsOneLam.seg_lower` with `L = u`). -/
theorem farey_gen {K : ℕ} {a : ℤ} {b : ℕ} {c : ℤ} {d : ℕ} (hok : frameOK K a b c d = true)
    (n u : ℕ) (hu0 : 0 < u) (hu : u < b + d)
    (hΛ : 0 < (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3) :
    ((lamS c d : ℚ) : ℝ) * u ≤ (n : ℝ) * Real.log 2 - (u : ℝ) * Real.log 3 := by
  obtain ⟨hb, hd, hF, ha, hc, _⟩ := frameOK_spec hok
  have h := Cycles.RunsOne.seg_lower ⟨a, b, c, d⟩ u n u hb hd hF ha hc le_rfl hu hu0 hΛ
  have e : ((Cycles.RunsOne.segLam u ⟨a, b, c, d⟩ : ℚ) : ℝ) = ((lamS c d : ℚ) : ℝ) * u := by
    unfold Cycles.RunsOne.segLam lamS; push_cast; ring
  rw [e] at h
  exact h

/-- **The frame for `x₀ > 2^K`** with the Farey pair `a/b < log₂ 3 < c/d`: `U0 = b + d`. -/
theorem frame_of {K : ℕ} {a : ℤ} {b : ℕ} {c : ℤ} {d : ℕ} (hok : frameOK K a b c d = true)
    (hX : ∀ n, 0 < n → n ≤ 2 ^ K → Reaches T n 1) :
    Frame (b + d) ((1 : ℝ) / 2 ^ 30 + 1 / 2 ^ (K - 1)) K := by
  obtain ⟨_, _, _, _, _, hlam, hK2, hK80⟩ := frameOK_spec hok
  exact frame_gen K (b + d) (lamS c d) hK2 hK80 hX
    (fun n u hu0 hu h => farey_gen hok n u hu0 hu h) hlam

end Cycles.Shift
