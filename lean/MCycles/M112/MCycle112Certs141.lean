import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 560..563
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_560 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_560 = true := by
  decide +kernel

theorem certs112_561 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_561 = true := by
  decide +kernel

theorem certs112_562 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_562 = true := by
  decide +kernel

theorem certs112_563 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_563 = true := by
  decide +kernel

end Collatz
