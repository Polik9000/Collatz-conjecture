import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1136..1139
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1136 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1136 = true := by
  decide +kernel

theorem certs112_1137 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1137 = true := by
  decide +kernel

theorem certs112_1138 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1138 = true := by
  decide +kernel

theorem certs112_1139 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1139 = true := by
  decide +kernel

end Collatz
