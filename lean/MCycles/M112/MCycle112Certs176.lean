import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 700..703
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_700 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_700 = true := by
  decide +kernel

theorem certs112_701 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_701 = true := by
  decide +kernel

theorem certs112_702 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_702 = true := by
  decide +kernel

theorem certs112_703 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_703 = true := by
  decide +kernel

end Collatz
