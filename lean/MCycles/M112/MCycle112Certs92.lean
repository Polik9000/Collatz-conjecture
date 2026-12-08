import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 364..367
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_364 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_364 = true := by
  decide +kernel

theorem certs112_365 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_365 = true := by
  decide +kernel

theorem certs112_366 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_366 = true := by
  decide +kernel

theorem certs112_367 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_367 = true := by
  decide +kernel

end Collatz
