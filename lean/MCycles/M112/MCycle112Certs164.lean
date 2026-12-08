import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 652..655
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_652 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_652 = true := by
  decide +kernel

theorem certs112_653 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_653 = true := by
  decide +kernel

theorem certs112_654 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_654 = true := by
  decide +kernel

theorem certs112_655 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_655 = true := by
  decide +kernel

end Collatz
