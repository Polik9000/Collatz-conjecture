import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 440..443
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_440 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_440 = true := by
  decide +kernel

theorem certs112_441 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_441 = true := by
  decide +kernel

theorem certs112_442 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_442 = true := by
  decide +kernel

theorem certs112_443 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_443 = true := by
  decide +kernel

end Collatz
