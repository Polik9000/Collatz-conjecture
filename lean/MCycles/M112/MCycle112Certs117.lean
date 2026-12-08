import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 464..467
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_464 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_464 = true := by
  decide +kernel

theorem certs112_465 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_465 = true := by
  decide +kernel

theorem certs112_466 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_466 = true := by
  decide +kernel

theorem certs112_467 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_467 = true := by
  decide +kernel

end Collatz
