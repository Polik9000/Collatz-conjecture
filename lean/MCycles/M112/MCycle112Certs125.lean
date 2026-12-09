import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 496..499
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_496 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_496 = true := by
  decide +kernel

theorem certs112_497 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_497 = true := by
  decide +kernel

theorem certs112_498 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_498 = true := by
  decide +kernel

theorem certs112_499 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_499 = true := by
  decide +kernel

end Collatz
