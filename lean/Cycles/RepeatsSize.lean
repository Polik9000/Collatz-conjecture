import Cycles.RepeatsCore

/-!
# Size bounds for a cycle of `T` (T0028; Lemmas V and M of T0016 in multiplicative form)

For a cycle `X i = T^[i] x₀` of length `k` with `x` odd steps per period (`x = ones 0 k`):

* `X (s+i) · 2^i ≥ X s · 3^{#odd steps in [s, s+i)}` (each odd step multiplies by at least `3/2`);
* hence `X t · 2^x ≤ X s · 2^k` for all `s, t` ("the walk over a period"), so
  `X_max ≤ X_min · 2^{k−x}`;
* with `m ≤ X j` for all `j`: `2^k · m^x ≤ (3m + 1)^x`, i.e. `2^k/3^x ≤ (1 + 1/(3m))^x`;
* `3^x ≤ 2^k`.
-/

namespace Cycles.Repeats

open Collatz Finset

/-- Number of odd steps among positions `s, s+1, …, s+n-1`. -/
def ones (x₀ s n : ℕ) : ℕ := ((range n).filter (fun j => par x₀ (s + j) = 1)).card

theorem ones_zero (x₀ s : ℕ) : ones x₀ s 0 = 0 := by simp [ones]

theorem ones_succ (x₀ s n : ℕ) :
    ones x₀ s (n + 1) = ones x₀ s n + if par x₀ (s + n) = 1 then 1 else 0 := by
  unfold ones
  rw [range_add_one, filter_insert]
  split_ifs with h
  · rw [card_insert_of_notMem (by simp)]
  · rfl

theorem ones_add (x₀ s i : ℕ) : ∀ j, ones x₀ s (i + j) = ones x₀ s i + ones x₀ (s + i) j := by
  intro j
  induction j with
  | zero => simp [ones_zero]
  | succ j ih => rw [← add_assoc, ones_succ, ih, ones_succ, add_assoc s i j]; ring

theorem ones_le (x₀ s : ℕ) : ∀ n, ones x₀ s n ≤ n := by
  intro n
  induction n with
  | zero => simp [ones_zero]
  | succ n ih => rw [ones_succ]; split_ifs <;> omega

theorem par_lt_two (y t : ℕ) : par y t < 2 := Nat.mod_lt _ (by norm_num)

variable {x₀ k : ℕ}

theorem Cyc.iter_per (hc : Cyc x₀ k) (i : ℕ) : T^[i + k] x₀ = T^[i] x₀ := by
  rw [Function.iterate_add_apply, hc.per]

theorem Cyc.par_per (hc : Cyc x₀ k) (i : ℕ) : par x₀ (i + k) = par x₀ i := by
  unfold par; rw [hc.iter_per]

theorem Cyc.iter_mod (hc : Cyc x₀ k) (i : ℕ) : T^[i] x₀ = T^[i % k] x₀ := by
  conv_lhs => rw [← Nat.mod_add_div i k]
  induction i / k with
  | zero => simp
  | succ q ih => rw [Nat.mul_succ, ← add_assoc, hc.iter_per, ih]

/-- Every window of length `k` contains the same number of odd steps. -/
theorem Cyc.ones_window (hc : Cyc x₀ k) : ∀ s, ones x₀ s k = ones x₀ 0 k := by
  intro s
  induction s with
  | zero => rfl
  | succ s ih =>
    have h1 := ones_add x₀ s 1 k
    have h2 := ones_add x₀ s k 1
    rw [add_comm 1 k] at h1
    rw [h1] at h2
    have h3 : ones x₀ (s + k) 1 = ones x₀ s 1 := by
      simp only [ones, range_one, filter_singleton, add_zero]
      rw [add_comm s k, add_comm k s, hc.par_per]
    rw [h3] at h2
    rw [← ih]; omega

/-- One step: `2 · X(j+1) ≥ 3 X j` on an odd step, `2 · X(j+1) = X j` on an even step. -/
theorem step_lower (y : ℕ) : y * (if y % 2 = 1 then 3 else 1) ≤ 2 * T y := by
  unfold T
  split_ifs with h1 h2 h2 <;> omega

