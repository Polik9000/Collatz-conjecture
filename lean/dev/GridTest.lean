import MCycles.Join3
import Collatz.MCycleSteps3

/-! Phase 5.42 dev check: the tactic script of `Grid3_113.lean`, with the grid and the six
`AllTriples` facts as hypotheses (the real ones need hours of build). -/

namespace Collatz
open ThreeRise

example (g : List (ℕ × ℕ)) (hg : ∀ e ∈ g, ThreeRiseBound e.1 e.2)
    (h1 : AllTriples 731 747) (h2 : AllTriples 767 785) (h3 : AllTriples 845 866)
    (h4 : AllTriples 1185 1203) (h5 : AllTriples 1244 1268) (h6 : AllTriples 1371 1390) :
    ∀ e ∈ g ++ [(731, 747), (767, 785), (845, 866), (1185, 1203), (1244, 1268), (1371, 1390)],
      ThreeRiseBound e.1 e.2 := by
  intro e h
  rcases List.mem_append.mp h with h | h
  · exact hg e h
  · simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
    rcases h with rfl | rfl | rfl | rfl | rfl | rfl
    · exact threeRiseBound_of_allTriples h1
    · exact threeRiseBound_of_allTriples h2
    · exact threeRiseBound_of_allTriples h3
    · exact threeRiseBound_of_allTriples h4
    · exact threeRiseBound_of_allTriples h5
    · exact threeRiseBound_of_allTriples h6

end Collatz
