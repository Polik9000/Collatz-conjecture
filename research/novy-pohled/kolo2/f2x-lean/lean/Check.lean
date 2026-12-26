import F2xCollatz
import F2xGeneral
import F2xCycles

/-! Kontrola: presne zneni hlavnich vet a pouzite axiomy.
Spusteni: `lake env lean Check.lean` (po `lake build`). -/

open Polynomial F2xCollatz

-- definice zobrazeni (vypis)
#print F2xCollatz.T
#print F2xCollatz.Td

-- presne zneni
#check @F2xCollatz.collatz_F2X
#check @F2xCollatz.collatz_F2X_bound
#check @F2xCollatz.X_mul_T_of_dvd
#check @F2xCollatz.X_mul_T_of_not_dvd
#check @F2xCollatz.Td_eventually_trapped
#check @F2xCollatz.Td_mul_reaches
#check @F2xCollatz.collatz_F2X'
#check @F2xCollatz.Td_self
#check @F2xCollatz.cycles_pow
#check @F2xCollatz.exists_nontrivial_cycle
#check @F2xCollatz.classification
#check @F2xCollatz.primitive_cycle_exists

-- male overeni definice: X^2 + 1 -> X^2 + X + 1 -> X^2 -> X -> 1 (4 kroky)
example : T (X ^ 2 + 1) = X ^ 2 + X + 1 := by
  have := T_one_add_X_mul (X : P)
  rw [show (1 : P) + X * X = X ^ 2 + 1 by ring] at this
  rw [this]
  have h2 : (1 : P) + 1 = 0 := one_add_one
  linear_combination 0 * h2

example : T^[4] (X ^ 2 + 1 : P) = 1 := by
  have s1 : T (X ^ 2 + 1 : P) = 1 + X * (X + 1) := by
    rw [show (X ^ 2 + 1 : P) = 1 + X * X by ring, T_one_add_X_mul]; ring
  have s2 : T (1 + X * (X + 1) : P) = X * X := by
    rw [T_one_add_X_mul]
    linear_combination (X + 1 : P) * one_add_one
  simp only [Function.iterate_succ_apply, Function.iterate_zero_apply]
  rw [s1, s2, T_of_dvd rfl, T_of_dvd (mul_one (X : P)).symm]

#print axioms F2xCollatz.collatz_F2X
#print axioms F2xCollatz.collatz_F2X_bound
#print axioms F2xCollatz.Td_eventually_trapped
#print axioms F2xCollatz.Td_mul_reaches
#print axioms F2xCollatz.collatz_F2X'
#print axioms F2xCollatz.cycles_pow
#print axioms F2xCollatz.exists_nontrivial_cycle
#print axioms F2xCollatz.classification
#print axioms F2xCollatz.primitive_cycle_exists
