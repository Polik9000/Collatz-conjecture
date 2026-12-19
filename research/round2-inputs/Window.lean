import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/- Vybrané kroky důkazu HLADINY.md nezávislé na obou externích rukopisech.
   Analytické odhady o váze zdrojů jsou výslovnými hypotézami. -/

set_option autoImplicit false
open Filter Topology
namespace Round2Window

/-- Konečná maska stačí pro jediné započtení při průměrování (15). -/
theorem single_visit {α : Type*} (U : α → α) {q y : α} {t i j : ℕ}
    (mask : ∀ s : ℕ, 0 < s → s ≤ t → (U^[s]) y ≠ y)
    (hi : i ≤ t) (hj : j ≤ t) (h1 : (U^[i]) q = y) (h2 : (U^[j]) q = y) :
    i = j := by
  have one (a b : ℕ) (hb : b ≤ t) (haq : (U^[a]) q = y) (hbq : (U^[b]) q = y) :
      b ≤ a := by
    by_contra hba
    apply mask (b - a) (by omega) (by omega)
    rw [← haq, ← Function.iterate_add_apply, Nat.sub_add_cancel (by omega), hbq, haq]
  exact le_antisymm (one j i hi h2 h1) (one i j hj h1 h2)

/-- Krajní interval a oba přenesené intervaly jsou oddělené.
    Nerovnosti s reálnými konci zapisujeme bez zaokrouhlení. -/
theorem window_step (f : ℕ → ℝ) (t S : ℕ) (Pnext e : ℝ)
    (hS : 0 < S) (ht : 10 * S ≤ t) (hf : ∀ i, 0 ≤ f i)
    (push : Pnext ≤ (∑ i ∈ Finset.range (t + 1),
      if t + 12 * S ≤ 2 * i ∧ i + S ≤ t then f i else 0) + e) :
    (∑ i ∈ Finset.range (t + 1), if 50 * t ≤ 50 * i + S then f i else 0) ≤
      (∑ i ∈ Finset.range (t + 1), if t + 8 * S ≤ 2 * i then f i else 0) - Pnext + e := by
  have split : (∑ i ∈ Finset.range (t + 1), if 50 * t ≤ 50 * i + S then f i else 0) +
      (∑ i ∈ Finset.range (t + 1),
        if t + 12 * S ≤ 2 * i ∧ i + S ≤ t then f i else 0) ≤
      (∑ i ∈ Finset.range (t + 1), if t + 8 * S ≤ 2 * i then f i else 0) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    split_ifs <;> first | omega | simpa only [zero_add, add_zero] using hf i | simp
  linarith only [split, push]

/-- (16) se sečte po dyadických škálách bez násobku počtu škál. -/
theorem telescope (P e w : ℕ → ℝ) (N : ℕ)
    (step : ∀ i < N, w i ≤ P i - P (i + 1) + e i) (last : 0 ≤ P N) :
    (∑ i ∈ Finset.range N, w i) ≤ P 0 + ∑ i ∈ Finset.range N, e i := by
  have aux : ∀ n ≤ N, (∑ i ∈ Finset.range n, w i) + P n ≤ P 0 +
      ∑ i ∈ Finset.range n, e i := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro hn
      rw [Finset.sum_range_succ, Finset.sum_range_succ]
      linarith only [ih (by omega), step n hn]
  linarith only [aux N le_rfl, last]

noncomputable section

def H (h : ℕ → ℝ) (n : ℕ) : ℝ := ∑ k ∈ Finset.range (n + 1), h k
def width (t : ℕ) : ℕ := t / 10000
def leftEnd (t : ℕ) : ℕ := t - 2 * width t

/-- Změna jmenovatele z konce intervalu na jeho délku. -/
theorem scaled_error (h : ℕ → ℝ) (μ : ℝ) (x : ℕ → ℕ)
    (mean : Tendsto (fun n : ℕ => H h n / n) atTop (𝓝 μ))
    (large : Tendsto x atTop atTop) (upper : ∀ t, x t ≤ t) :
    Tendsto (fun t => (H h (x t) - μ * x t) / width t) atTop (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have hsmall := Metric.tendsto_nhds.mp (mean.comp large) (ε / 20000) (by positivity)
  filter_upwards [hsmall, large.eventually (eventually_ge_atTop 1),
    eventually_ge_atTop 10000] with t hs hx ht
  change dist (H h (x t) / x t) μ < ε / 20000 at hs
  rw [Real.dist_eq] at hs
  rw [Real.dist_eq, sub_zero]
  have px : (0 : ℝ) < x t := by exact_mod_cast hx
  have pd : (0 : ℝ) < width t := by
    exact_mod_cast (show 0 < width t by unfold width; omega)
  have bound : (x t : ℝ) / width t ≤ 20000 := by
    apply (div_le_iff₀ pd).mpr
    exact_mod_cast (show x t ≤ 20000 * width t by
      have := upper t
      unfold width
      omega)
  have e : (H h (x t) - μ * x t) / width t =
      (H h (x t) / x t - μ) * ((x t : ℝ) / width t) := by field_simp
  rw [e, abs_mul, abs_of_pos (div_pos px pd)]
  refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left bound (abs_nonneg _)) ?_
  exact (lt_div_iff₀ (by norm_num : (0 : ℝ) < 20000)).mp hs

/-- Závěr §3. Průměr rozdílů na společném zbytku stačí,
    bez požadavku stejnoměrnosti po jednotlivých posunech. -/
theorem layer_limit (h : ℕ → ℝ) (μ : ℝ)
    (mean : Tendsto (fun n : ℕ => H h n / n) atTop (𝓝 μ))
    (close : Tendsto (fun t => (∑ i ∈ Finset.range (width t),
      (h t - h (leftEnd t + 1 + i))) / (width t : ℝ)) atTop (𝓝 0)) :
    Tendsto h atTop (𝓝 μ) := by
  have lo : Tendsto leftEnd atTop atTop := by
    apply tendsto_atTop.mpr
    intro n
    filter_upwards [eventually_ge_atTop (2 * n)] with t ht
    unfold leftEnd width
    omega
  have hi : Tendsto (fun t => leftEnd t + width t) atTop atTop := by
    apply tendsto_atTop.mpr
    intro n
    filter_upwards [lo.eventually (eventually_ge_atTop n)] with t ht
    exact le_trans ht (Nat.le_add_right _ _)
  have low := scaled_error h μ leftEnd mean lo (by intro t; unfold leftEnd; omega)
  have high := scaled_error h μ (fun t => leftEnd t + width t) mean hi (by
    intro t
    change leftEnd t + width t ≤ t
    unfold leftEnd width
    omega)
  have both := (close.add (high.sub low)).add_const μ
  rw [sub_self, add_zero, zero_add] at both
  refine both.congr' ?_
  filter_upwards [eventually_ge_atTop 10000] with t ht
  have split : H h (leftEnd t + width t) = H h (leftEnd t) +
      ∑ i ∈ Finset.range (width t), h (leftEnd t + 1 + i) := by
    unfold H
    rw [show leftEnd t + width t + 1 = leftEnd t + 1 + width t by omega,
      Finset.sum_range_add]
  have hd : (0 : ℝ) < width t := by
    exact_mod_cast (show 0 < width t by unfold width; omega)
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul, split,
    Nat.cast_add]
  field_simp
  ring

end
end Round2Window

#print axioms Round2Window.single_visit
#print axioms Round2Window.window_step
#print axioms Round2Window.telescope
#print axioms Round2Window.scaled_error
#print axioms Round2Window.layer_limit
