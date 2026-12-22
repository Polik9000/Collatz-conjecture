import MCycles.R2.Main118

/-!
# Research loop T0007 · negative controls for `m ≤ 118` (kernel-proved to be `false`)

The cut checks behind `no_118_cycle_of_rises_H` are not vacuous: without `H₁` they fail for `m = 118`
(`neg_118_G_only` in `Main118.lean`), and the same data, also with the exact value `B₃(3499) = 3519`, do
not give `m ≤ 119`.
-/

namespace MCycles.R2

open Collatz

set_option maxRecDepth 100000

/-- `G` and `H₁` do not exclude `m = 119`. -/
theorem neg_119_H : cuts117.all (cutOK 119 grid118H) = false := by decide +kernel

/-- Not even with the exact value `B₃(3499) = 3519`. -/
theorem neg_119_H3519 : cuts117.all (cutOK 119 (grid117 ++ [(3, 3499, 3519)])) = false := by
  decide +kernel

/-- `H₁` is used: removing it from `grid118H` makes a cut fail for `m = 118`. -/
theorem neg_118_without_H : cuts117.all (cutOK 118 (grid118H.erase (3, 3499, 3539))) = false := by
  decide +kernel

end MCycles.R2
