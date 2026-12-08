import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1164..1167
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1164 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1164 = true := by
  decide +kernel

theorem certs112_1165 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1165 = true := by
  decide +kernel

theorem certs112_1166 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1166 = true := by
  decide +kernel

theorem certs112_1167 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1167 = true := by
  decide +kernel

end Collatz
