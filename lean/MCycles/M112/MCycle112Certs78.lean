import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 308..311
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_308 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_308 = true := by
  decide +kernel

theorem certs112_309 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_309 = true := by
  decide +kernel

theorem certs112_310 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_310 = true := by
  decide +kernel

theorem certs112_311 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_311 = true := by
  decide +kernel

end Collatz
