import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 620..623
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_620 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_620 = true := by
  decide +kernel

theorem certs112_621 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_621 = true := by
  decide +kernel

theorem certs112_622 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_622 = true := by
  decide +kernel

theorem certs112_623 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_623 = true := by
  decide +kernel

end Collatz
