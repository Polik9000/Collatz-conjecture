import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 404..407
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_404 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_404 = true := by
  decide +kernel

theorem certs112_405 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_405 = true := by
  decide +kernel

theorem certs112_406 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_406 = true := by
  decide +kernel

theorem certs112_407 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_407 = true := by
  decide +kernel

end Collatz
