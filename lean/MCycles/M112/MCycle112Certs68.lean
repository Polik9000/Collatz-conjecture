import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 268..271
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_268 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_268 = true := by
  decide +kernel

theorem certs112_269 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_269 = true := by
  decide +kernel

theorem certs112_270 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_270 = true := by
  decide +kernel

theorem certs112_271 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_271 = true := by
  decide +kernel

end Collatz
