import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 8..11
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_8 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_8 = true := by
  decide +kernel

theorem certs112_9 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_9 = true := by
  decide +kernel

theorem certs112_10 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_10 = true := by
  decide +kernel

theorem certs112_11 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_11 = true := by
  decide +kernel

end Collatz
