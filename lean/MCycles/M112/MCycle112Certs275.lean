import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1096..1099
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1096 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1096 = true := by
  decide +kernel

theorem certs112_1097 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1097 = true := by
  decide +kernel

theorem certs112_1098 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1098 = true := by
  decide +kernel

theorem certs112_1099 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1099 = true := by
  decide +kernel

end Collatz
