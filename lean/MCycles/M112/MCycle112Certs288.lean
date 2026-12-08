import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1148..1151
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1148 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1148 = true := by
  decide +kernel

theorem certs112_1149 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1149 = true := by
  decide +kernel

theorem certs112_1150 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1150 = true := by
  decide +kernel

theorem certs112_1151 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1151 = true := by
  decide +kernel

end Collatz
