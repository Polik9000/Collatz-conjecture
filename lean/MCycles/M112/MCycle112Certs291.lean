import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1160..1163
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1160 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1160 = true := by
  decide +kernel

theorem certs112_1161 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1161 = true := by
  decide +kernel

theorem certs112_1162 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1162 = true := by
  decide +kernel

theorem certs112_1163 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1163 = true := by
  decide +kernel

end Collatz
