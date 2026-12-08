import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 428..431
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_428 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_428 = true := by
  decide +kernel

theorem certs112_429 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_429 = true := by
  decide +kernel

theorem certs112_430 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_430 = true := by
  decide +kernel

theorem certs112_431 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_431 = true := by
  decide +kernel

end Collatz
