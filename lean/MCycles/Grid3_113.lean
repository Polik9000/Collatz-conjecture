import MCycles.Grid3_113Def
import Collatz.MCycleGrid3_111
import MCycles.J731.All
import MCycles.J767.All
import MCycles.J845.All
import MCycles.J1185.All
import MCycles.J1244.All
import MCycles.J1371.All

/-!
# The three-rise bounds of `grid3_113`

The six new points are proved with the packed join of `MCycles/Join3.lean` (modules
`MCycles/J<N>/`); the points of `grid3_111` are Marshall's.
-/

namespace Collatz

theorem grid3_113_ok : ∀ e ∈ grid3_113, ThreeRiseBound e.1 e.2 := by
  intro e h
  rcases List.mem_append.mp h with h | h
  · exact grid3_111_ok e h
  · simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
    rcases h with rfl | rfl | rfl | rfl | rfl | rfl
    · exact threeRiseBound_of_allTriples MCycles.Join3.allTriples_731_747
    · exact threeRiseBound_of_allTriples MCycles.Join3.allTriples_767_785
    · exact threeRiseBound_of_allTriples MCycles.Join3.allTriples_845_866
    · exact threeRiseBound_of_allTriples MCycles.Join3.allTriples_1185_1203
    · exact threeRiseBound_of_allTriples MCycles.Join3.allTriples_1244_1268
    · exact threeRiseBound_of_allTriples MCycles.Join3.allTriples_1371_1390

end Collatz
