-- Oponentni kontrola (OVERENI.md). Spusteni: zkopirovat do lean/ a `lake env lean oponent_kontrola_overeni.lean` po `lake build`.
import F2xCycles

/-! Oponentni kontrola: definice nejsou degenerovane, klasifikace neni prazdna. -/
open Polynomial F2xCollatz

-- T 0 = 0 (nula je pevny bod, proto predpoklad f ≠ 0)
example : T 0 = 0 := T_of_dvd (by simp)

-- d = X^2 + X + 1 ma netrivialni 2-cyklus {1, X}
theorem dX : ¬ X ∣ ((X : P) ^ 2 + X + 1) := by
  rw [X_dvd_iff]; simp

theorem step1 : Td ((X : P) ^ 2 + X + 1) 1 = X := by
  apply X_mul_cancel
  have h1 : ¬ X ∣ (1 : P) := by rw [X_dvd_iff]; simp
  rw [X_mul_Td_of_not_dvd dX h1]
  linear_combination (X + 1 : P) * one_add_one

theorem step2 : Td ((X : P) ^ 2 + X + 1) X = 1 := Td_of_dvd (by ring)

theorem cyc2 : (Td ((X : P) ^ 2 + X + 1))^[2] 1 = 1 := by
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply]
  rw [step1, step2]

-- klasifikace tedy rika, ze X^2+X+1 neni mocnina X+1 (nevakuozni pouziti obou smeru)
example : ¬ ∃ e : ℕ, (X : P) ^ 2 + X + 1 = (X + 1) ^ e := by
  rw [← classification dX]
  intro H
  rcases H 1 ⟨2, by norm_num, cyc2⟩ with h | h
  · exact one_ne_zero h
  · have := congrArg natDegree h
    rw [natDegree_one] at this
    have h2 : ((X : P) ^ 2 + X + 1).natDegree = 2 := by compute_degree!
    omega

-- a smer <= : (X+1)^3 ma jen trivialni cykly
example (f : P) (k : ℕ) (hk : 0 < k) (h : (Td ((X + 1) ^ 3))^[k] f = f) :
    f = 0 ∨ f = (X + 1) ^ 3 :=
  (classification (not_X_dvd_X_add_one_pow 3)).2 ⟨3, rfl⟩ f ⟨k, hk, h⟩

-- v Z: zkracene 3x+1 ma na zapornych cislech cyklus -5 -> -7 -> -10 -> -5,
-- tj. analog vety "d = 1 ma jen trivialni cykly" v Z NEplati
def TZ (n : ℤ) : ℤ := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2
example : TZ (-5) = -7 ∧ TZ (-7) = -10 ∧ TZ (-10) = -5 ∧ TZ 1 = 2 ∧ TZ 2 = 1 ∧ TZ (-1) = -1 := by
  decide

#print axioms cyc2
