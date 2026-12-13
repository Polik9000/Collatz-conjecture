import MCycles.Grid3_113Def

/-!
# The three-rise grid for `m = 114` (definition only)

One more point than `grid3_113`: `(2141, 2159)`. Kept apart from its proof (`MCycles/Grid3_114.lean`)
so that the certificate modules of `m = 114` depend only on the list.
-/

namespace Collatz

/-- The three-rise bounds `(N, B)` used for `m = 114`. -/
def grid3_114 : List (ℕ × ℕ) := grid3_113 ++ [(2141, 2159)]

end Collatz
