import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 196..199
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_196 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_196 = true := by
  decide +kernel

theorem certs112_197 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_197 = true := by
  decide +kernel

theorem certs112_198 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_198 = true := by
  decide +kernel

theorem certs112_199 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_199 = true := by
  decide +kernel

end Collatz
