import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 260..263
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_260 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_260 = true := by
  decide +kernel

theorem certs112_261 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_261 = true := by
  decide +kernel

theorem certs112_262 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_262 = true := by
  decide +kernel

theorem certs112_263 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_263 = true := by
  decide +kernel

end Collatz
