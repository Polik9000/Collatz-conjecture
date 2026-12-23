import Cycles.RunsOneCore
import Cycles.RunsOneLam
import Collatz.Cycles
import Collatz.HercherMinima
import Cycles.TwoRuns

/-!
# No `3x + 1` cycle with at most 80 runs of the letter 1, assuming Bařina's bound (T0022)

A cycle of the Syracuse map `x ↦ (3x + 1)/2^{a(x)}` is given as `u`-periodic data `x, a : ℕ → ℕ`
with `3 x_k + 1 = 2^{a_k} x_{k+1}` and all `x_k` odd. Its *runs of 1* are the maximal cyclic
blocks of the letter `1` in the exponent word `a_0 … a_{u-1}`; their number is
`runsOfOne a u = #{j < u : a_j = 1, a_{j-1} ≥ 2}` (indices mod `u`), which is also the number of
local minima of the odd orbit. Under `hX` (every `1 ≤ n ≤ 2^71` reaches `1` under `T`; Bařina's
verification, an external hypothesis as in T0007) every nontrivial positive cycle has at least
81 runs of 1. The class "≤ 80 runs" contains words with arbitrarily many letters `≥ 2` and with
arbitrarily large letters (e.g. `1^p w`, `w` any word over `{2, 3, …}`), so it is incomparable with
the `m`-cycle results.

Proof: rotate to the minimum, Theorem L (`RunsOneCore`: L1 and L3), the numerical exclusion
(`RunsOneLam.exclusion`). `d = 1` enters through `hX` (the minimum is `> 2^71`) and through the
constants of L1/L3 (`2N`, `log(x_0 E + 1)`).
-/

namespace Cycles.RunsOne

open Finset Collatz

variable {x a : ℕ → ℕ} {u : ℕ}

/-- The number of runs of the letter `1` in the cyclic word `a_0 … a_{u-1}`. -/
def runsOfOne (a : ℕ → ℕ) (u : ℕ) : ℕ :=
  ((range u).filter (fun j => a j = 1 ∧ 2 ≤ a (j + u - 1))).card

