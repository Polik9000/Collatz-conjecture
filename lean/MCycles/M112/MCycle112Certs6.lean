import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 20..23
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_20 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_20 = true := by
  decide +kernel

theorem certs112_21 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_21 = true := by
  decide +kernel

theorem certs112_22 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_22 = true := by
  decide +kernel

theorem certs112_23 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_23 = true := by
  decide +kernel

end Collatz
