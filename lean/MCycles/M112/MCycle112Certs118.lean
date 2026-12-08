import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 468..471
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_468 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_468 = true := by
  decide +kernel

theorem certs112_469 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_469 = true := by
  decide +kernel

theorem certs112_470 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_470 = true := by
  decide +kernel

theorem certs112_471 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_471 = true := by
  decide +kernel

end Collatz
