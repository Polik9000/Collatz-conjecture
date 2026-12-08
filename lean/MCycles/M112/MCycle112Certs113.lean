import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 448..451
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_448 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_448 = true := by
  decide +kernel

theorem certs112_449 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_449 = true := by
  decide +kernel

theorem certs112_450 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_450 = true := by
  decide +kernel

theorem certs112_451 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_451 = true := by
  decide +kernel

end Collatz
