import Cycles.BlockU

/-! # Audit of the unified block theorem (T0033) -/

open Cycles.Shift

#check @SHyp.coverU
#check @SHyp.ones_bound
#check @coverU_rotate
#check @cover_toU
#check @no_unif_cycle
#check @no_unif_syr_cycle
#check @no_block_cycle_U
#check @no_runs_syr_cycle_U
#check @no_32_runs_syr_cycle_U
#check @no_near_square_cycle
#check @no_near_square_syr_cycle
#check @coverU_rotate'
#check @cyc_three_pow_lt
#check @cover_toU'
#check @no_block_cycle_U'
#check @no_repeat_cycle
#check @no_repeat_syr_cycle
#check @SHyp.segU_sum
#check @no_long_repeat_cycle
#check @no_long_repeat_syr_cycle
#check @three_pow_two_pow_ones
#check @no_long_repeat_ones_cycle
#check @no_long_repeat_ones_syr_cycle

#print axioms SHyp.coverU
#print axioms SHyp.ones_bound
#print axioms coverU_rotate
#print axioms cover_toU
#print axioms no_unif_cycle
#print axioms no_unif_syr_cycle
#print axioms no_block_cycle_U
#print axioms no_runs_syr_cycle_U
#print axioms no_32_runs_syr_cycle_U
#print axioms no_near_square_cycle
#print axioms no_near_square_syr_cycle
#print axioms unifOK_runs
#print axioms unifOK_square
#print axioms coverU_rotate'
#print axioms cyc_three_pow_lt
#print axioms cover_toU'
#print axioms no_block_cycle_U'
#print axioms no_repeat_cycle
#print axioms no_repeat_syr_cycle
#print axioms unifOK_repeat
#print axioms SHyp.segU_sum
#print axioms no_long_repeat_cycle
#print axioms no_long_repeat_syr_cycle
#print axioms three_pow_two_pow_ones
#print axioms no_long_repeat_ones_cycle
#print axioms no_long_repeat_ones_syr_cycle

/-- The instances are sharp for the method: one more block fails the rational check. -/
example : unifOK 1 0 35 = false := by decide +kernel
example : unifOK 100000000 100000000 5 = false := by decide +kernel
example : unifOK 0 536329751 3 = true := by decide +kernel
example : unifOK 0 536329752 3 = false := by decide +kernel

/-- The short-shift instances of `BlockA` through the unified theorem with the sharp drift
`Dn = ⌈H log₂(3/2)⌉`: two blocks fewer than `blockOK` (letters `1` instead of all letters). -/
example : 3 ^ 10 ≤ 2 ^ (10 + 6) := by decide
example : unifOK 6 9 34 = true := by decide +kernel
example : unifOK 6 9 35 = false := by decide +kernel
example : 3 ^ 10000 ≤ 2 ^ (10000 + 5850) := by decide +kernel
example : unifOK 5850 9999 24 = true := by decide +kernel
example : unifOK 5850 9999 25 = false := by decide +kernel
example : 3 ^ 1000000 ≤ 2 ^ (1000000 + 584963) := by decide +kernel
example : unifOK 584963 999999 15 = true := by decide +kernel
example : unifOK 584963 999999 16 = false := by decide +kernel

/-- `onesc` and `HtOK` on a concrete word. -/
def wU : ℕ → ℕ := fun k => [1, 1, 2, 1, 3, 1, 1, 2, 1, 4].getD (k % 10) 0
example : onesc wU 0 10 = 6 := by decide
example : onesc wU 2 3 = 1 := by decide
/-- `3^5 = 243 ≤ 2^{(1+1+2+1+3)+1} = 512`; the copy `2` letters after a run `1 1` is higher:
`3^2 = 9 > 2^{1+1} = 4`, while `3^2 ≤ 2^{2+1} = 8` fails and `3^2 ≤ 2^{2+2}` holds. -/
example : HtOK wU 1 0 5 := by unfold HtOK; decide
example : ¬ HtOK wU 0 0 2 := by unfold HtOK; decide
example : ¬ HtOK wU 1 0 2 := by unfold HtOK; decide
example : HtOK wU 2 0 2 := by unfold HtOK; decide

/-- A near-square `S T S U` with `S = 1 1 2 1`, `T = 3`, `U = 2 2`: shifts `5` and `6`, as in
`no_near_square_cycle` (`s = 4`, `t = 1`, `v = 2`, `u = 11`). -/
def wNS : ℕ → ℕ := fun k => [1, 1, 2, 1, 3, 1, 1, 2, 1, 2, 2].getD (k % 11) 0
example : CoverU wNS 11 1 0 0 [⟨4, 0, 5⟩, ⟨4, 1, 6⟩] := by
  simp only [CoverU, HtOK, onesc, Blk.len]
  decide
example : blen [⟨4, 0, 5⟩, ⟨4, 1, 6⟩] = 11 := by decide
/-- With `Dn = 0` the second block is refused: `3^6 = 729 > 2^{1+1+2+1+2+2} = 512`. -/
example : ¬ CoverU wNS 11 0 0 0 [⟨4, 0, 5⟩, ⟨4, 1, 6⟩] := by
  simp only [CoverU, HtOK, onesc, Blk.len]
  decide

/-- Runs of `1`: `wU = 1 1 2 | 1 3 | 1 1 2 | 1 4` as `runBlocks`. -/
def kU : ℕ → ℕ := fun i => [2, 1, 2, 1].getD i 0
def dU : ℕ → ℕ := fun i => [1, 1, 1, 1].getD i 0
example : rP kU dU 4 = 10 := by decide
example : runBlocks kU dU 4 = [⟨1, 1, 1⟩, ⟨0, 1, 1⟩, ⟨1, 1, 1⟩, ⟨0, 1, 1⟩] := rfl
example : CoverU wU 10 1 0 0 (runBlocks kU dU 4) := by
  simp only [runBlocks, List.range, List.range.loop, List.map, CoverU, HtOK, onesc, Blk.len, kU, dU]
  decide

/-- `three_pow_two_pow_ones` on `wU`: `3^10 · 2^6 ≤ 2^{17} · 3^6`. -/
example : 3 ^ 10 * 2 ^ onesc wU 0 10 ≤ 2 ^ (∑ j ∈ Finset.range 10, wU (0 + j)) * 3 ^ onesc wU 0 10 := by
  decide
