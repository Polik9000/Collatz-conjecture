import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 292..295
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_292 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_292 = true := by
  decide +kernel

theorem certs112_293 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_293 = true := by
  decide +kernel

theorem certs112_294 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_294 = true := by
  decide +kernel

theorem certs112_295 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_295 = true := by
  decide +kernel

end Collatz
