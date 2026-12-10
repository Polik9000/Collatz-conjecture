import MCycles.NoRhinEff
import MCycles.Gelfond100
import Collatz.MidRange
import MCycles.MCycle112
import MCycles.MCycle113

/-!
# Phase 5.43: no Collatz `m`-cycle with `m ≤ 113`, assuming only `hX` (Bařina's `2⁷¹`)

Phase 5.42 proved `no_112_cycle_2_71` and `no_113_cycle_2_71` with the extra hypothesis `RhinBound`.
Marshall's repository (pinned commit, see `lakefile.toml`) removes that hypothesis for `m ≤ 111`:
`mOK3D_sound_eff` has the same statement as `mOK3D_sound` with `EffMeasure` for `RhinBound`, and
the ceiling `K < Kceil` is checked by `ceilOK m Kceil` instead of being read from `RhinBound`.
Here the same two steps are done for `m = 112, 113`. The data (`data112`, `data113`) and the
three-rise grids of Phase 5.42 are reused unchanged; the only new kernel checks are
`ceilOK 112 data112.Kceil` and `ceilOK 113 data113.Kceil`.

Build note: at the pinned commit Marshall's `Collatz.NoRhin` and `Collatz.Gelfond.Main` form an import
cycle with the root module `Collatz` and cannot be built. `MCycles/NoRhinEff.lean` and
`MCycles/Gelfond100.lean` are copies of the needed parts (only the imports changed; see their headers).

Hypotheses of the main theorem `no_113_cycle_barina_only`: `hX` only. `EffMeasure` is discharged by
Marshall's `effMeasure_of_100 Gelfond.effMeasure100`.
-/

namespace Collatz

/-- **No Collatz 112-cycle** whose elements all exceed `2⁷¹`, given `EffMeasure`. -/
theorem no_112_cycle_of_floor_eff (hE : EffMeasure) {x p : ℕ} (hx : 0 < x) (hp : 0 < p)
    (hcyc : T^[p] x = x) (hx1 : x ≠ 1) (hx2 : x ≠ 2) (hlow : ∀ j, 2 ^ 71 < T^[j] x) :
    numLocalMin x p ≠ 112 := fun hm =>
  mOK3D_sound_eff hE grid111_ok grid3_112_ok (by norm_num) data112_ok (by decide +kernel)
    hx hp hcyc hx1 hx2 hm hlow

/-- **No Collatz 113-cycle** whose elements all exceed `2⁷¹`, given `EffMeasure`. -/
theorem no_113_cycle_of_floor_eff (hE : EffMeasure) {x p : ℕ} (hx : 0 < x) (hp : 0 < p)
    (hcyc : T^[p] x = x) (hx1 : x ≠ 1) (hx2 : x ≠ 2) (hlow : ∀ j, 2 ^ 71 < T^[j] x) :
    numLocalMin x p ≠ 113 := fun hm =>
  mOK3D_sound_eff hE grid111_ok grid3_113_ok (by norm_num) data113_ok (by decide +kernel)
    hx hp hcyc hx1 hx2 hm hlow

/-- No Collatz `m`-cycle with `m ≤ 112`, given `hX` and `EffMeasure`. -/
theorem no_112_cycle_2_71_eff (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) (hE : EffMeasure) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 113 ≤ numLocalMin x p := by
  intro x p hx hp hcyc hx1 hx2
  have h111 := no_111_cycle_2_71_eff hX hE x p hx hp hcyc hx1 hx2
  have hlow := cycle_gt_of_verified hX hx hp hcyc hx1 hx2
  have h112 := no_112_cycle_of_floor_eff hE hx hp hcyc hx1 hx2 hlow
  omega

/-- **No Collatz `m`-cycle with `m ≤ 113`**, given `hX` (every `0 < n ≤ 2 ^ 71` reaches 1) and
`EffMeasure`: every nontrivial positive `T`-cycle has at least 114 local minima. -/
theorem no_113_cycle_2_71_eff (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) (hE : EffMeasure) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 114 ≤ numLocalMin x p := by
  intro x p hx hp hcyc hx1 hx2
  have h112 := no_112_cycle_2_71_eff hX hE x p hx hp hcyc hx1 hx2
  have hlow := cycle_gt_of_verified hX hx hp hcyc hx1 hx2
  have h113 := no_113_cycle_of_floor_eff hE hx hp hcyc hx1 hx2 hlow
  omega

/-- **Main theorem of Phase 5.43.** No Collatz `m`-cycle with `m ≤ 113`, assuming only Bařina's
verification bound `2⁷¹`: every nontrivial positive `T`-cycle has at least 114 local minima. -/
theorem no_113_cycle_barina_only (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 114 ≤ numLocalMin x p :=
  no_113_cycle_2_71_eff hX (effMeasure_of_100 Gelfond.effMeasure100)

end Collatz
