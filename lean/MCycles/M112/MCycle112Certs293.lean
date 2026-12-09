import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1168..1171
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1168 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1168 = true := by
  decide +kernel

theorem certs112_1169 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1169 = true := by
  decide +kernel

theorem certs112_1170 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1170 = true := by
  decide +kernel

theorem certs112_1171 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1171 = true := by
  decide +kernel

end Collatz
