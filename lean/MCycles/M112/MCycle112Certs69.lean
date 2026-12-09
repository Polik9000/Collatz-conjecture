import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 272..275
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_272 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_272 = true := by
  decide +kernel

theorem certs112_273 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_273 = true := by
  decide +kernel

theorem certs112_274 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_274 = true := by
  decide +kernel

theorem certs112_275 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_275 = true := by
  decide +kernel

end Collatz
