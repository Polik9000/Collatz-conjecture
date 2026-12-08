import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 472..475
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_472 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_472 = true := by
  decide +kernel

theorem certs112_473 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_473 = true := by
  decide +kernel

theorem certs112_474 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_474 = true := by
  decide +kernel

theorem certs112_475 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_475 = true := by
  decide +kernel

end Collatz
