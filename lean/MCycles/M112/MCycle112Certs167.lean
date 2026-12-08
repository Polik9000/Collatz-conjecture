import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 664..667
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_664 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_664 = true := by
  decide +kernel

theorem certs112_665 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_665 = true := by
  decide +kernel

theorem certs112_666 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_666 = true := by
  decide +kernel

theorem certs112_667 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_667 = true := by
  decide +kernel

end Collatz
