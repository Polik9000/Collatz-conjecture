import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 132..135
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_132 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_132 = true := by
  decide +kernel

theorem certs112_133 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_133 = true := by
  decide +kernel

theorem certs112_134 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_134 = true := by
  decide +kernel

theorem certs112_135 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_135 = true := by
  decide +kernel

end Collatz
