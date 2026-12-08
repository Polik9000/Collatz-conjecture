import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 536..539
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_536 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_536 = true := by
  decide +kernel

theorem certs112_537 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_537 = true := by
  decide +kernel

theorem certs112_538 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_538 = true := by
  decide +kernel

theorem certs112_539 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_539 = true := by
  decide +kernel

end Collatz
