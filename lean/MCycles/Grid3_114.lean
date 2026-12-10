import MCycles.Grid3_114Def
import MCycles.Grid3_113
import MCycles.J2141.All

/-!
# The three-rise bounds of `grid3_114`

The new point `(2141, 2159)` is proved with the packed join of `MCycles/Join3.lean` (modules
`MCycles/J2141/`); the other points are those of `grid3_113`.
-/

namespace Collatz

theorem grid3_114_ok : ∀ e ∈ grid3_114, ThreeRiseBound e.1 e.2 := by
  intro e h
  rcases List.mem_append.mp h with h | h
  · exact grid3_113_ok e h
  · simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
    rcases h with rfl
    exact threeRiseBound_of_allTriples MCycles.Join3.allTriples_2141_2159

end Collatz
