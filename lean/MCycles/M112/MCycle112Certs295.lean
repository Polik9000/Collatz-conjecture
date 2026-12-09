import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1176..1179
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1176 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1176 = true := by
  decide +kernel

theorem certs112_1177 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1177 = true := by
  decide +kernel

theorem certs112_1178 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1178 = true := by
  decide +kernel

theorem certs112_1179 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1179 = true := by
  decide +kernel

end Collatz
