import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 392..395
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_392 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_392 = true := by
  decide +kernel

theorem certs112_393 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_393 = true := by
  decide +kernel

theorem certs112_394 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_394 = true := by
  decide +kernel

theorem certs112_395 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_395 = true := by
  decide +kernel

end Collatz
