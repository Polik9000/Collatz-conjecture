import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 408..411
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_408 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_408 = true := by
  decide +kernel

theorem certs112_409 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_409 = true := by
  decide +kernel

theorem certs112_410 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_410 = true := by
  decide +kernel

theorem certs112_411 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_411 = true := by
  decide +kernel

end Collatz