theorem step_upper {m y : ℕ} (hm : m ≤ y) :
    2 * T y * (if y % 2 = 1 then m else 1) ≤ y * (if y % 2 = 1 then 3 * m + 1 else 1) := by
  unfold T
  split_ifs with h1 h2 h2
  · omega
  · omega
  · have : 2 * ((3 * y + 1) / 2) = 3 * y + 1 := by omega
    rw [this]; nlinarith
  · omega

/-- `X (s+i) · 2^i ≥ X s · 3^{ones s i}`. -/
theorem lower_chain (x₀ s : ℕ) : ∀ i, T^[s] x₀ * 3 ^ ones x₀ s i ≤ T^[s + i] x₀ * 2 ^ i := by
  intro i
  induction i with
  | zero => simp [ones_zero]
  | succ i ih =>
    rw [ones_succ, pow_add, pow_succ, ← add_assoc, Function.iterate_succ_apply']
    have hs := step_lower (T^[s + i] x₀)
    have hp : par x₀ (s + i) = T^[s + i] x₀ % 2 := rfl
    rw [hp]
    split_ifs with h
    · simp only [h, ite_true] at hs
      simp only [pow_one]
      calc T^[s] x₀ * (3 ^ ones x₀ s i * 3) = (T^[s] x₀ * 3 ^ ones x₀ s i) * 3 := by ring
        _ ≤ (T^[s + i] x₀ * 2 ^ i) * 3 := Nat.mul_le_mul_right _ ih
        _ = (T^[s + i] x₀ * 3) * 2 ^ i := by ring
        _ ≤ (2 * T (T^[s + i] x₀)) * 2 ^ i := Nat.mul_le_mul_right _ hs
        _ = T (T^[s + i] x₀) * (2 ^ i * 2) := by ring
    · have h' : ¬ (T^[s + i] x₀ % 2 = 1) := h
      simp only [h', ite_false, mul_one] at hs
      simp only [pow_zero, mul_one]
      calc T^[s] x₀ * 3 ^ ones x₀ s i ≤ T^[s + i] x₀ * 2 ^ i := ih
        _ ≤ (2 * T (T^[s + i] x₀)) * 2 ^ i := Nat.mul_le_mul_right _ hs
        _ = T (T^[s + i] x₀) * (2 ^ i * 2) := by ring

/-- `X (s+i) · 2^i · m^{ones s i} ≤ X s · (3m+1)^{ones s i}` when `m` is below every value. -/
theorem upper_chain (x₀ s m : ℕ) (hm : ∀ j, m ≤ T^[j] x₀) :
    ∀ i, T^[s + i] x₀ * 2 ^ i * m ^ ones x₀ s i ≤ T^[s] x₀ * (3 * m + 1) ^ ones x₀ s i := by
  intro i
  induction i with
  | zero => simp [ones_zero]
  | succ i ih =>
    rw [ones_succ, ← add_assoc, Function.iterate_succ_apply']
    have hs := step_upper (hm (s + i))
    have hp : par x₀ (s + i) = T^[s + i] x₀ % 2 := rfl
    rw [hp]
    split_ifs with h
    · simp only [h, ite_true] at hs
      rw [pow_succ, pow_succ, pow_succ]
      calc T (T^[s + i] x₀) * (2 ^ i * 2) * (m ^ ones x₀ s i * m)
          = (2 * T (T^[s + i] x₀) * m) * (2 ^ i * m ^ ones x₀ s i) := by ring
        _ ≤ (T^[s + i] x₀ * (3 * m + 1)) * (2 ^ i * m ^ ones x₀ s i) :=
          Nat.mul_le_mul_right _ hs
        _ = (T^[s + i] x₀ * 2 ^ i * m ^ ones x₀ s i) * (3 * m + 1) := by ring
        _ ≤ (T^[s] x₀ * (3 * m + 1) ^ ones x₀ s i) * (3 * m + 1) := Nat.mul_le_mul_right _ ih
        _ = T^[s] x₀ * ((3 * m + 1) ^ ones x₀ s i * (3 * m + 1)) := by ring
    · have h' : ¬ (T^[s + i] x₀ % 2 = 1) := h
      simp only [h', ite_false, mul_one] at hs
      simp only [add_zero]
      rw [pow_succ]
      calc T (T^[s + i] x₀) * (2 ^ i * 2) * m ^ ones x₀ s i
          = (2 * T (T^[s + i] x₀)) * (2 ^ i * m ^ ones x₀ s i) := by ring
        _ ≤ T^[s + i] x₀ * (2 ^ i * m ^ ones x₀ s i) := Nat.mul_le_mul_right _ hs
        _ = T^[s + i] x₀ * 2 ^ i * m ^ ones x₀ s i := by ring
        _ ≤ _ := ih

/-- **Walk bound over a period:** `X t · 2^x ≤ X s · 2^k` for `t = s + i`, `i ≤ k`. -/
theorem Cyc.walk (hc : Cyc x₀ k) (s i : ℕ) (hi : i ≤ k) :
    T^[s + i] x₀ * 2 ^ ones x₀ 0 k ≤ T^[s] x₀ * 2 ^ k := by
  have hl := lower_chain x₀ (s + i) (k - i)
  rw [show s + i + (k - i) = s + k by omega, hc.iter_per s] at hl
  have hw : ones x₀ s i + ones x₀ (s + i) (k - i) = ones x₀ 0 k := by
    rw [← ones_add, show i + (k - i) = k by omega, hc.ones_window]
  have ho : ones x₀ s i ≤ i := ones_le _ _ _
  set o := ones x₀ s i
  set r := ones x₀ (s + i) (k - i)
  have h23 : 2 ^ r ≤ 3 ^ r := Nat.pow_le_pow_left (by norm_num) r
  have h2o : 2 ^ o ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) ho
  rw [← hw, pow_add]
  calc T^[s + i] x₀ * (2 ^ o * 2 ^ r)
      ≤ T^[s + i] x₀ * (2 ^ i * 3 ^ r) :=
        Nat.mul_le_mul_left _ (Nat.mul_le_mul h2o h23)
    _ = (T^[s + i] x₀ * 3 ^ r) * 2 ^ i := by ring
    _ ≤ (T^[s] x₀ * 2 ^ (k - i)) * 2 ^ i := Nat.mul_le_mul_right _ hl
    _ = T^[s] x₀ * 2 ^ k := by
        rw [mul_assoc, ← pow_add, show k - i + i = k by omega]

/-- **Lemma M (multiplicative):** `2^k · m^x ≤ (3m+1)^x`. -/
theorem Cyc.lemmaM (hc : Cyc x₀ k) (hx₀ : 0 < x₀) {m : ℕ} (hm : ∀ j, m ≤ T^[j] x₀) :
    2 ^ k * m ^ ones x₀ 0 k ≤ (3 * m + 1) ^ ones x₀ 0 k := by
  have h := upper_chain x₀ 0 m hm k
  simp only [zero_add, Function.iterate_zero, id] at h
  rw [hc.per] at h
  have : x₀ * (2 ^ k * m ^ ones x₀ 0 k) ≤ x₀ * (3 * m + 1) ^ ones x₀ 0 k := by
    calc x₀ * (2 ^ k * m ^ ones x₀ 0 k) = x₀ * 2 ^ k * m ^ ones x₀ 0 k := by ring
      _ ≤ _ := h
  exact Nat.le_of_mul_le_mul_left this hx₀

/-- `3^x ≤ 2^k`. -/
theorem Cyc.three_pow_le (hc : Cyc x₀ k) (hx₀ : 0 < x₀) : 3 ^ ones x₀ 0 k ≤ 2 ^ k := by
  have h := lower_chain x₀ 0 k
  simp only [zero_add, Function.iterate_zero, id] at h
  rw [hc.per] at h
  exact Nat.le_of_mul_le_mul_left h hx₀

end Cycles.Repeats
