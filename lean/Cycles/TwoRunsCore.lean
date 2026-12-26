import Mathlib

/-!
# Two-run cycles: the algebra (T0019)

A cycle of `y ↦ (3y + 1)/2^{a_i}` whose exponent word is `a^p b^q` gives, with `A = 2^a − 3`,
`B = 2^b − 3`, `P = 2^{ap}`, `R = 3^p`, `Q = 2^{bq}`, `S = 3^q`, `N = PQ − RS`, integers `s, t` with

  `A y₀ − 1 = P s`, `A y_p − 1 = R s`, `B y_p − 1 = Q t`, `B y₀ − 1 = S t`,

hence `A N t = (A − B)(R − P)` and `B N s = (A − B)(Q − S)`.
-/

namespace Cycles.TwoRuns

/-- One run of the letter `a`: `2^{ae} (A y_e − 1) = 3^e (A y_0 − 1)`, `A = 2^a − 3`. -/
theorem run_identity (a e : ℕ) (y : ℕ → ℤ) (h : ∀ i < e, 2 ^ a * y (i + 1) = 3 * y i + 1) :
    2 ^ (a * e) * ((2 ^ a - 3) * y e - 1) = 3 ^ e * ((2 ^ a - 3) * y 0 - 1) := by
  induction e with
  | zero => simp
  | succ e ih =>
    have ih := ih (fun i hi => h i (by omega))
    have he := h e (by omega)
    have h2 : (2 : ℤ) ^ (a * (e + 1)) = 2 ^ (a * e) * 2 ^ a := by rw [Nat.mul_succ, pow_add]
    rw [h2, pow_succ]
    linear_combination (2 ^ (a * e) * (2 ^ a - 3)) * he + 3 * ih

/-- `2^k E' = 3^e E` forces `E = 2^k s`, `E' = 3^e s`. -/
theorem run_dvd (k e : ℕ) (E E' : ℤ) (h : 2 ^ k * E' = 3 ^ e * E) :
    ∃ s : ℤ, E = 2 ^ k * s ∧ E' = 3 ^ e * s := by
  have hc : IsCoprime ((2 : ℤ) ^ k) (3 ^ e) := by
    apply IsCoprime.pow
    rw [Int.isCoprime_iff_gcd_eq_one]; rfl
  have hd : (2 : ℤ) ^ k ∣ E * 3 ^ e := ⟨E', by rw [mul_comm E, ← h]⟩
  obtain ⟨s, hs⟩ := hc.dvd_of_dvd_mul_right hd
  refine ⟨s, hs, ?_⟩
  have h2 : (2 : ℤ) ^ k ≠ 0 := by positivity
  apply mul_left_cancel₀ h2
  rw [h, hs]; ring

theorem two_pow_ne_three_pow {k e : ℕ} (hk : 1 ≤ k) : (2 : ℤ) ^ k ≠ 3 ^ e := by
  intro h
  have h1 : Even ((2 : ℤ) ^ k) := (even_two).pow_of_ne_zero (by omega)
  have h2 : Odd ((3 : ℤ) ^ e) := Odd.pow (by decide)
  rw [h] at h1
  exact (Int.not_even_iff_odd.mpr h2) h1

/-- The elimination identities. -/
theorem elim {A B P R Q S y0 yp s t : ℤ}
    (e1 : A * y0 - 1 = P * s) (e2 : A * yp - 1 = R * s)
    (e3 : B * yp - 1 = Q * t) (e4 : B * y0 - 1 = S * t) :
    A * (P * Q - R * S) * t = (A - B) * (R - P) ∧ B * (P * Q - R * S) * s = (A - B) * (Q - S) := by
  constructor
  · linear_combination (-R * B) * e1 + (R * A) * e4 + (P * B) * e2 - (P * A) * e3
  · linear_combination (-Q * B) * e1 + (Q * A) * e4 + (S * B) * e2 - (S * A) * e3

end Cycles.TwoRuns
