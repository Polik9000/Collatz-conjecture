import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 564..567
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_564 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_564 = true := by
  decide +kernel

theorem certs112_565 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_565 = true := by
  decide +kernel

theorem certs112_566 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_566 = true := by
  decide +kernel

theorem certs112_567 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_567 = true := by
  decide +kernel

end Collatz
