import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1128..1131
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1128 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1128 = true := by
  decide +kernel

theorem certs112_1129 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1129 = true := by
  decide +kernel

theorem certs112_1130 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1130 = true := by
  decide +kernel

theorem certs112_1131 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1131 = true := by
  decide +kernel

end Collatz
