import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 236..239
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_236 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_236 = true := by
  decide +kernel

theorem certs112_237 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_237 = true := by
  decide +kernel

theorem certs112_238 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_238 = true := by
  decide +kernel

theorem certs112_239 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_239 = true := by
  decide +kernel

end Collatz
