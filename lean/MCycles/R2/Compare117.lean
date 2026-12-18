import MCycles.R2.Main117

/-!
# Round 2 · K · E's original cuts give the same theorem

The cuts of the variant K1 (`cuts117`, heights 74, 75, 112) are used in `Main117.lean`. E's original
variant (`cutsE117`: heights 74, 75, 88, 120 and 400, six cuts, here cut at `10²⁶` where Marshall's
ceiling takes over) passes the same kernel checks, so it proves the same statement. Only the finite
data differ; the recursion, the arc lemma and the Farey bound are the same.
-/

namespace MCycles.R2

open Collatz

set_option maxRecDepth 100000

theorem cutsE117_cover : coverOK 1 (10 ^ 26) cutsE117 = true := by decide +kernel

theorem cutsE117_ok : cutsE117.all (cutOK 117 grid117) = true := by decide +kernel

/-- The same statement as `no_117_cycle_of_rises`, through E's original cuts. -/
theorem no_117_cycle_of_rises_E (hX : ∀ n, 0 < n → n ≤ 2 ^ 71 → Reaches T n 1)
    (h2 : ∀ e ∈ G2_117, TwoRiseBound e.1 e.2) (h3 : ∀ e ∈ G3_117, ThreeRiseBound e.1 e.2) :
    ∀ x p, 0 < x → 0 < p → T^[p] x = x → x ≠ 1 → x ≠ 2 → 118 ≤ numLocalMin x p := by
  intro x p hx hp hcyc hx1 hx2
  by_contra hm
  push Not at hm
  exact no_cycle_of_cuts (effMeasure_of_100 Gelfond.effMeasure100) (grid117_rises h2 h3) ceil117
    cutsE117_cover cutsE117_ok hx hp hcyc (by omega) (cycle_gt_of_hX hX hx hp hcyc hx1 hx2)

end MCycles.R2
