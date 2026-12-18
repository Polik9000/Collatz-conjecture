import Mathlib

/-!
# Round 2 · K · the two sides of the final inequality (abstract, Mathlib only)

* `sum_inv_le_costBound`: if every value `n i` is at least `2^c` and, for each test `(b, t)` of a
  list with non-decreasing `b ≥ c`, fewer than `t` values lie below `2^b`, then
  `∑ 1/(n i) ≤ costBound M c tests` (a rational number, evaluated by the kernel). This is the
  order-statistics step `XΛ < ∑ 2^{71−bᵢ}` of E (§1, last paragraph), without sorting: each value is
  bounded by a step function written as a telescoping sum of indicators.
* `farey_lower`: for Farey neighbours `c/e < δ < a/b` with `a e − b c = 1` and `K < b + e`, every
  `p` with `p > K δ` has `p − K δ ≥ a − b δ`. No coprimality of `p` and `K` is assumed
  (E, §2: write `(p, K) = u (a, b) + v (c, e)` with `u ≥ 1`, `v ≤ 0`).
-/

namespace MCycles.R2

open Finset

/-! ### Upper side: the cost of the minima -/

/-- The tests `(b, t)` have non-decreasing thresholds, all at least `c`. -/
def MonoFrom : ℕ → List (ℕ × ℕ) → Prop
  | _, [] => True
  | c, (b, _) :: rest => c ≤ b ∧ MonoFrom b rest

/-- The same as a Boolean check (for the kernel). -/
def monoFromB : ℕ → List (ℕ × ℕ) → Bool
  | _, [] => true
  | c, (b, _) :: rest => decide (c ≤ b) && monoFromB b rest

theorem monoFrom_of_B : ∀ {c : ℕ} {l : List (ℕ × ℕ)}, monoFromB c l = true → MonoFrom c l
  | _, [], _ => trivial
  | c, (b, _) :: rest, h => by
    simp only [monoFromB, Bool.and_eq_true, decide_eq_true_eq] at h
    exact ⟨h.1, monoFrom_of_B h.2⟩

/-- The bound: `M / 2^c` for no test; a test `(b, t)` allows `t − 1` values in `[2^c, 2^b)`. -/
def costBound (M c : ℕ) : List (ℕ × ℕ) → ℚ
  | [] => (M : ℚ) / 2 ^ c
  | (b, t) :: rest => ((t - 1 : ℕ) : ℚ) * (1 / 2 ^ c - 1 / 2 ^ b) + costBound M b rest

/-- The step function that majorizes `1/n` on `n ≥ 2^c`. -/
noncomputable def gStep (c n : ℕ) : List (ℕ × ℕ) → ℝ
  | [] => 1 / 2 ^ c
  | (b, _) :: rest => (if n < 2 ^ b then (1 / 2 ^ c - 1 / 2 ^ b : ℝ) else 0) + gStep b n rest

theorem gStep_of_lt {c n : ℕ} : ∀ {tests : List (ℕ × ℕ)}, MonoFrom c tests → n < 2 ^ c →
    gStep c n tests = 1 / 2 ^ c := by
  intro tests
  induction tests generalizing c with
  | nil => intro _ _; rfl
  | cons bt rest ih =>
    obtain ⟨b, t⟩ := bt
    intro hm hn
    have hcb : c ≤ b := hm.1
    have hnb : n < 2 ^ b := lt_of_lt_of_le hn (Nat.pow_le_pow_right (by norm_num) hcb)
    simp only [gStep, ite_eq_left_of_eq_true _ _ (eq_true hnb), ih hm.2 hnb]
    ring

