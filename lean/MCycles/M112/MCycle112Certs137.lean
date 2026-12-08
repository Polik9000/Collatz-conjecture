import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 544..547
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_544 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_544 = true := by
  decide +kernel

theorem certs112_545 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_545 = true := by
  decide +kernel

theorem certs112_546 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_546 = true := by
  decide +kernel

theorem certs112_547 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_547 = true := by
  decide +kernel

end Collatz
