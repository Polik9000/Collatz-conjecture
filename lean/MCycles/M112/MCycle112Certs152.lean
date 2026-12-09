import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 604..607
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_604 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_604 = true := by
  decide +kernel

theorem certs112_605 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_605 = true := by
  decide +kernel

theorem certs112_606 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_606 = true := by
  decide +kernel

theorem certs112_607 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_607 = true := by
  decide +kernel

end Collatz
