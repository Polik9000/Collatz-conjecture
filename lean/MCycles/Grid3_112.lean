import Collatz.MCycleGrid3_111
import MCycles.J845.All

/-!
# The three-rise grid for `m = 112`

Marshall's `grid3_111` with one new point, `B3(845) ≤ 866`. The new bound is proved by the packed
join (`MCycles.Join3`, certificate in `MCycles/J845/`), not by Marshall's `lRangeOK3`.
-/

namespace Collatz

/-- The three-rise bounds `(N, B)` used for `m = 112`. -/
def grid3_112 : List (ℕ × ℕ) := grid3_111 ++ [(845, 866)]

theorem grid3_112_ok : ∀ e ∈ grid3_112, ThreeRiseBound e.1 e.2 := by
  intro e h
  rcases List.mem_append.mp h with h | h
  · exact grid3_111_ok e h
  · rcases List.mem_singleton.mp h with rfl
    exact threeRiseBound_of_allTriples MCycles.Join3.allTriples_845_866

end Collatz
