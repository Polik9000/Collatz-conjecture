import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 484..487
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_484 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_484 = true := by
  decide +kernel

theorem certs112_485 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_485 = true := by
  decide +kernel

theorem certs112_486 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_486 = true := by
  decide +kernel

theorem certs112_487 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_487 = true := by
  decide +kernel

end Collatz
