import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 176..179
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_176 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_176 = true := by
  decide +kernel

theorem certs112_177 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_177 = true := by
  decide +kernel

theorem certs112_178 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_178 = true := by
  decide +kernel

theorem certs112_179 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_179 = true := by
  decide +kernel

end Collatz
