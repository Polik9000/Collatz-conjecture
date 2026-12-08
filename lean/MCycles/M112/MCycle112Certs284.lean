import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1132..1135
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1132 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1132 = true := by
  decide +kernel

theorem certs112_1133 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1133 = true := by
  decide +kernel

theorem certs112_1134 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1134 = true := by
  decide +kernel

theorem certs112_1135 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1135 = true := by
  decide +kernel

end Collatz
