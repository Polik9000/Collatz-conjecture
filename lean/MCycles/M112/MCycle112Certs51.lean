import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 200..203
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_200 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_200 = true := by
  decide +kernel

theorem certs112_201 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_201 = true := by
  decide +kernel

theorem certs112_202 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_202 = true := by
  decide +kernel

theorem certs112_203 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_203 = true := by
  decide +kernel

end Collatz
