import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 520..523
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_520 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_520 = true := by
  decide +kernel

theorem certs112_521 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_521 = true := by
  decide +kernel

theorem certs112_522 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_522 = true := by
  decide +kernel

theorem certs112_523 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_523 = true := by
  decide +kernel

end Collatz
