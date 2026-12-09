import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 608..611
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_608 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_608 = true := by
  decide +kernel

theorem certs112_609 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_609 = true := by
  decide +kernel

theorem certs112_610 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_610 = true := by
  decide +kernel

theorem certs112_611 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_611 = true := by
  decide +kernel

end Collatz
