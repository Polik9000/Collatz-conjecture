import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 400..403
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_400 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_400 = true := by
  decide +kernel

theorem certs112_401 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_401 = true := by
  decide +kernel

theorem certs112_402 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_402 = true := by
  decide +kernel

theorem certs112_403 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_403 = true := by
  decide +kernel

end Collatz
