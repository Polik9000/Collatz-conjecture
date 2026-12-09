import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 240..243
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_240 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_240 = true := by
  decide +kernel

theorem certs112_241 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_241 = true := by
  decide +kernel

theorem certs112_242 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_242 = true := by
  decide +kernel

theorem certs112_243 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_243 = true := by
  decide +kernel

end Collatz
