import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 476..479
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_476 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_476 = true := by
  decide +kernel

theorem certs112_477 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_477 = true := by
  decide +kernel

theorem certs112_478 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_478 = true := by
  decide +kernel

theorem certs112_479 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_479 = true := by
  decide +kernel

end Collatz
