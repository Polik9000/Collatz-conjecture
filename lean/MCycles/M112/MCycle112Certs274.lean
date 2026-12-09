import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1092..1095
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1092 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1092 = true := by
  decide +kernel

theorem certs112_1093 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1093 = true := by
  decide +kernel

theorem certs112_1094 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1094 = true := by
  decide +kernel

theorem certs112_1095 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1095 = true := by
  decide +kernel

end Collatz
