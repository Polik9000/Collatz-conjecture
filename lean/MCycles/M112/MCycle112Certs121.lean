import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 480..483
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_480 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_480 = true := by
  decide +kernel

theorem certs112_481 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_481 = true := by
  decide +kernel

theorem certs112_482 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_482 = true := by
  decide +kernel

theorem certs112_483 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_483 = true := by
  decide +kernel

end Collatz
