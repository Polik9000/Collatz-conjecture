import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 532..535
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_532 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_532 = true := by
  decide +kernel

theorem certs112_533 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_533 = true := by
  decide +kernel

theorem certs112_534 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_534 = true := by
  decide +kernel

theorem certs112_535 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_535 = true := by
  decide +kernel

end Collatz
