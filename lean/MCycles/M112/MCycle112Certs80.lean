import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 316..319
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_316 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_316 = true := by
  decide +kernel

theorem certs112_317 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_317 = true := by
  decide +kernel

theorem certs112_318 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_318 = true := by
  decide +kernel

theorem certs112_319 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_319 = true := by
  decide +kernel

end Collatz