theorem inv_le_gStep {c n : ℕ} : ∀ {tests : List (ℕ × ℕ)}, MonoFrom c tests → 2 ^ c ≤ n →
    (1 : ℝ) / n ≤ gStep c n tests := by
  intro tests
  induction tests generalizing c with
  | nil =>
    intro _ hn
    have hnR : ((2 : ℝ) ^ c) ≤ n := by exact_mod_cast hn
    exact one_div_le_one_div_of_le (by positivity) hnR
  | cons bt rest ih =>
    obtain ⟨b, t⟩ := bt
    intro hm hn
    simp only [gStep]
    by_cases hnb : n < 2 ^ b
    · rw [ite_eq_left_of_eq_true _ _ (eq_true hnb), gStep_of_lt hm.2 hnb]
      have hnR : ((2 : ℝ) ^ c) ≤ n := by exact_mod_cast hn
      have := one_div_le_one_div_of_le (by positivity) hnR
      linarith
    · rw [ite_eq_right_of_eq_false _ _ (eq_false hnb), zero_add]
      exact ih hm.2 (by omega)

theorem sum_gStep_le {ι : Type*} (s : Finset ι) (n : ι → ℕ) {M : ℕ} (hM : s.card ≤ M) :
    ∀ (tests : List (ℕ × ℕ)) (c : ℕ), MonoFrom c tests →
      (∀ bt ∈ tests, (s.filter (fun i => n i < 2 ^ bt.1)).card ≤ bt.2 - 1) →
      ∑ i ∈ s, gStep c (n i) tests ≤ (costBound M c tests : ℝ) := by
  intro tests
  induction tests with
  | nil =>
    intro c _ _
    simp only [gStep, costBound, sum_const, nsmul_eq_mul]
    push_cast
    have hMR : (s.card : ℝ) ≤ M := by exact_mod_cast hM
    rw [mul_one_div]
    exact div_le_div_of_nonneg_right hMR (by positivity)
  | cons bt rest ih =>
    obtain ⟨b, t⟩ := bt
    intro c hm hcnt
    simp only [gStep, costBound, sum_add_distrib]
    have h1 : ∑ i ∈ s, (if n i < 2 ^ b then (1 / 2 ^ c - 1 / 2 ^ b : ℝ) else 0) =
        ((s.filter (fun i => n i < 2 ^ b)).card : ℝ) * (1 / 2 ^ c - 1 / 2 ^ b) := by
      rw [← sum_filter, sum_const, nsmul_eq_mul]
    have hw : (0 : ℝ) ≤ 1 / 2 ^ c - 1 / 2 ^ b := by
      have : ((2 : ℝ) ^ c) ≤ 2 ^ b := pow_le_pow_right₀ (by norm_num) hm.1
      have := one_div_le_one_div_of_le (by positivity) this
      linarith
    have hc : ((s.filter (fun i => n i < 2 ^ b)).card : ℝ) ≤ ((t - 1 : ℕ) : ℝ) := by
      exact_mod_cast hcnt (b, t) (List.mem_cons_self ..)
    have h2 := ih b hm.2 (fun bt' h' => hcnt bt' (List.mem_cons_of_mem _ h'))
    rw [h1]
    push_cast
    nlinarith

/-- **Upper side.** With all values at least `2^c` and the counts of the tests,
`∑ 1/(n i) ≤ costBound M c tests`. -/
theorem sum_inv_le_costBound {ι : Type*} (s : Finset ι) (n : ι → ℕ) {M c : ℕ}
    (tests : List (ℕ × ℕ)) (hm : MonoFrom c tests) (hM : s.card ≤ M)
    (hlow : ∀ i ∈ s, 2 ^ c ≤ n i)
    (hcnt : ∀ bt ∈ tests, (s.filter (fun i => n i < 2 ^ bt.1)).card ≤ bt.2 - 1) :
    ∑ i ∈ s, (1 : ℝ) / n i ≤ (costBound M c tests : ℝ) :=
  le_trans (sum_le_sum (fun i hi => inv_le_gStep hm (hlow i hi)))
    (sum_gStep_le s n hM tests c hm hcnt)

/-! ### Lower side: Farey neighbours without coprimality -/