theorem Hyp.one_lt_E (h : Hyp x a u) : 1 < tau a u := by
  have hbs := h.bs
  have hS : 0 < ∑ j ∈ range u, tau a j :=
    sum_pos (fun j _ => tau_pos a j) (nonempty_range_iff.mpr h.pos.ne')
  have := h.x0_pos
  nlinarith

theorem alpha_lt : alpha < 158497 / 100000 := by
  have h := (logb_two_three_bounds80).2
  have h2 : ((deltaHi80 : ℚ) : ℝ) < ((158497 / 100000 : ℚ) : ℝ) := by exact_mod_cast deltaHi80_lt
  push_cast at h2
  have : alpha = Real.logb 2 3 := rfl
  rw [this]; linarith

theorem gsum_cast (q : ℚ) : ∀ k, ((gsum q k : ℚ) : ℝ) = ∑ j ∈ range k, ((q : ℝ)) ^ j
  | 0 => by simp [gsum]
  | k + 1 => by rw [gsum, sum_range_succ, ← gsum_cast q k]; push_cast; ring

theorem G_nonneg (N : ℕ) : 0 ≤ G N :=
  sum_nonneg (fun j _ => pow_nonneg (by linarith [one_le_alpha]) j)

theorem G_le {N : ℕ} (hN : N ≤ 80) : G N ≤ ((GHi : ℚ) : ℝ) := by
  have h0 : (0 : ℝ) ≤ alpha := by linarith [one_le_alpha]
  have h1 : G N ≤ G 80 := by
    unfold G
    exact sum_le_sum_of_subset_of_nonneg (range_mono hN) (fun j _ _ => pow_nonneg h0 j)
  have h2 : G 80 ≤ ∑ j ∈ range 80, (((158497 / 100000 : ℚ)) : ℝ) ^ j := by
    unfold G
    refine sum_le_sum (fun j _ => pow_le_pow_left₀ h0 ?_ j)
    push_cast; linarith [alpha_lt]
  have h3 := gsum_cast (158497 / 100000) 80
  have h4 : ((gsum (158497 / 100000) 80 : ℚ) : ℝ) ≤ ((GHi : ℚ) : ℝ) := by exact_mod_cast gsum_le
  linarith

/-- The linear run count is at most the cyclic one (the letter before position `0` is `≥ 2`). -/
theorem runs_le (hpa : ∀ j, a (j + u) = a j) (hl : 2 ≤ a (u - 1)) :
    ∀ k, k < u → runs a k ≤
      ∑ j ∈ range (k + 1), if a j = 1 ∧ 2 ≤ a (j + u - 1) then 1 else 0 := by
  intro k
  induction k with
  | zero =>
    intro _
    rw [sum_range_one]
    simp only [runs, Nat.zero_add]
    split_ifs with h1 h2 <;> simp_all
  | succ k ih =>
    intro hk
    have ih' := ih (by omega)
    rw [sum_range_succ]
    simp only [runs]
    have hp : a (k + 1 + u - 1) = a k := by
      rw [show k + 1 + u - 1 = k + u by omega, hpa]
    rw [hp]
    have : (if 2 ≤ a k ∧ a (k + 1) = 1 then 1 else 0) ≤
        (if a (k + 1) = 1 ∧ 2 ≤ a k then 1 else 0) := by
      split_ifs <;> simp_all
    omega

/-- Rotation does not change `runsOfOne`. -/
theorem runsOfOne_rotate (hpa : ∀ j, a (j + u) = a j) (hu : 0 < u) (i : ℕ) :
    runsOfOne (fun j => a (i + j)) u = runsOfOne a u := by
  unfold runsOfOne
  rw [card_filter, card_filter]
  let g : ℕ → ℕ := fun j => if a j = 1 ∧ 2 ≤ a (j + u - 1) then 1 else 0
  have hper : ∀ j, g (j + u) = g j := by
    intro j
    simp only [g, hpa, show j + u + u - 1 = (j + u - 1) + u by omega]
  have e : ∀ j, (if a (i + j) = 1 ∧ 2 ≤ a (i + (j + u - 1)) then 1 else 0) = g (i + j) := by
    intro j
    simp only [g, show i + (j + u - 1) = i + j + u - 1 by omega]
  rw [sum_congr rfl (fun j _ => e j)]
  exact Collatz.sum_range_rotate g hper i

/-! ### From the Syracuse step to `T` -/

theorem T_halve (y : ℕ) : ∀ j, T^[j] (2 ^ j * y) = y
  | 0 => by simp
  | j + 1 => by
    rw [Function.iterate_succ_apply]
    have e : 2 ^ (j + 1) * y = 2 * (2 ^ j * y) := by ring
    have : T (2 ^ (j + 1) * y) = 2 ^ j * y := by
      rw [e]; unfold T; rw [ite_eq_left (by omega)]; omega
    rw [this]
    exact T_halve y j

theorem T_iter_step {x y a : ℕ} (hx : x % 2 = 1) (ha : 1 ≤ a) (h : 3 * x + 1 = 2 ^ a * y) :
    T^[a] x = y := by
  obtain ⟨b, rfl⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
  rw [Function.iterate_succ_apply]
  have h' : 3 * x + 1 = 2 * (2 ^ b * y) := by rw [h]; ring
  have : T x = 2 ^ b * y := by unfold T; rw [ite_eq_right (by omega)]; omega
  rw [this]
  exact T_halve y b

theorem A_ge (a : ℕ → ℕ) : ∀ k, (∀ j < k, 1 ≤ a j) → k ≤ A a k
  | 0 => fun _ => le_rfl
  | k + 1 => fun h => by
    have := A_ge a k (fun j hj => h j (by omega))
    have := h k (by omega)
    simp only [A]; omega

theorem iterate_A {x a : ℕ → ℕ} (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hodd : ∀ k, x k % 2 = 1) (ha : ∀ k, 1 ≤ a k) : ∀ k, T^[A a k] (x 0) = x k
  | 0 => rfl
  | k + 1 => by
    simp only [A]
    rw [Nat.add_comm, Function.iterate_add_apply, iterate_A hrec hodd ha k]
    exact T_iter_step (hodd k) (ha k) (hrec k)

theorem odd_dvd_four {y : ℕ} (hy : y % 2 = 1) {a : ℕ} (h : 4 = 2 ^ a * y) : y = 1 := by
  have hd : y ∣ 4 := ⟨2 ^ a, by rw [h]; ring⟩
  have hle := Nat.le_of_dvd (by norm_num) hd
  interval_cases y <;> first | rfl | omega

/-! ### The main theorem -/

/-- **No `3x + 1` cycle with at most 80 runs of 1**, assuming only Bařina's verification bound
`2⁷¹` (`hX`): every nontrivial cycle of `x ↦ (3x + 1)/2^{a}` through odd positive integers has at
least 81 maximal runs of the exponent `1`. -/
theorem no_cycle_le_80_runs (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u) (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1) :
    81 ≤ runsOfOne a u := by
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
  -- the minimum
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
  have hcyc' : x' u = x' 0 := by simp only [hx', Nat.add_zero]; exact hper i0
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
  have hH : Hyp x' a' u :=
    { pos := hu
      step := fun k _ => hrec' k
      cyc := hcyc'
      odd := fun k _ => hodd' k
      min := fun k _ => hmin' k
      big := lt_of_le_of_lt (by norm_num) hbig }
  -- Theorem L
  have hL1 := hH.L1
  have hL3 := hH.L3
  have hE1 := hH.one_lt_E
  have hpa' : ∀ j, a' (j + u) = a' j := fun j => by
    simp only [ha', show i0 + (j + u) = (i0 + j) + u by omega, hpa]
  have hN : runs a' (u - 1) ≤ runsOfOne a u := by
    have h1 := runs_le hpa' hH.a_last (u - 1) (by omega)
    rw [show u - 1 + 1 = u by omega, ← card_filter] at h1
    have h1' : runs a' (u - 1) ≤ runsOfOne a' u := h1
    have h2 : runsOfOne a' u = runsOfOne a u := runsOfOne_rotate hpa hu i0
    omega
  by_contra hlt
  push Not at hlt
  have hN80 : runs a' (u - 1) ≤ 80 := by omega
  have hNR : (runs a' (u - 1) : ℝ) ≤ 80 := by exact_mod_cast hN80
  have hE0 : (0 : ℝ) < tau a' u := tau_pos a' u
  have hL1' : (x' 0 : ℝ) * (tau a' u - 1) ≤ 160 * tau a' u := by nlinarith
  have hXR : (2 : ℝ) ^ 71 < x' 0 := by exact_mod_cast hbig
  exact exclusion (A a' u) u hu (x' 0) (G (runs a' (u - 1))) hXR (G_nonneg _) (G_le hN80) hE1
    hL1' hL3

end Cycles.RunsOne

namespace Cycles.RunsOne

open Finset Collatz

/-! ### The Syracuse form -/

theorem stripTwosAux_spec : ∀ fuel n : ℕ, 0 < n → n < 2 ^ fuel →
    n = 2 ^ padicValNat 2 n * Collatz.stripTwosAux fuel n
  | 0, n, _, h => by simp at h; omega
  | fuel + 1, n, h0, h => by
    simp only [Collatz.stripTwosAux]
    split_ifs with hc
    · have hn : n = 2 * (n / 2) := by omega
      have ih := stripTwosAux_spec fuel (n / 2) (by omega) (by rw [pow_succ] at h; omega)
      have hv : padicValNat 2 n = padicValNat 2 (n / 2) + 1 := by
        conv_lhs => rw [hn]
        rw [padicValNat.mul (by norm_num) (by omega), padicValNat_self]; ring
      rw [hv, pow_succ]
      calc n = 2 * (n / 2) := hn
        _ = 2 * (2 ^ padicValNat 2 (n / 2) * Collatz.stripTwosAux fuel (n / 2)) := by rw [← ih]
        _ = _ := by ring
    · have : padicValNat 2 n = 0 := padicValNat.eq_zero_of_not_dvd (by omega)
      rw [this]; ring

/-- `3y + 1 = 2^{ν₂(3y+1)} · syr y`. -/
theorem three_mul_add_one_eq (y : ℕ) : 3 * y + 1 = 2 ^ padicValNat 2 (3 * y + 1) * Collatz.syr y :=
  stripTwosAux_spec (3 * y + 1) (3 * y + 1) (by omega) Nat.lt_two_pow_self

/-- **The Syracuse form.** If the Syracuse orbit of an odd `x ≠ 1` returns to `x` after `u ≥ 1`
steps, its exponent word `ν₂(3 syr^k(x) + 1)`, `k < u`, has at least 81 cyclic runs of the letter
`1` (assuming `hX`). -/
theorem no_syr_cycle_le_80_runs (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u) (hcyc : Collatz.syr^[u] x = x) :
    81 ≤ runsOfOne (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) u := by
  refine no_cycle_le_80_runs hX (fun k => Collatz.syr^[k] x) _ u hu (fun k => ?_) (fun k => ?_)
    (fun k => ?_) (by simpa using hx1)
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

end Cycles.RunsOne
