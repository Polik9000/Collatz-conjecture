import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 548..551
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_548 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_548 = true := by
  decide +kernel

theorem certs112_549 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_549 = true := by
  decide +kernel

theorem certs112_550 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_550 = true := by
  decide +kernel

theorem certs112_551 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_551 = true := by
  decide +kernel

end Collatz
