import Mathlib

/-!
# Theorem L (T0020) for `3x + 1`: the two core inequalities (T0022)

Data: `x a : ℕ → ℕ`, `u ≥ 1`, `3 x_k + 1 = 2^{a_k} x_{k+1}` for `k < u`, `x_u = x_0`, every `x_k`
odd, `x_0 ≤ x_k` (`x_0` is the minimum) and `1 < x_0`. Write `τ_k = 2^{a_0+…+a_{k-1}} / 3^k`,
`E = τ_u = 2^n / 3^u`, `N` = number of runs of the letter `1` in `a_0 … a_{u-1}` (`runs a (u-1)`),
`α = log 3 / log 2`, `ℓ = log (x_0 E + 1)`. Then

* (L0) `a_0 = 1` and `a_{u-1} ≥ 2`;
* (L1) `x_0 (E − 1) ≤ 2 N E`;
* (L3) `u (2 log 2 − log 3) ≤ ℓ · Σ_{j<N} α^j + log E`.

(L1): Böhm–Sontacchi `x_0 E = x_0 + (1/3) Σ_{k<u} τ_k`, `τ_k ≤ E` (from `x_k ≥ x_0`), and a
summation by parts: `τ_k = 3(τ_k − τ_{k+1})` on a letter `1`, `τ_k ≤ 3(τ_{k+1} − τ_k)` on a letter
`≥ 2`. (L3): with `ν_k = v₂(x_k + 1)` (a letter `1` lowers `ν` by one, a letter `≥ 2` has `ν = 1`,
`2^{ν_k} ≤ x_k + 1`), the "peak height" `h_k + (ν_k − 1)(α − 1) log 2` and the "committed ones"
`#1(a_0…a_{k-1}) + ν_k − 1` are controlled by `α^{runs}` (one induction over `k`), and the height
balance `h_u = −log E` closes the bound.
-/

namespace Cycles.RunsOne

open Finset Real

