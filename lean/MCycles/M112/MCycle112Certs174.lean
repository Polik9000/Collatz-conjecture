import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 692..695
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_692 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_692 = true := by
  decide +kernel

theorem certs112_693 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_693 = true := by
  decide +kernel

theorem certs112_694 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_694 = true := by
  decide +kernel

theorem certs112_695 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_695 = true := by
  decide +kernel

end Collatz
