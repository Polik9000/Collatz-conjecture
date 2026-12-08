import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 128..131
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_128 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_128 = true := by
  decide +kernel

theorem certs112_129 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_129 = true := by
  decide +kernel

theorem certs112_130 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_130 = true := by
  decide +kernel

theorem certs112_131 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_131 = true := by
  decide +kernel

end Collatz
