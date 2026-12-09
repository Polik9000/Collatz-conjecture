import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1108..1111
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1108 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1108 = true := by
  decide +kernel

theorem certs112_1109 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1109 = true := by
  decide +kernel

theorem certs112_1110 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1110 = true := by
  decide +kernel

theorem certs112_1111 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1111 = true := by
  decide +kernel

end Collatz
