import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 348..351
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_348 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_348 = true := by
  decide +kernel

theorem certs112_349 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_349 = true := by
  decide +kernel

theorem certs112_350 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_350 = true := by
  decide +kernel

theorem certs112_351 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_351 = true := by
  decide +kernel

end Collatz
