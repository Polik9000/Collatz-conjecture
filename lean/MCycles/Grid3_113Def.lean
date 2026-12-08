import Collatz.MCycleGrid3_111

/-!
# The three-rise grid for `m = 113` (definition only)

Kept apart from its proof (`MCycles/Grid3_113.lean`) so that the certificate modules of `m = 113`,
which need only the list, do not depend on the proofs of the new bounds.
-/

namespace Collatz

/-- The three-rise bounds `(N, B)` used for `m = 113`. -/
def grid3_113 : List (ℕ × ℕ) :=
  grid3_111 ++ [(731, 747), (767, 785), (845, 866), (1185, 1203), (1244, 1268), (1371, 1390)]

end Collatz
