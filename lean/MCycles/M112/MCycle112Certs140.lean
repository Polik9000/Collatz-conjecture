import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 556..559
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_556 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_556 = true := by
  decide +kernel

theorem certs112_557 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_557 = true := by
  decide +kernel

theorem certs112_558 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_558 = true := by
  decide +kernel

theorem certs112_559 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_559 = true := by
  decide +kernel

end Collatz
