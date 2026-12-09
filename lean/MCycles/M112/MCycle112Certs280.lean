import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1116..1119
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1116 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1116 = true := by
  decide +kernel

theorem certs112_1117 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1117 = true := by
  decide +kernel

theorem certs112_1118 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1118 = true := by
  decide +kernel

theorem certs112_1119 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1119 = true := by
  decide +kernel

end Collatz