/-- **Farey lower bound.** If `c/e < δ < a/b` with `a e − b c = 1`, `K < b + e` and `K δ < p`,
then `a − b δ ≤ p − K δ`. -/
theorem farey_lower {a b c e p K : ℕ} {δ : ℝ} (hdet : (a : ℤ) * e - b * c = 1)
    (hab : (b : ℝ) * δ < a) (hce : (c : ℝ) < e * δ) (hpK : (K : ℝ) * δ < p) (hK : K < b + e) :
    (a : ℝ) - b * δ ≤ p - K * δ := by
  set u : ℤ := (p : ℤ) * e - (K : ℤ) * c with hu
  set v : ℤ := (a : ℤ) * K - (b : ℤ) * p with hv
  have hp_eq : (p : ℤ) = u * a + v * c := by
    have : (p : ℤ) = p * ((a : ℤ) * e - b * c) := by rw [hdet, mul_one]
    rw [hu, hv]; linear_combination this
  have hK_eq : (K : ℤ) = u * b + v * e := by
    have : (K : ℤ) = K * ((a : ℤ) * e - b * c) := by rw [hdet, mul_one]
    rw [hu, hv]; linear_combination this
  have hδ0 : 0 ≤ δ := by
    by_contra h
    push Not at h
    have : (e : ℝ) * δ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg _) h.le
    have : (0 : ℝ) ≤ c := Nat.cast_nonneg _
    linarith
  have he : (0 : ℝ) < e := by
    by_contra h
    push Not at h
    have he0 : (e : ℝ) = 0 := le_antisymm h (Nat.cast_nonneg _)
    rw [he0, zero_mul] at hce
    have : (0 : ℝ) ≤ c := Nat.cast_nonneg _
    linarith
  -- `u ≥ 1`
  have huR : (u : ℝ) = (p : ℝ) * e - (K : ℝ) * c := by rw [hu]; push_cast; ring
  have hu_pos : (0 : ℝ) < u := by
    rw [huR]
    have h1 : (K : ℝ) * δ * e < (p : ℝ) * e := mul_lt_mul_of_pos_right hpK he
    have h2 : (K : ℝ) * c ≤ (K : ℝ) * (e * δ) :=
      mul_le_mul_of_nonneg_left hce.le (Nat.cast_nonneg _)
    nlinarith
  have hu1 : (1 : ℤ) ≤ u := by
    have : (0 : ℤ) < u := by exact_mod_cast hu_pos
    omega
  -- `v ≤ 0`
  have hv0 : v ≤ 0 := by
    by_contra h
    push Not at h
    have hv1 : (1 : ℤ) ≤ v := h
    have hb0 : (0 : ℤ) ≤ b := Nat.cast_nonneg _
    have he0 : (0 : ℤ) ≤ e := Nat.cast_nonneg _
    have h1 : (b : ℤ) ≤ u * b := le_mul_of_one_le_left hb0 hu1
    have h2 : (e : ℤ) ≤ v * e := le_mul_of_one_le_left he0 hv1
    have : (b : ℤ) + e ≤ K := by rw [hK_eq]; linarith
    omega
  have hpR : (p : ℝ) = (u : ℝ) * a + (v : ℝ) * c := by exact_mod_cast hp_eq
  have hKR : (K : ℝ) = (u : ℝ) * b + (v : ℝ) * e := by exact_mod_cast hK_eq
  have hdiff : (p : ℝ) - K * δ = (u : ℝ) * (a - b * δ) + (v : ℝ) * (c - e * δ) := by
    rw [hpR, hKR]; ring
  have hu1R : (1 : ℝ) ≤ u := by exact_mod_cast hu1
  have hv0R : (v : ℝ) ≤ 0 := by exact_mod_cast hv0
  have hA : 0 < (a : ℝ) - b * δ := by linarith
  have hC : (c : ℝ) - e * δ < 0 := by linarith
  have t1 : (a : ℝ) - b * δ ≤ (u : ℝ) * (a - b * δ) := le_mul_of_one_le_left hA.le hu1R
  have t2 : 0 ≤ (v : ℝ) * (c - e * δ) := mul_nonneg_of_nonpos_of_nonpos hv0R hC.le
  linarith

end MCycles.R2
