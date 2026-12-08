import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 596..599
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_596 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_596 = true := by
  decide +kernel

theorem certs112_597 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_597 = true := by
  decide +kernel

theorem certs112_598 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_598 = true := by
  decide +kernel

theorem certs112_599 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_599 = true := by
  decide +kernel

end Collatz
