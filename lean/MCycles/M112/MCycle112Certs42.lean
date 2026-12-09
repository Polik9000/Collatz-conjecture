import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 164..167
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_164 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_164 = true := by
  decide +kernel

theorem certs112_165 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_165 = true := by
  decide +kernel

theorem certs112_166 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_166 = true := by
  decide +kernel

theorem certs112_167 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_167 = true := by
  decide +kernel

end Collatz
