import ChristoffelCycles

/-! Kontrola: přesné znění hlavních vět, malé příklady a použité axiomy.
Spuštění (po `lake build`): `lake env lean Check.lean > check_output.txt`. -/

open ChristoffelCycles

-- definice
#print ChristoffelCycles.S
#print ChristoffelCycles.D
#print ChristoffelCycles.E
#print ChristoffelCycles.SB
#print ChristoffelCycles.Td
#print ChristoffelCycles.pw
#print ChristoffelCycles.IsChristoffel
#print ChristoffelCycles.cl
#print ChristoffelCycles.cw

-- cíle 1-3
#check @S_eq_sum
#check @S_append
#check @E_left
#check @E_right
#check @SB.E_eq
-- cíl 4
#check @dvd_E_of_dvd
#check @prime_dvd_E_of_dvd
#check @D_odd
#check @D_not_three_dvd
#check @D_isCoprime_six
-- cíl 5
#check @S_cons_false
#check @S_cons_true
#check @rotate_iff
#check @prime_rotate_iff
#check @gcd_rotate
#check @gcd_rotate_dvd_E_of_ones
-- cíl 6
#check @E_seed
#check @christoffel_gcd
#check @IsChristoffel.gcd_rotate
-- cíl 7
#check @iterate_formula
#check @cycle_eq
#check @D_eq_pm_one_of_cycle
#check @D_dvd_d_of_cycle
#check @christoffel_D_dvd
-- cíl 8
#check @gersonides_plus
#check @gersonides_minus
-- cíl 9
#check @classification
#check @main_plus
#check @main_minus
#check @main_plus_realized
#check @main_minus_realized
#check @classification_sharp_plus
#check @classification_sharp_minus
-- cíl 10 (volitelný)
#check @cw_append
#check @SB.floor
#check @cw_rotate
#check @isChristoffel_iff_cw
#check @main_plus_cw
#check @main_minus_cw

-- malé příklady: hodnoty S, D, E (srovnej s ../overeni_sde_vystup.txt, bod 6)
#eval (S [true, false], D [true, false])                         -- (1, 1)
#eval (S [false, true], D [false, true])                         -- (2, 1)
#eval (S [true, true, false], S [true, false, true], S [false, true, true],
       D [false, true, true])                                    -- (5, 7, 10, -1)
#eval (S [false, false, true, false, true], D [false, false, true, false, true])  -- (28, 23)
#eval (E [false] [true], E [false, true] [true], E [false] [false, true])         -- (-1, -3, -2)
-- paritní slova cyklů
#eval pw 1 1 2                 -- [true, false]
#eval pw (-1) 5 3              -- [true, true, false]
#eval pw (-1) 17 11            -- cyklus přes 17 (není Christoffelův)
#eval (S (pw (-1) 17 11), D (pw (-1) 17 11))   -- (2363, -139): gcd = 139
#eval cw 3 5 0                 -- [false, true, false, true, true]
#eval (pw 5 23 5, D (pw 5 23 5))               -- 3n+5: rotace cw 3 5, D = 5 = d

-- stejné příklady ověřené jádrem (decide)
example : S [true, true, false] = 5 ∧ S [true, false, true] = 7 ∧ S [false, true, true] = 10 := by
  decide
example : E [false] [true] = -1 := by decide
example : pw (-1) 17 11 = [true, true, true, true, false, true, true, true, false, false, false] := by
  decide
example : (Td (-1))^[11] 17 = 17 := by decide
example : cw 3 5 0 = [false, true, false, true, true] := by decide
example : pw 5 23 5 = (cw 3 5 0).rotate 3 ∧ D (pw 5 23 5) = 5 := by decide

-- axiomy
#print axioms S_append
#print axioms E_left
#print axioms E_right
#print axioms SB.E_eq
#print axioms dvd_E_of_dvd
#print axioms prime_dvd_E_of_dvd
#print axioms rotate_iff
#print axioms gcd_rotate_dvd_E_of_ones
#print axioms christoffel_gcd
#print axioms cycle_eq
#print axioms D_eq_pm_one_of_cycle
#print axioms christoffel_D_dvd
#print axioms gersonides_plus
#print axioms gersonides_minus
#print axioms classification
#print axioms main_plus
#print axioms main_minus
#print axioms main_plus_realized
#print axioms main_minus_realized
#print axioms classification_sharp_plus
#print axioms classification_sharp_minus
#print axioms isChristoffel_iff_cw
#print axioms main_plus_cw
#print axioms main_minus_cw
