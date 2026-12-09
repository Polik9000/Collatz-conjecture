import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 12..15
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_12 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_12 = true := by
  decide +kernel

theorem certs112_13 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_13 = true := by
  decide +kernel

theorem certs112_14 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_14 = true := by
  decide +kernel

theorem certs112_15 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_15 = true := by
  decide +kernel

end Collatz
