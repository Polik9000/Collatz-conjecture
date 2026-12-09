import Collatz.MCycleGrid3_111

/-!
# The three-rise grid for `m = 112` (definition only)

Kept apart from its proof (`MCycles/Grid3_112.lean`) so that the certificate modules of `m = 112`,
which need only the list, do not depend on the proof of the new bound.
-/

namespace Collatz

/-- The three-rise bounds `(N, B)` used for `m = 112`. -/
def grid3_112 : List (ℕ × ℕ) := grid3_111 ++ [(845, 866)]

end Collatz
