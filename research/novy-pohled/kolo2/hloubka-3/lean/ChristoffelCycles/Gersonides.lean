import Mathlib

/-!
# Gersonidova věta (1343) pro mocniny 2 a 3 (**cíl 8**)

* `gersonides_plus : 2^k = 3^u + 1 → (k, u) ∈ {(1, 0), (2, 1)}`,
* `gersonides_minus : 3^u = 2^k + 1 → (k, u) ∈ {(1, 1), (3, 2)}`.

Důkaz je elementární (zbytky po dělení 8, 16 a 5):
* `3^u mod 8 ∈ {1, 3}`, proto `2^k = 3^u + 1` nemůže mít `k ≥ 3` (pak `8 ∣ 2^k`);
* `3^u mod 16 ∈ {1, 3, 9, 11}` podle `u mod 4`; když `k ≥ 4`, musí `3^u ≡ 1 (mod 16)`,
  tedy `4 ∣ u`, tedy `3^u = 81^q ≡ 1 (mod 5)` a `5 ∣ 2^k`, spor.
Zbytek jsou malé případy. (Úloha navrhovala moduly 3 a 4 a rozklad na součin; tato cesta
je stejně elementární a v Leanu kratší.)
-/

namespace ChristoffelCycles

theorem three_pow_mod_eight (u : ℕ) : 3 ^ u % 8 = 1 ∨ 3 ^ u % 8 = 3 := by
  induction u with
  | zero => left; rfl
  | succ u ih => rw [pow_succ]; omega

theorem three_pow_mod_sixteen (u : ℕ) :
    3 ^ u % 16 = if u % 4 = 0 then 1 else if u % 4 = 1 then 3 else if u % 4 = 2 then 9 else 11 := by
  induction u with
  | zero => rfl
  | succ u ih =>
    rw [pow_succ]
    split_ifs at ih ⊢ <;> omega

theorem three_pow_mod_five_of_four_dvd (u : ℕ) (h : u % 4 = 0) : 3 ^ u % 5 = 1 := by
  obtain ⟨q, rfl⟩ : ∃ q, u = 4 * q := ⟨u / 4, by omega⟩
  rw [pow_mul, Nat.pow_mod]
  norm_num

theorem u_small {u N : ℕ} (h : 3 ^ u ≤ N) (hN : N < 27) : u < 3 := by
  by_contra hu
  have := Nat.pow_le_pow_right (show 3 > 0 by norm_num) (show 3 ≤ u by omega)
  omega

/-- **Gersonides, strana `2^k > 3^u`:** `2^k - 3^u = 1` jen pro `(k, u) = (1, 0), (2, 1)`. -/
theorem gersonides_plus {k u : ℕ} (h : 2 ^ k = 3 ^ u + 1) :
    (k = 1 ∧ u = 0) ∨ (k = 2 ∧ u = 1) := by
  have h8 := three_pow_mod_eight u
  have hk : k ≤ 2 := by
    by_contra hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 3 := ⟨k - 3, by omega⟩
    rw [pow_add] at h
    omega
  have hu := u_small (u := u) (N := 2 ^ k) (by omega) (by interval_cases k <;> norm_num)
  interval_cases k <;> interval_cases u <;> simp_all

/-- **Gersonides, strana `3^u > 2^k`:** `3^u - 2^k = 1` jen pro `(k, u) = (1, 1), (3, 2)`. -/
theorem gersonides_minus {k u : ℕ} (h : 3 ^ u = 2 ^ k + 1) :
    (k = 1 ∧ u = 1) ∨ (k = 3 ∧ u = 2) := by
  have hk : k ≤ 3 := by
    by_contra hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 4 := ⟨k - 4, by omega⟩
    have h16 := three_pow_mod_sixteen u
    have h4 : u % 4 = 0 := by
      rw [h, pow_add] at h16
      split_ifs at h16 with h0 h1 h2 <;> omega
    have h5 := three_pow_mod_five_of_four_dvd u h4
    rw [h] at h5
    have : 5 ∣ 2 ^ (j + 4) := by omega
    have := (Nat.Prime.dvd_of_dvd_pow (by norm_num : Nat.Prime 5) this)
    omega
  have hu := u_small (u := u) (N := 2 ^ k + 1) (by omega) (by interval_cases k <;> norm_num)
  interval_cases k <;> interval_cases u <;> simp_all

/-- Celočíselné znění pro `D = 2^k - 3^u`. -/
theorem gersonides_int_plus {k u : ℕ} (h : (2 : ℤ) ^ k - 3 ^ u = 1) :
    (k = 1 ∧ u = 0) ∨ (k = 2 ∧ u = 1) := by
  apply gersonides_plus
  have : ((2 ^ k : ℕ) : ℤ) = ((3 ^ u + 1 : ℕ) : ℤ) := by push_cast; linarith
  exact_mod_cast this

theorem gersonides_int_minus {k u : ℕ} (h : (2 : ℤ) ^ k - 3 ^ u = -1) :
    (k = 1 ∧ u = 1) ∨ (k = 3 ∧ u = 2) := by
  apply gersonides_minus
  have : ((3 ^ u : ℕ) : ℤ) = ((2 ^ k + 1 : ℕ) : ℤ) := by push_cast; linarith
  exact_mod_cast this

end ChristoffelCycles
