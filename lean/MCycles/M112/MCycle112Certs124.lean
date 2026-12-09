import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 492..495
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_492 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_492 = true := by
  decide +kernel

theorem certs112_493 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_493 = true := by
  decide +kernel

theorem certs112_494 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_494 = true := by
  decide +kernel

theorem certs112_495 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_495 = true := by
  decide +kernel

end Collatz
