import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 284..287
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_284 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_284 = true := by
  decide +kernel

theorem certs112_285 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_285 = true := by
  decide +kernel

theorem certs112_286 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_286 = true := by
  decide +kernel

theorem certs112_287 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_287 = true := by
  decide +kernel

end Collatz
