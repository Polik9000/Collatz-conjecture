import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 456..459
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_456 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_456 = true := by
  decide +kernel

theorem certs112_457 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_457 = true := by
  decide +kernel

theorem certs112_458 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_458 = true := by
  decide +kernel

theorem certs112_459 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_459 = true := by
  decide +kernel

end Collatz
