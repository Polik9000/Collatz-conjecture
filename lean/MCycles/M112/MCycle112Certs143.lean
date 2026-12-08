import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 568..571
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_568 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_568 = true := by
  decide +kernel

theorem certs112_569 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_569 = true := by
  decide +kernel

theorem certs112_570 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_570 = true := by
  decide +kernel

theorem certs112_571 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_571 = true := by
  decide +kernel

end Collatz
