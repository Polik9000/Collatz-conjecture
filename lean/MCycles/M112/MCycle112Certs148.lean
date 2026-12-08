import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 588..591
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_588 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_588 = true := by
  decide +kernel

theorem certs112_589 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_589 = true := by
  decide +kernel

theorem certs112_590 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_590 = true := by
  decide +kernel

theorem certs112_591 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_591 = true := by
  decide +kernel

end Collatz
