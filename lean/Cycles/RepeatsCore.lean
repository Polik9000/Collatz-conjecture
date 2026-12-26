import Mathlib
import Collatz.Defs

/-!
# Theorem H (T0016), points 1–2, for `3x + 1` (T0028)

`T y = y/2` (y even), `(3y+1)/2` (y odd). For a cycle `X i = T^[i] x₀` of length `k` with pairwise
distinct values `X 0, …, X (k-1)`:

* (Terras 1976, Everett 1977) if `y, y'` have the same first `L` parities under `T`, then
  `y ≡ y' (mod 2^L)`;
* hence two positions of the cycle whose cyclic parity factors of length `L` agree hold values
  that differ by a nonzero multiple of `2^L`; if every value lies in `[lo, hi]` with
  `hi − lo < 2^L`, all `k` factors of length `L` are pairwise distinct.
-/

namespace Cycles.Repeats

open Collatz

/-- The parity of `T^[t] y`. -/
def par (y t : ℕ) : ℕ := (T^[t] y) % 2

theorem par_succ (y t : ℕ) : par y (t + 1) = par (T y) t := by
  unfold par; rw [Function.iterate_succ_apply]

theorem coprime_two_pow_three (L : ℕ) : IsCoprime ((2 : ℤ) ^ L) 3 := by
  apply IsCoprime.pow_left
  rw [Int.isCoprime_iff_gcd_eq_one]; rfl

/-- Terras / Everett: equal first `L` parities force a congruence modulo `2^L`. -/
theorem terras : ∀ L (y y' : ℕ), (∀ t < L, par y t = par y' t) →
    ((2 : ℤ) ^ L ∣ (y : ℤ) - y') := by
  intro L
  induction L with
  | zero => intro y y' _; simp
  | succ L ih =>
    intro y y' h
    have h0 : y % 2 = y' % 2 := by simpa [par] using h 0 (Nat.succ_pos L)
    have hT : (2 : ℤ) ^ L ∣ ((T y : ℕ) : ℤ) - (T y' : ℕ) := by
      apply ih
      intro t ht
      rw [← par_succ, ← par_succ]
      exact h (t + 1) (by omega)
    rcases Nat.mod_two_eq_zero_or_one y with hy | hy
    · have hy' : y' % 2 = 0 := by omega
      have e1 : (y : ℤ) = 2 * (T y : ℕ) := by
        unfold T; rw [ite_eq_left hy]; push_cast; omega
      have e2 : (y' : ℤ) = 2 * (T y' : ℕ) := by
        unfold T; rw [ite_eq_left hy']; push_cast; omega
      rw [e1, e2, pow_succ, ← mul_sub, mul_comm ((2 : ℤ) ^ L)]
      exact mul_dvd_mul_left 2 hT
    · have hy' : y' % 2 = 1 := by omega
      have e1 : 3 * (y : ℤ) + 1 = 2 * (T y : ℕ) := by
        unfold T; rw [ite_eq_right (by omega)]; push_cast; omega
      have e2 : 3 * (y' : ℤ) + 1 = 2 * (T y' : ℕ) := by
        unfold T; rw [ite_eq_right (by omega)]; push_cast; omega
      have h3 : (2 : ℤ) ^ (L + 1) ∣ 3 * ((y : ℤ) - y') := by
        have : 3 * ((y : ℤ) - y') = 2 * (((T y : ℕ) : ℤ) - (T y' : ℕ)) := by linarith
        rw [this, pow_succ, mul_comm ((2 : ℤ) ^ L)]
        exact mul_dvd_mul_left 2 hT
      exact (coprime_two_pow_three (L + 1)).dvd_of_dvd_mul_left h3

/-- Two natural numbers in `[lo, hi]` with `hi − lo < 2^L` that are congruent mod `2^L` are equal. -/
theorem eq_of_dvd_of_close {a b lo hi L : ℕ} (ha : lo ≤ a) (ha' : a ≤ hi) (hb : lo ≤ b)
    (hb' : b ≤ hi) (hL : hi - lo < 2 ^ L) (hd : (2 : ℤ) ^ L ∣ (a : ℤ) - b) : a = b := by
  obtain ⟨c, hc⟩ := hd
  have hlh : lo ≤ hi := le_trans ha ha'
  have hL' : (hi : ℤ) - lo < 2 ^ L := by
    have h := hL
    zify [hlh] at h
    exact_mod_cast h
  have hp : (0 : ℤ) < 2 ^ L := by positivity
  have h1 : (a : ℤ) - b < 2 ^ L := by
    have : (a : ℤ) ≤ hi := by exact_mod_cast ha'
    have : (lo : ℤ) ≤ b := by exact_mod_cast hb
    linarith
  have h2 : (b : ℤ) - a < 2 ^ L := by
    have : (b : ℤ) ≤ hi := by exact_mod_cast hb'
    have : (lo : ℤ) ≤ a := by exact_mod_cast ha
    linarith
  rcases lt_trichotomy c 0 with hc0 | hc0 | hc0
  · have : c ≤ -1 := by omega
    nlinarith
  · rw [hc0, mul_zero] at hc
    omega
  · have : 1 ≤ c := by omega
    nlinarith

/-- A cycle of `T` of length `k` through pairwise distinct values. -/
structure Cyc (x₀ k : ℕ) : Prop where
  pos : 0 < k
  per : T^[k] x₀ = x₀
  inj : ∀ i j, i < k → j < k → T^[i] x₀ = T^[j] x₀ → i = j

/-- The cyclic parity factor of length `L` at position `i`. -/
def factor (x₀ i L : ℕ) : Fin L → ℕ := fun t => par x₀ (i + t)

theorem par_add (x₀ i t : ℕ) : par x₀ (i + t) = par (T^[i] x₀) t := by
  unfold par; rw [add_comm, Function.iterate_add_apply]

/-- **Theorem H, point 2.** If all values of the cycle lie in `[lo, hi]` and `hi − lo < 2^L`,
the `k` cyclic factors of length `L` are pairwise distinct. -/
theorem factor_inj {x₀ k lo hi L : ℕ} (hc : Cyc x₀ k)
    (hlo : ∀ i < k, lo ≤ T^[i] x₀) (hhi : ∀ i < k, T^[i] x₀ ≤ hi) (hL : hi - lo < 2 ^ L)
    {i j : ℕ} (hi' : i < k) (hj : j < k) (he : factor x₀ i L = factor x₀ j L) : i = j := by
  apply hc.inj i j hi' hj
  apply eq_of_dvd_of_close (hlo i hi') (hhi i hi') (hlo j hj) (hhi j hj) hL
  apply terras
  intro t ht
  have := congrFun he ⟨t, ht⟩
  simp only [factor] at this
  rwa [par_add, par_add] at this

/-- **Theorem H, point 2, counting form:** `k` distinct factors of length `L`. -/
theorem card_factors {x₀ k lo hi L : ℕ} (hc : Cyc x₀ k)
    (hlo : ∀ i < k, lo ≤ T^[i] x₀) (hhi : ∀ i < k, T^[i] x₀ ≤ hi) (hL : hi - lo < 2 ^ L) :
    ((Finset.range k).image (fun i => factor x₀ i L)).card = k := by
  rw [Finset.card_image_of_injOn, Finset.card_range]
  intro i hi' j hj he
  exact factor_inj hc hlo hhi hL (Finset.mem_range.mp hi') (Finset.mem_range.mp hj) he

end Cycles.Repeats
