import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 192..195
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_192 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_192 = true := by
  decide +kernel

theorem certs112_193 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_193 = true := by
  decide +kernel

theorem certs112_194 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_194 = true := by
  decide +kernel

theorem certs112_195 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_195 = true := by
  decide +kernel

end Collatz
