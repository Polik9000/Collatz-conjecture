import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1144..1147
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1144 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1144 = true := by
  decide +kernel

theorem certs112_1145 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1145 = true := by
  decide +kernel

theorem certs112_1146 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1146 = true := by
  decide +kernel

theorem certs112_1147 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1147 = true := by
  decide +kernel

end Collatz
