import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1172..1175
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1172 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1172 = true := by
  decide +kernel

theorem certs112_1173 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1173 = true := by
  decide +kernel

theorem certs112_1174 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1174 = true := by
  decide +kernel

theorem certs112_1175 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1175 = true := by
  decide +kernel

end Collatz
