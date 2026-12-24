import Cycles.BlockChristoffel

/-! Axiom audit and sanity checks for T0028 (`lake env lean Cycles/BlockChristoffelAudit.lean`). -/

open Collatz Cycles.Repeats Cycles.BlockChristoffel

#check @Cycles.BlockChristoffel.no_block_christoffel_cycle
#print axioms Cycles.BlockChristoffel.no_block_christoffel_cycle
#check @Cycles.BlockChristoffel.thmB
#print axioms Cycles.BlockChristoffel.thmB
#print axioms Cycles.BlockChristoffel.blocks_le
#print axioms Cycles.BlockChristoffel.walk_blocks
#print axioms Cycles.BlockChristoffel.farey_unif
#print axioms Cycles.BlockChristoffel.chainT_ok
#print axioms Cycles.Repeats.terras
#print axioms Cycles.Repeats.factor_inj
#print axioms Cycles.Repeats.card_factors
#print axioms Cycles.Repeats.Cyc.lemmaM

/-! The mechanical word of slope `2/5` (rotation `0`) is `b b a b a`, a conjugate of the
Christoffel word `a b a b b`… read cyclically; rotation `r = 2` shifts it by two letters. -/
example : (List.range 5).map (cl 2 5 0) = [0, 0, 1, 0, 1] := by decide
example : (List.range 5).map (cl 2 5 2) = [1, 0, 1, 0, 0] := by decide
example : (List.range 7).map (cl 3 7 0) = [0, 0, 1, 0, 1, 0, 1] := by decide

/-! Block starts of `φ(C)` for `C = b b a b a`, `|X| = 3`, `|Y| = 2`: `0, 2, 4, 7, 9, 12`. -/
example : (List.range 6).map (P 2 5 0 3 2) = [0, 2, 4, 7, 9, 12] := by decide

/-! The hypotheses are satisfiable: the trivial cycle `1 → 2 → 1` has the parity word `10 = φ(a)`
with `X = 10` (`A = m = 1`). So `h1 : x₀ ≠ 1` cannot be dropped. -/
example : P 1 1 0 2 1 1 = 2 := by decide
example : Cyc 1 (P 1 1 0 2 1 1) := by
  refine ⟨by decide, by decide, ?_⟩
  intro i j hi hj h
  have hP : P 1 1 0 2 1 1 = 2 := by decide
  rw [hP] at hi hj
  interval_cases i <;> interval_cases j <;> simp_all [T]
example : IsWord 1 1 0 2 1 1 (fun o => if o = 0 then 1 else 0) (fun _ => 0) := by
  intro j hj o ho
  have hj0 : j = 0 := by omega
  subst hj0
  have hb : blen 1 1 0 2 1 0 = 2 := by decide
  rw [hb] at ho
  interval_cases o <;> decide
