import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 452..455
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_452 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_452 = true := by
  decide +kernel

theorem certs112_453 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_453 = true := by
  decide +kernel

theorem certs112_454 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_454 = true := by
  decide +kernel

theorem certs112_455 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_455 = true := by
  decide +kernel

end Collatz
