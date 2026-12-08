import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 696..699
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_696 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_696 = true := by
  decide +kernel

theorem certs112_697 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_697 = true := by
  decide +kernel

theorem certs112_698 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_698 = true := by
  decide +kernel

theorem certs112_699 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_699 = true := by
  decide +kernel

end Collatz
