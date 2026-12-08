import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1140..1143
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1140 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1140 = true := by
  decide +kernel

theorem certs112_1141 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1141 = true := by
  decide +kernel

theorem certs112_1142 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1142 = true := by
  decide +kernel

theorem certs112_1143 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1143 = true := by
  decide +kernel

end Collatz
