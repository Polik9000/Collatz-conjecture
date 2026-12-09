import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 396..399
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_396 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_396 = true := by
  decide +kernel

theorem certs112_397 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_397 = true := by
  decide +kernel

theorem certs112_398 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_398 = true := by
  decide +kernel

theorem certs112_399 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_399 = true := by
  decide +kernel

end Collatz
