import Cycles.RunsOneGen
import Cycles.MinBound30.Main

/-!
# Cycle theorems without Bařina's bound (T0034)

`MinBound30.hX30` is a kernel-checked proof that every `1 ≤ n ≤ 2³⁰` reaches `1` under `T`.
It replaces the external hypothesis `hX` (Bařina's `2⁷¹`) in the statements below, which
therefore depend only on Mathlib and the `collatz` package (axioms `propext`,
`Classical.choice`, `Quot.sound`).

* `no_cycle_le_24_runs`: every nontrivial cycle of `x ↦ (3x + 1)/2^{a}` through odd positive
  integers has at least `25` maximal runs of the exponent `1` (T0022's theorem with `2³⁰` in place
  of `2⁷¹`; the Farey chain is `research/loop/T0022-lean-L/gen_segs22.py … 24 30`).
-/

namespace Cycles.NoHX30

open Collatz Cycles.RunsOne

/-- Farey pairs for `≤ 24` runs and `x₀ > 2³⁰` (`gen_segs22.py LogTwoThreeBounds80.lean 24 30`). -/
def segs30 : List (FSeg × ℕ) := [
  (⟨1054, 665, 14187, 8951⟩, 0),
  (⟨176251, 111202, 125743, 79335⟩, 0),
  (⟨16785921, 10590737, 301994, 190537⟩, 0),
  (⟨357638239, 225644606, 272500658, 171928773⟩, 39),
  (⟨10836329678541128070260110436700978507, 6836962813701024519375233692672084963,
    12358405776284461678041210482150501395, 7797285910967231555816016771572875912⟩, 224)]

theorem cert24 : runsCert 30 24 107986 49 segs30 = true := by decide +kernel

/-- **No `3x + 1` cycle with at most 24 runs of 1** (no external hypothesis). -/
theorem no_cycle_le_24_runs (x a : ℕ → ℕ) (u : ℕ) (hu : 0 < u)
    (hrec : ∀ k, 3 * x k + 1 = 2 ^ a k * x (k + 1))
    (hper : ∀ k, x (k + u) = x k) (hodd : ∀ k, x k % 2 = 1) (hnt : x 0 ≠ 1) :
    25 ≤ runsOfOne a u :=
  no_cycle_le_runs_gen cert24 MinBound30.hX30 x a u hu hrec hper hodd hnt

/-- **No `3x + 1` cycle with at most 24 runs of 1** (Syracuse form, no external hypothesis): if
the Syracuse orbit of an odd `x ≠ 1` returns to `x` after `u ≥ 1` steps, its exponent word
`ν₂(3 syr^k(x) + 1)`, `k < u`, has at least 25 cyclic runs of the letter `1`. -/
theorem no_syr_cycle_le_24_runs {x u : ℕ} (hx : x % 2 = 1) (hx1 : x ≠ 1) (hu : 0 < u)
    (hcyc : Collatz.syr^[u] x = x) :
    25 ≤ runsOfOne (fun k => padicValNat 2 (3 * Collatz.syr^[k] x + 1)) u :=
  no_syr_cycle_le_runs_gen cert24 MinBound30.hX30 hx hx1 hu hcyc

end Cycles.NoHX30
