import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 524..527
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_524 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_524 = true := by
  decide +kernel

theorem certs112_525 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_525 = true := by
  decide +kernel

theorem certs112_526 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_526 = true := by
  decide +kernel

theorem certs112_527 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_527 = true := by
  decide +kernel

end Collatz
