import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 460..463
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_460 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_460 = true := by
  decide +kernel

theorem certs112_461 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_461 = true := by
  decide +kernel

theorem certs112_462 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_462 = true := by
  decide +kernel

theorem certs112_463 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_463 = true := by
  decide +kernel

end Collatz
