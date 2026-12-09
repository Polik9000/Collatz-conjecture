import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 592..595
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_592 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_592 = true := by
  decide +kernel

theorem certs112_593 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_593 = true := by
  decide +kernel

theorem certs112_594 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_594 = true := by
  decide +kernel

theorem certs112_595 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_595 = true := by
  decide +kernel

end Collatz
