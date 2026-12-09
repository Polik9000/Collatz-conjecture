import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 0..3
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_0 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_0 = true := by
  decide +kernel

theorem certs112_1 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1 = true := by
  decide +kernel

theorem certs112_2 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_2 = true := by
  decide +kernel

theorem certs112_3 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_3 = true := by
  decide +kernel

end Collatz
