import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 624..627
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_624 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_624 = true := by
  decide +kernel

theorem certs112_625 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_625 = true := by
  decide +kernel

theorem certs112_626 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_626 = true := by
  decide +kernel

theorem certs112_627 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_627 = true := by
  decide +kernel

end Collatz
