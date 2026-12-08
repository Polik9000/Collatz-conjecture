import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 412..415
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_412 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_412 = true := by
  decide +kernel

theorem certs112_413 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_413 = true := by
  decide +kernel

theorem certs112_414 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_414 = true := by
  decide +kernel

theorem certs112_415 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_415 = true := by
  decide +kernel

end Collatz