/-- Partial exponent sums `A k = a 0 + … + a (k-1)`. -/
def A (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => A a k + a k

/-- Number of letters `1` among `a 0, …, a (k-1)`. -/
def ones (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => ones a k + if a k = 1 then 1 else 0

/-- Number of (linear) run starts `j ≤ k` of the letter `1`: `a j = 1` and (`j = 0` or `2 ≤ a (j-1)`). -/
def runs (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => if a 0 = 1 then 1 else 0
  | k + 1 => runs a k + if 2 ≤ a k ∧ a (k + 1) = 1 then 1 else 0

/-- `τ k = 2^{A k} / 3^k`. -/
noncomputable def tau (a : ℕ → ℕ) (k : ℕ) : ℝ := (2 : ℝ) ^ A a k / 3 ^ k

theorem tau_zero (a : ℕ → ℕ) : tau a 0 = 1 := by simp [tau, A]

theorem tau_pos (a : ℕ → ℕ) (k : ℕ) : 0 < tau a k := by unfold tau; positivity

theorem tau_succ (a : ℕ → ℕ) (k : ℕ) : tau a (k + 1) = tau a k * 2 ^ a k / 3 := by
  unfold tau
  rw [A, pow_add, pow_succ]
  field_simp

/-- The hypotheses: a cycle of `x ↦ (3x + 1)/2^{a}` through odd numbers, started at its minimum. -/
structure Hyp (x a : ℕ → ℕ) (u : ℕ) : Prop where
  pos : 0 < u
  step : ∀ k < u, 3 * x k + 1 = 2 ^ a k * x (k + 1)
  cyc : x u = x 0
  odd : ∀ k ≤ u, x k % 2 = 1
  min : ∀ k ≤ u, x 0 ≤ x k
  big : 1 < x 0

variable {x a : ℕ → ℕ} {u : ℕ}

theorem Hyp.a_pos (h : Hyp x a u) {k : ℕ} (hk : k < u) : 1 ≤ a k := by
  by_contra h0
  have e := h.step k hk
  have h1 := h.odd k hk.le
  have h2 := h.odd (k + 1) hk
  rw [show a k = 0 by omega, pow_zero, one_mul] at e
  omega

/-- (L0), first half: the letter at the minimum is `1`. -/
theorem Hyp.a_zero (h : Hyp x a u) : a 0 = 1 := by
  have e := h.step 0 h.pos
  rw [zero_add] at e
  have hm := h.min 1 h.pos
  have ha := h.a_pos h.pos
  have hb := h.big
  by_contra hne
  have h2 : 2 ≤ a 0 := by omega
  have h4 : 4 * x 1 ≤ 2 ^ a 0 * x 1 := by
    have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) h2
    exact Nat.mul_le_mul_right _ (by simpa using this)
  omega

/-- (L0), second half: the letter before the minimum is `≥ 2`. -/
theorem Hyp.a_last (h : Hyp x a u) : 2 ≤ a (u - 1) := by
  have hu := h.pos
  have e := h.step (u - 1) (by omega)
  rw [show u - 1 + 1 = u by omega, h.cyc] at e
  have hm := h.min (u - 1) (by omega)
  have ha := h.a_pos (show u - 1 < u by omega)
  by_contra hlt
  rw [show a (u - 1) = 1 by omega, pow_one] at e
  omega

theorem Hyp.x0_pos (h : Hyp x a u) : (0 : ℝ) < x 0 := by
  have := h.big; exact_mod_cast (by omega : 0 < x 0)

/-- Böhm–Sontacchi, partial form: `x_k τ_k = x_0 + (1/3) Σ_{j<k} τ_j`. -/
theorem Hyp.q_eq (h : Hyp x a u) :
    ∀ k ≤ u, (x k : ℝ) * tau a k = x 0 + (∑ j ∈ range k, tau a j) / 3 := by
  intro k
  induction k with
  | zero => intro _; simp [tau_zero]
  | succ k ih =>
    intro hk
    have ih' := ih (by omega)
    have e := h.step k (by omega)
    have eR : (3 : ℝ) * x k + 1 = 2 ^ a k * x (k + 1) := by exact_mod_cast e
    rw [sum_range_succ, tau_succ]
    linear_combination ih' - (tau a k / 3) * eR

/-- Böhm–Sontacchi: `x_0 E = x_0 + (1/3) Σ_{j<u} τ_j`. -/
theorem Hyp.bs (h : Hyp x a u) : (x 0 : ℝ) * tau a u = x 0 + (∑ j ∈ range u, tau a j) / 3 := by
  have := h.q_eq u le_rfl
  rwa [h.cyc] at this

theorem Hyp.xtau_le (h : Hyp x a u) {k : ℕ} (hk : k ≤ u) :
    (x k : ℝ) * tau a k ≤ x 0 * tau a u := by
  rw [h.q_eq k hk, h.bs]
  have : ∑ j ∈ range k, tau a j ≤ ∑ j ∈ range u, tau a j :=
    sum_le_sum_of_subset_of_nonneg (range_mono hk) (fun j _ _ => (tau_pos a j).le)
  linarith

/-- `τ_k ≤ E`, i.e. `2^{-H_k} ≤ e^Λ` (uses `x_k ≥ x_0`). -/
theorem Hyp.tau_le (h : Hyp x a u) {k : ℕ} (hk : k ≤ u) : tau a k ≤ tau a u := by
  have h1 := h.xtau_le hk
  have h2 : (x 0 : ℝ) ≤ x k := by exact_mod_cast h.min k hk
  have h0 := h.x0_pos
  have := tau_pos a k
  nlinarith

theorem Hyp.one_le_E (h : Hyp x a u) : 1 ≤ tau a u := by
  have := h.tau_le (Nat.zero_le u); rwa [tau_zero] at this

theorem runs_succ_cast (a : ℕ → ℕ) (k : ℕ) :
    (runs a (k + 1) : ℝ) = runs a k + if 2 ≤ a k ∧ a (k + 1) = 1 then 1 else 0 := by
  simp only [runs]; push_cast; rfl

/-- The summation by parts behind (L1). -/
theorem Hyp.L1_inv (h : Hyp x a u) : ∀ k, k + 1 ≤ u →
    (∑ j ∈ range (k + 1), tau a j) + 3 * (if a k = 1 then tau a (k + 1) else - tau a (k + 1)) ≤
      3 + 6 * ((runs a k : ℝ) - 1) * tau a u := by
  intro k
  induction k with
  | zero =>
    intro _
    have h0 := h.a_zero
    rw [sum_range_one, tau_succ, tau_zero, ite_eq_left h0, h0]
    simp [runs, h0]
    norm_num
  | succ k ih =>
    intro hk
    have ih' := ih (by omega)
    have hak := h.a_pos (show k < u by omega)
    have hak1 := h.a_pos (show k + 1 < u by omega)
    have hτ1 := tau_pos a (k + 1)
    have hE := h.tau_le (show k + 1 ≤ u by omega)
    have hts := tau_succ a (k + 1)
    have hr := runs_succ_cast a k
    rw [sum_range_succ, hr]
    by_cases h1 : a (k + 1) = 1
    · rw [h1, pow_one] at hts
      rw [ite_eq_left h1]
      by_cases h0 : a k = 1
      · rw [ite_eq_left h0] at ih'
        rw [ite_eq_right (by omega)]
        linarith
      · rw [ite_eq_right h0] at ih'
        rw [ite_eq_left ⟨by omega, h1⟩]
        linarith
    · have h2 : 2 ≤ a (k + 1) := by omega
      have h4 : (4 : ℝ) ≤ 2 ^ a (k + 1) := by
        have := pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2) h2
        norm_num at this ⊢; linarith
      have hgrow : 4 * tau a (k + 1) ≤ 3 * tau a (k + 2) := by
        rw [hts]
        have := mul_le_mul_of_nonneg_left h4 hτ1.le
        linarith
      rw [ite_eq_right h1, ite_eq_right (by omega)]
      by_cases h0 : a k = 1
      · rw [ite_eq_left h0] at ih'
        linarith
      · rw [ite_eq_right h0] at ih'
        linarith

/-- **(L1)** `x_0 (E − 1) ≤ 2 N E`. -/
theorem Hyp.L1 (h : Hyp x a u) :
    (x 0 : ℝ) * (tau a u - 1) ≤ 2 * runs a (u - 1) * tau a u := by
  have hu := h.pos
  have hinv := h.L1_inv (u - 1) (by omega)
  rw [show u - 1 + 1 = u by omega] at hinv
  have hl := h.a_last
  rw [ite_eq_right (by omega)] at hinv
  have hE1 := h.one_le_E
  have hbs := h.bs
  nlinarith

/-! ### The 2-adic run length `ν_k = v₂(x_k + 1)` -/

/-- `ν k = v₂(x k + 1)`. -/
def nu (x : ℕ → ℕ) (k : ℕ) : ℕ := padicValNat 2 (x k + 1)

theorem Hyp.nu_pos (h : Hyp x a u) {k : ℕ} (hk : k ≤ u) : 1 ≤ nu x k := by
  have := h.odd k hk
  exact one_le_padicValNat_of_dvd (by omega) (by omega)

theorem Hyp.nu_one (h : Hyp x a u) {k : ℕ} (hk : k < u) (h1 : a k = 1) :
    nu x k = nu x (k + 1) + 1 := by
  have e := h.step k hk
  rw [h1, pow_one] at e
  have e2 : 3 * (x k + 1) = 2 * (x (k + 1) + 1) := by omega
  have hv := congrArg (padicValNat 2) e2
  have h3 : padicValNat 2 3 = 0 := padicValNat.eq_zero_of_not_dvd (by norm_num)
  rw [padicValNat.mul (by norm_num) (by omega), padicValNat.mul (by norm_num) (by omega), h3,
    padicValNat_self] at hv
  unfold nu; omega

theorem Hyp.nu_two (h : Hyp x a u) {k : ℕ} (hk : k < u) (h2 : 2 ≤ a k) : nu x k = 1 := by
  have e := h.step k hk
  have hpow : 2 ^ a k = 4 * 2 ^ (a k - 2) := by
    rw [show (4 : ℕ) = 2 ^ 2 by norm_num, ← pow_add]; congr 1; omega
  rw [hpow, mul_assoc] at e
  have hodd := h.odd k hk.le
  obtain ⟨m, hm⟩ : ∃ m, x k + 1 = 2 * m ∧ m % 2 = 1 := ⟨(x k + 1) / 2, by omega, by omega⟩
  unfold nu
  rw [hm.1, padicValNat.mul (by norm_num) (by omega), padicValNat_self,
    padicValNat.eq_zero_of_not_dvd (by omega)]

theorem two_pow_nu_le (x : ℕ → ℕ) (k : ℕ) : (2 : ℝ) ^ nu x k ≤ x k + 1 := by
  have hd : 2 ^ nu x k ∣ x k + 1 := pow_padicValNat_dvd
  have := Nat.le_of_dvd (by omega) hd
  exact_mod_cast this

/-! ### Heights -/

/-- The height `h_k = k log 3 − A_k log 2 = −log τ_k`. -/
noncomputable def hgt (a : ℕ → ℕ) (k : ℕ) : ℝ := - Real.log (tau a k)

theorem hgt_zero (a : ℕ → ℕ) : hgt a 0 = 0 := by simp [hgt, tau_zero]

theorem hgt_succ (a : ℕ → ℕ) (k : ℕ) :
    hgt a (k + 1) = hgt a k + Real.log 3 - a k * Real.log 2 := by
  unfold hgt
  rw [tau_succ, Real.log_div (by have := tau_pos a k; positivity) (by norm_num),
    Real.log_mul (tau_pos a k).ne' (by positivity), Real.log_pow]
  ring

/-- `log (x_k + 1) ≤ max(h_k, 0) + ℓ`, `ℓ = log (x_0 E + 1)`. -/
theorem Hyp.log_le (h : Hyp x a u) {k : ℕ} (hk : k ≤ u) :
    Real.log (x k + 1) ≤ max (hgt a k) 0 + Real.log (x 0 * tau a u + 1) := by
  have h1 := h.xtau_le hk
  have hτ := tau_pos a k
  have hxk : (0 : ℝ) ≤ x k := Nat.cast_nonneg _
  have hX : (0 : ℝ) ≤ x 0 * tau a u := by have := tau_pos a u; have := h.x0_pos; positivity
  rcases le_or_gt 1 (tau a k) with ht | ht
  · have : (x k : ℝ) + 1 ≤ x 0 * tau a u + 1 := by nlinarith
    have := Real.log_le_log (by positivity) this
    have := le_max_right (hgt a k) 0
    linarith
  · have hle : (x k : ℝ) + 1 ≤ (x 0 * tau a u + 1) / tau a k := by
      rw [le_div_iff₀ hτ]; nlinarith
    have := Real.log_le_log (by positivity) hle
    rw [Real.log_div (by positivity) hτ.ne'] at this
    have := le_max_left (hgt a k) 0
    unfold hgt at *
    linarith

/-! ### (L3) -/

/-- `α = log 3 / log 2`. -/
noncomputable def alpha : ℝ := Real.log 3 / Real.log 2

/-- `G N = Σ_{j<N} α^j`. -/
noncomputable def G (N : ℕ) : ℝ := ∑ j ∈ range N, alpha ^ j

theorem log_two_pos' : 0 < Real.log 2 := Real.log_pos (by norm_num)

theorem alpha_mul : alpha * Real.log 2 = Real.log 3 := by
  unfold alpha; field_simp [log_two_pos'.ne']

theorem one_le_alpha : 1 ≤ alpha := by
  unfold alpha
  rw [le_div_iff₀ log_two_pos', one_mul]
  exact Real.log_le_log (by norm_num) (by norm_num)

theorem log_three_le : Real.log 3 ≤ 2 * Real.log 2 := by
  rw [← Real.log_rpow (by norm_num)]
  exact Real.log_le_log (by norm_num) (by norm_num)

/-- The invariant of (L3), at every position `k < u`. -/
theorem Hyp.L3_inv (h : Hyp x a u) : ∀ k, k < u →
    max (hgt a k + ((nu x k : ℝ) - 1) * ((alpha - 1) * Real.log 2)) 0 +
        Real.log (x 0 * tau a u + 1) ≤ alpha ^ runs a k * Real.log (x 0 * tau a u + 1) ∧
      ((ones a k : ℝ) + nu x k - 1) * Real.log 2 ≤
        Real.log (x 0 * tau a u + 1) * G (runs a k) := by
  set ℓ := Real.log (x 0 * tau a u + 1) with hℓ
  have hl2 := log_two_pos'
  have hα := one_le_alpha
  have hℓ0 : 0 ≤ ℓ := by
    rw [hℓ]; apply Real.log_nonneg
    have := tau_pos a u; have := h.x0_pos
    have : 0 ≤ (x 0 : ℝ) * tau a u := by positivity
    linarith
  intro k
  induction k with
  | zero =>
    intro hu
    have h0 := h.a_zero
    have hn := h.nu_pos (Nat.zero_le u)
    have hnR : (1 : ℝ) ≤ nu x 0 := by exact_mod_cast hn
    have hlog := h.log_le (Nat.zero_le u)
    rw [hgt_zero, max_eq_left (le_refl 0), zero_add] at hlog
    have hp := two_pow_nu_le x 0
    have hν : (nu x 0 : ℝ) * Real.log 2 ≤ ℓ := by
      have := Real.log_le_log (by positivity) hp
      rw [Real.log_pow] at this
      linarith
    simp only [runs, ite_eq_left h0, pow_one, G, sum_range_one, pow_zero, mul_one, ones, Nat.cast_zero,
      zero_add, hgt_zero]
    have hΨ : 0 ≤ ((nu x 0 : ℝ) - 1) * ((alpha - 1) * Real.log 2) := by
      apply mul_nonneg <;> nlinarith
    rw [max_eq_left hΨ]
    constructor
    · have : ((nu x 0 : ℝ) - 1) * ((alpha - 1) * Real.log 2) ≤ (alpha - 1) * ℓ := by
        have := mul_le_mul_of_nonneg_left hν (by linarith : (0 : ℝ) ≤ alpha - 1)
        nlinarith
      linarith
    · linarith
  | succ k ih =>
    intro hk
    obtain ⟨ihA, ihB⟩ := ih (by omega)
    have hak := h.a_pos (show k < u by omega)
    have hhs := hgt_succ a k
    have hr : runs a (k + 1) = runs a k + if 2 ≤ a k ∧ a (k + 1) = 1 then 1 else 0 := rfl
    have hon : ones a (k + 1) = ones a k + if a k = 1 then 1 else 0 := rfl
    by_cases h1 : a k = 1
    · -- inside a run: nothing changes
      have hn := h.nu_one (show k < u by omega) h1
      rw [ite_eq_right (by omega), add_zero] at hr
      rw [ite_eq_left h1] at hon
      rw [hr, hon]
      rw [h1, Nat.cast_one, one_mul] at hhs
      have hnR : (nu x k : ℝ) = nu x (k + 1) + 1 := by exact_mod_cast hn
      have hα2 := alpha_mul
      have e1 : hgt a (k + 1) + ((nu x (k + 1) : ℝ) - 1) * ((alpha - 1) * Real.log 2) =
          hgt a k + ((nu x k : ℝ) - 1) * ((alpha - 1) * Real.log 2) := by
        rw [hhs, hnR]; linear_combination (-1 : ℝ) * hα2
      rw [e1]
      refine ⟨ihA, ?_⟩
      push_cast
      rw [hnR] at ihB
      linarith
    · have h2 : 2 ≤ a k := by omega
      have hnk := h.nu_two (show k < u by omega) h2
      rw [ite_eq_right h1, add_zero] at hon
      rw [hnk, Nat.cast_one, sub_self, zero_mul, add_zero] at ihA
      rw [hnk, Nat.cast_one] at ihB
      have hdown : hgt a (k + 1) ≤ hgt a k := by
        have : (2 : ℝ) * Real.log 2 ≤ a k * Real.log 2 := by
          have : (2 : ℝ) ≤ a k := by exact_mod_cast h2
          nlinarith
        have := log_three_le
        linarith
      have hn1 := h.nu_pos (show k + 1 ≤ u by omega)
      have hak1 := h.a_pos (show k + 1 < u by omega)
      by_cases h1' : a (k + 1) = 1
      · -- a new run starts at `k + 1`
        rw [ite_eq_left ⟨h2, h1'⟩] at hr
        rw [hr, hon]
        set M := max (hgt a k) 0 + ℓ with hM
        have hlog := h.log_le (show k + 1 ≤ u by omega)
        have hp := two_pow_nu_le x (k + 1)
        have hν : (nu x (k + 1) : ℝ) * Real.log 2 ≤ M := by
          have := Real.log_le_log (by positivity) hp
          rw [Real.log_pow] at this
          have := max_le_max_right 0 hdown
          rw [hM]; linarith
        have hMℓ : ℓ ≤ M := by rw [hM]; have := le_max_right (hgt a k) 0; linarith
        have hΨ : hgt a (k + 1) + ((nu x (k + 1) : ℝ) - 1) * ((alpha - 1) * Real.log 2) ≤
            alpha * M - ℓ := by
          have e3 := mul_le_mul_of_nonneg_left hν (by linarith : (0 : ℝ) ≤ alpha - 1)
          have := le_max_left (hgt a k) 0
          have : 0 ≤ (alpha - 1) * Real.log 2 := by nlinarith
          nlinarith
        have hαM : ℓ ≤ alpha * M := by nlinarith
        constructor
        · have : max (hgt a (k + 1) + ((nu x (k + 1) : ℝ) - 1) * ((alpha - 1) * Real.log 2)) 0 ≤
              alpha * M - ℓ := max_le hΨ (by linarith)
          rw [pow_succ]
          have := mul_le_mul_of_nonneg_left ihA (by linarith : (0 : ℝ) ≤ alpha)
          nlinarith
        · unfold G at ihB ⊢
          rw [sum_range_succ]
          push_cast
          nlinarith
      · -- still in a gap
        have h2' : 2 ≤ a (k + 1) := by omega
        rw [ite_eq_right (by omega), add_zero] at hr
        rw [hr, hon, h.nu_two (show k + 1 < u by omega) h2', Nat.cast_one, sub_self, zero_mul,
          add_zero]
        refine ⟨?_, by linarith⟩
        have := max_le_max_right 0 hdown
        linarith

/-- The height balance `h_k ≤ #1·(α − 1) log 2 − (k − #1)(2 log 2 − log 3)`. -/
theorem Hyp.balance (h : Hyp x a u) : ∀ k ≤ u,
    hgt a k ≤ (ones a k : ℝ) * ((alpha - 1) * Real.log 2) -
      ((k : ℝ) - ones a k) * (2 * Real.log 2 - Real.log 3) := by
  intro k
  induction k with
  | zero => intro _; simp [hgt_zero, ones]
  | succ k ih =>
    intro hk
    have ih' := ih (by omega)
    have hhs := hgt_succ a k
    have hak := h.a_pos (show k < u by omega)
    have hon : ones a (k + 1) = ones a k + if a k = 1 then 1 else 0 := rfl
    have hα2 := alpha_mul
    by_cases h1 : a k = 1
    · rw [hon, ite_eq_left h1]
      rw [h1, Nat.cast_one, one_mul] at hhs
      push_cast
      nlinarith
    · rw [hon, ite_eq_right h1, add_zero]
      have : (2 : ℝ) * Real.log 2 ≤ a k * Real.log 2 := by
        have : (2 : ℝ) ≤ a k := by exact_mod_cast (show 2 ≤ a k by omega)
        nlinarith [log_two_pos']
      push_cast
      nlinarith

/-- **(L3)** `u (2 log 2 − log 3) ≤ ℓ · G N + log E`. -/
theorem Hyp.L3 (h : Hyp x a u) :
    (u : ℝ) * (2 * Real.log 2 - Real.log 3) ≤
      Real.log (x 0 * tau a u + 1) * G (runs a (u - 1)) + Real.log (tau a u) := by
  have hu := h.pos
  have hb := h.balance u le_rfl
  have hinv := (h.L3_inv (u - 1) (by omega)).2
  have hl := h.a_last
  have hon : ones a u = ones a (u - 1) := by
    have : ones a (u - 1 + 1) = ones a (u - 1) + if a (u - 1) = 1 then 1 else 0 := rfl
    rw [show u - 1 + 1 = u by omega, ite_eq_right (by omega)] at this
    exact this
  have hn := h.nu_pos (show u - 1 ≤ u by omega)
  have hnR : (1 : ℝ) ≤ nu x (u - 1) := by exact_mod_cast hn
  have hα2 := alpha_mul
  have hl2 := log_two_pos'
  unfold hgt at hb
  rw [hon] at hb
  nlinarith

end Cycles.RunsOne
