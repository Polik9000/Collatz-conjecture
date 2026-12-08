import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1044..1047
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1044 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1044 = true := by
  decide +kernel

theorem certs112_1045 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1045 = true := by
  decide +kernel

theorem certs112_1046 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1046 = true := by
  decide +kernel

theorem certs112_1047 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1047 = true := by
  decide +kernel

end Collatz
