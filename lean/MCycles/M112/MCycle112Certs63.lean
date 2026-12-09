import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 248..251
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_248 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_248 = true := by
  decide +kernel

theorem certs112_249 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_249 = true := by
  decide +kernel

theorem certs112_250 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_250 = true := by
  decide +kernel

theorem certs112_251 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_251 = true := by
  decide +kernel

end Collatz
