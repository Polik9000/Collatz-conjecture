import Cycles.BlockA

/-! # Audit of the block theorem (T0031-self) -/

open Cycles.Shift

#check @SHyp.cover
#check @cover_rotate
#check @no_block_cycle
#check @no_block_syr_cycle
#check @no_block_word_syr_cycle
#check @no_power_blocks_syr_cycle
#check @no_34_powers_syr_cycle
#check @no_24_powers_syr_cycle

#print axioms SHyp.cover
#print axioms cover_rotate
#print axioms no_block_cycle
#print axioms no_block_syr_cycle
#print axioms no_block_word_syr_cycle
#print axioms no_power_blocks_syr_cycle
#print axioms no_34_powers_syr_cycle
#print axioms no_24_powers_syr_cycle
#print axioms blockOK_10
#print axioms blockOK_10000
#print axioms blockOK_1000000
#print axioms blockOK_10_1000

/-- The instances are sharp for the method: one more block fails the rational check. -/
example : blockOK 10 9 37 = false := by decide +kernel
example : blockOK 10000 9999 27 = false := by decide +kernel
example : blockOK 1000000 999999 17 = false := by decide +kernel
example : blockOK 10 1009 33 = false := by decide +kernel

/-- A worked example: `(12)^3 (113)^2 (4)^2 · 5` as `pwBlocks` with windows `0, 0, 1`. -/
def wEx : ℕ → ℕ := fun k => [1, 2, 1, 2, 1, 2, 1, 1, 3, 1, 1, 3, 4, 4, 5].getD (k % 15) 0
def lEx : ℕ → ℕ := fun i => [2, 3, 1].getD i 0
def eEx : ℕ → ℕ := fun i => [3, 2, 2].getD i 0
def wwEx : ℕ → ℕ := fun i => [0, 0, 1].getD i 0

example : wP lEx eEx wwEx 3 = 15 := by decide
example : (pwBlocks lEx eEx wwEx 3).length = 3 := by decide
example : pwBlocks lEx eEx wwEx 3 = [⟨4, 1, 2⟩, ⟨3, 2, 3⟩, ⟨1, 1, 1⟩] := rfl
example : Cover wEx 3 2 0 [⟨4, 1, 2⟩, ⟨3, 2, 3⟩, ⟨1, 1, 1⟩] := by
  simp only [Cover, Blk.len]
  decide
example : blen [⟨4, 1, 2⟩, ⟨3, 2, 3⟩, ⟨1, 1, 1⟩] = 15 := by decide
/-- The cover fails with gap bound `1` (the second block needs `g = 2`). -/
example : ¬ Cover wEx 3 1 0 [⟨4, 1, 2⟩, ⟨3, 2, 3⟩, ⟨1, 1, 1⟩] := by
  simp only [Cover, Blk.len]
  decide
