import MCycles.R2.Data117
import MCycles.Gelfond100
import Collatz.MidRange

/-!
# Round 2 · K · no Collatz `m`-cycle with `m ≤ 117`, given `hX` and the 21 rows of `G`

`no_117_cycle_of_rises` has exactly three hypotheses:

* `hX`: every `0 < n ≤ 2⁷¹` reaches 1 (the verification bound, as in `no_114_cycle_barina_only`);
* `h2`: `TwoRiseBound N B` for the 13 pairs of `G2_117`;
* `h3`: `ThreeRiseBound N B` for the 8 pairs of `G3_117`.

`MCycles/NoRhin117.lean` discharges `h2` and `h3` with the kernel-checked grid lemmas of the
repository (`grid111_ok`, `grid3_114_ok`); then only `hX` remains. Everything else is proved here
or in Marshall's library: the effective measure `EffMeasure` comes from `Gelfond.effMeasure100`
(`MCycles/Gelfond100.lean`) and `effMeasure_of_100`, the ceiling `K < 10²⁶` from `ceilOK`, the rest
from the cuts of `Data117.lean`.

Note: this route does not use the historical chain `no_111/112/113/114_cycle…` nor its data
(`M112`–`M114`, Marshall's `MCycle103`–`MCycle111`); every `1 ≤ m ≤ 117` is excluded at once.
-/

namespace MCycles.R2

open Collatz

set_option maxRecDepth 100000

/-- The cuts cover `1 ≤ K < 10²⁶`. -/
theorem cuts117_cover : coverOK 1 (10 ^ 26) cuts117 = true := by decide +kernel

/-- Every cut passes its check (Farey neighbours, rank tests through the recursion, cost). -/
theorem cuts117_ok : cuts117.all (cutOK 117 grid117) = true := by decide +kernel

/-- Marshall's ceiling check `K ≥ 10²⁶` for every `1 ≤ m ≤ 117`. -/
theorem ceil117 : ∀ m, 1 ≤ m → m ≤ 117 → ceilOK m (10 ^ 26) = true := by decide +kernel

/-- The rows of `grid117` are valid once the 21 bounds of `G` are. -/
theorem grid117_rises (h2 : ∀ e ∈ G2_117, TwoRiseBound e.1 e.2)
    (h3 : ∀ e ∈ G3_117, ThreeRiseBound e.1 e.2) :
    ∀ row ∈ grid117, RiseBound row.1 row.2.1 row.2.2 := by
  intro row hrow
  rcases List.mem_append.mp hrow with h | h
  · obtain ⟨e, he, rfl⟩ := List.mem_map.mp h
    exact riseBound_two (h2 e he)
  · obtain ⟨e, he, rfl⟩ := List.mem_map.mp h
    exact riseBound_three (h3 e he)

/-- Every element of a nontrivial cycle exceeds `2⁷¹` under `hX` (the statement of Marshall's
`cycle_gt_of_verified`, re-proved here so that the heavy module `Collatz.MCycle101` is not needed). -/
theorem cycle_gt_of_hX (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1) {x p : ℕ}
    (hx : 0 < x) (hp : 0 < p) (hcyc : T^[p] x = x) (hx1 : x ≠ 1) (hx2 : x ≠ 2) :
    ∀ j, 2 ^ 71 < T^[j] x := by
  intro j
  by_contra h
  exact cycle_not_reaches_one hp hcyc hx1 hx2 j (hX _ (iterate_T_pos hx j) (by omega))

/-- **No Collatz `m`-cycle with `m ≤ 117`**, given `hX` and the 21 rise bounds of `G`. -/
theorem no_117_cycle_of_rises (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (h2 : ∀ e ∈ G2_117, TwoRiseBound e.1 e.2) (h3 : ∀ e ∈ G3_117, ThreeRiseBound e.1 e.2) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 118 ≤ numLocalMin x p := by
  intro x p hx hp hcyc hx1 hx2
  by_contra hm
  push Not at hm
  exact no_cycle_of_cuts (effMeasure_of_100 Gelfond.effMeasure100) (grid117_rises h2 h3) ceil117
    cuts117_cover cuts117_ok hx hp hcyc (by omega) (cycle_gt_of_hX hX hx hp hcyc hx1 hx2)

end MCycles.R2
