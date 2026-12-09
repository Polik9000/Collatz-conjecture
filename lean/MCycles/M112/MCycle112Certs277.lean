import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1104..1107
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1104 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1104 = true := by
  decide +kernel

theorem certs112_1105 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1105 = true := by
  decide +kernel

theorem certs112_1106 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1106 = true := by
  decide +kernel

theorem certs112_1107 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1107 = true := by
  decide +kernel

end Collatz
