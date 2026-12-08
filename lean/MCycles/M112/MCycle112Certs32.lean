import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 124..127
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_124 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_124 = true := by
  decide +kernel

theorem certs112_125 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_125 = true := by
  decide +kernel

theorem certs112_126 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_126 = true := by
  decide +kernel

theorem certs112_127 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_127 = true := by
  decide +kernel

end Collatz
