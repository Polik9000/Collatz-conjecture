import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1076..1079
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1076 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1076 = true := by
  decide +kernel

theorem certs112_1077 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1077 = true := by
  decide +kernel

theorem certs112_1078 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1078 = true := by
  decide +kernel

theorem certs112_1079 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1079 = true := by
  decide +kernel

end Collatz
