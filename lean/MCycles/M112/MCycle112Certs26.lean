import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 100..103
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_100 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_100 = true := by
  decide +kernel

theorem certs112_101 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_101 = true := by
  decide +kernel

theorem certs112_102 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_102 = true := by
  decide +kernel

theorem certs112_103 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_103 = true := by
  decide +kernel

end Collatz
