import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 420..423
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_420 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_420 = true := by
  decide +kernel

theorem certs112_421 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_421 = true := by
  decide +kernel

theorem certs112_422 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_422 = true := by
  decide +kernel

theorem certs112_423 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_423 = true := by
  decide +kernel

end Collatz
