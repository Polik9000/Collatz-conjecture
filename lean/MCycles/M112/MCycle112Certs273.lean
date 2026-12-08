import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1088..1091
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1088 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1088 = true := by
  decide +kernel

theorem certs112_1089 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1089 = true := by
  decide +kernel

theorem certs112_1090 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1090 = true := by
  decide +kernel

theorem certs112_1091 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1091 = true := by
  decide +kernel

end Collatz
