import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 640..643
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_640 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_640 = true := by
  decide +kernel

theorem certs112_641 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_641 = true := by
  decide +kernel

theorem certs112_642 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_642 = true := by
  decide +kernel

theorem certs112_643 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_643 = true := by
  decide +kernel

end Collatz
