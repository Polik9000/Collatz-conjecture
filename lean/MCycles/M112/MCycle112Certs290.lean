import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1156..1159
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1156 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1156 = true := by
  decide +kernel

theorem certs112_1157 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1157 = true := by
  decide +kernel

theorem certs112_1158 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1158 = true := by
  decide +kernel

theorem certs112_1159 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1159 = true := by
  decide +kernel

end Collatz
