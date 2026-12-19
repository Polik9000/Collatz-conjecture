import MCycles.R2.Main117
import Collatz.MCycleGrid111
import MCycles.Grid3_114

/-!
# Round 2 · K · no Collatz `m`-cycle with `m ≤ 117`, assuming only `hX`

The 21 rows of `G` (`MCycles/R2/Data117.lean`) are rows of the grids already proved in this
repository and in Marshall's library, with the same `N` and `B`:

* the 13 two-rise rows are in `grid111` (`grid111_ok`, Marshall, pinned commit `4c5dfaf`);
* the 8 three-rise rows are in `grid3_114` (`grid3_114_ok`, Phases 5.42–5.43; the rows 79, 122,
  203, 325, 522 are Marshall's, 845, 1371 and 2141 are `MCycles/J845`, `J1371`, `J2141`).

So `no_117_cycle_of_rises` holds with `h2`, `h3` discharged, and only `hX` remains.
-/

namespace Collatz

open MCycles.R2

/-- The 13 two-rise rows of `G` are rows of `grid111`. -/
theorem G2_117_sub_grid111 : ∀ e ∈ G2_117, e ∈ grid111 := by decide +kernel

/-- The 8 three-rise rows of `G` are rows of `grid3_114`. -/
theorem G3_117_sub_grid3_114 : ∀ e ∈ G3_117, e ∈ grid3_114 := by decide +kernel

/-- **Main theorem of Round 2 · K.** No Collatz `m`-cycle with `m ≤ 117`, assuming only
Bařina's verification bound `2⁷¹`: every nontrivial positive `T`-cycle has at least 118 local
minima. -/
theorem no_117_cycle_barina_only (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 118 ≤ numLocalMin x p :=
  no_117_cycle_of_rises hX (fun e he => grid111_ok e (G2_117_sub_grid111 e he))
    (fun e he => grid3_114_ok e (G3_117_sub_grid3_114 e he))

end Collatz
