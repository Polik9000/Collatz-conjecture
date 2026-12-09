import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 580..583
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_580 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_580 = true := by
  decide +kernel

theorem certs112_581 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_581 = true := by
  decide +kernel

theorem certs112_582 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_582 = true := by
  decide +kernel

theorem certs112_583 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_583 = true := by
  decide +kernel

end Collatz
