import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1068..1071
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1068 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1068 = true := by
  decide +kernel

theorem certs112_1069 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1069 = true := by
  decide +kernel

theorem certs112_1070 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1070 = true := by
  decide +kernel

theorem certs112_1071 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1071 = true := by
  decide +kernel

end Collatz
