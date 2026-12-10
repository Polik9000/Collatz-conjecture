import MCycles.NoRhinEff
import MCycles.Gelfond100
import MCycles.NoRhin113
import MCycles.Grid3_114
import MCycles.M114.MCycle114Data

/-!
# Phase 5.43, Part B: no Collatz `m`-cycle with `m ≤ 114`, assuming only `hX`

One more `m` than `NoRhin113.lean`: the data `data114` (shape certificates and Farey walk, generated
by Marshall's generator through `lean/scripts/gen_m.py`, `M=114`) is checked by his `mOK3D` with the
three-rise grid `grid3_114 = grid3_113 ++ [(2141, 2159)]`; the new bound `B3(2141) ≤ 2159` is proved
in `MCycles/J2141/` with `MCycles/Join3.lean`. The ceiling `K < Kceil` comes from `ceilOK 114 Kceil`
(no `RhinBound`).
-/

namespace Collatz

/-- **No Collatz 114-cycle** whose elements all exceed `2⁷¹`, given `EffMeasure`. -/
theorem no_114_cycle_of_floor_eff (hE : EffMeasure) {x p : ℕ} (hx : 0 < x) (hp : 0 < p)
    (hcyc : T^[p] x = x) (hx1 : x ≠ 1) (hx2 : x ≠ 2) (hlow : ∀ j, 2 ^ 71 < T^[j] x) :
    numLocalMin x p ≠ 114 := fun hm =>
  mOK3D_sound_eff hE grid111_ok grid3_114_ok (by norm_num) data114_ok (by decide +kernel)
    hx hp hcyc hx1 hx2 hm hlow

/-- No Collatz `m`-cycle with `m ≤ 114`, given `hX` and `EffMeasure`. -/
theorem no_114_cycle_2_71_eff (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) (hE : EffMeasure) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 115 ≤ numLocalMin x p := by
  intro x p hx hp hcyc hx1 hx2
  have h113 := no_113_cycle_2_71_eff hX hE x p hx hp hcyc hx1 hx2
  have hlow := cycle_gt_of_verified hX hx hp hcyc hx1 hx2
  have h114 := no_114_cycle_of_floor_eff hE hx hp hcyc hx1 hx2 hlow
  omega

/-- **Main theorem of Phase 5.43, Part B.** No Collatz `m`-cycle with `m ≤ 114`, assuming only
Bařina's verification bound `2⁷¹`: every nontrivial positive `T`-cycle has at least 115 local
minima. -/
theorem no_114_cycle_barina_only (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 115 ≤ numLocalMin x p :=
  no_114_cycle_2_71_eff hX (effMeasure_of_100 Gelfond.effMeasure100)

end Collatz
