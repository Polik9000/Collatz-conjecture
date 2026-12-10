import Collatz.EffMeasure

/-! Phase 5.43 dev check: (1) the two ceiling checks that `MCycles/NoRhin113.lean` needs, with the
`Kceil` values of `data112` and `data113`, by `decide +kernel`; (2) a negative control; -/

namespace Collatz

theorem ceil112 : ceilOK 112 50660226781917416279566755 = true := by decide +kernel
theorem ceil113 : ceilOK 113 80294559741495009681921412 = true := by decide +kernel
theorem ceil114 : ceilOK 114 128673091319053792893574139 = true := by decide +kernel
theorem ceil112_small : ceilOK 112 (10 ^ 20) = false := by decide +kernel

#print axioms ceil112
#print axioms ceil113
#print axioms ceil114
#print axioms ceil112_small

end Collatz
