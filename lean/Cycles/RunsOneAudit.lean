import Cycles.RunsOne

/-! Axiom audit and sanity checks for T0022 (`lake env lean Cycles/RunsOneAudit.lean`). -/

open Cycles.RunsOne

#check @Cycles.RunsOne.no_cycle_le_80_runs
#print axioms Cycles.RunsOne.no_cycle_le_80_runs
#check @Cycles.RunsOne.no_syr_cycle_le_80_runs
#print axioms Cycles.RunsOne.no_syr_cycle_le_80_runs
#print axioms Cycles.RunsOne.Hyp.L1
#print axioms Cycles.RunsOne.Hyp.L3
#print axioms Cycles.RunsOne.exclusion
#print axioms Cycles.RunsOne.chain_ok
#print axioms Cycles.RunsOne.gsum_le

/-! `runsOfOne` on small cyclic words (the word is `w` repeated, `u = w.length`). -/

def wordFn (w : List ℕ) : ℕ → ℕ := fun j => w.getD (j % w.length) 0

example : runsOfOne (wordFn [1, 1, 3]) 3 = 1 := by decide
example : runsOfOne (wordFn [1, 2, 1]) 3 = 1 := by decide        -- the run wraps around
example : runsOfOne (wordFn [1, 2, 1, 2]) 4 = 2 := by decide
example : runsOfOne (wordFn [2, 2]) 2 = 0 := by decide            -- the trivial cycle 1 → 1
example : runsOfOne (wordFn [1, 3, 1, 1, 2, 4]) 6 = 2 := by decide
example : runsOfOne (wordFn [1, 1, 1, 1]) 4 = 0 := by decide      -- no letter ≥ 2: no run start

/-- The hypotheses are consistent without `hnt`: the trivial cycle `x ≡ 1`, `a ≡ 2` satisfies them,
and has no run of 1, so `hnt : x 0 ≠ 1` cannot be dropped. -/
example : (∀ k, 3 * (fun _ => 1) k + 1 = 2 ^ (fun _ => 2) k * (fun _ => 1) (k + 1)) ∧
    (∀ k, (fun _ : ℕ => 1) (k + 1) = (fun _ : ℕ => 1) k) ∧ (∀ k, (fun _ : ℕ => (1 : ℕ)) k % 2 = 1) ∧
    runsOfOne (fun _ => 2) 1 = 0 := by
  refine ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, by decide⟩
