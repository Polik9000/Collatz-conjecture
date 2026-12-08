import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 156..159
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_156 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_156 = true := by
  decide +kernel

theorem certs112_157 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_157 = true := by
  decide +kernel

theorem certs112_158 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_158 = true := by
  decide +kernel

theorem certs112_159 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_159 = true := by
  decide +kernel

end Collatz
