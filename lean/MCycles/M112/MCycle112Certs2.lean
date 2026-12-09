import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 4..7
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_4 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_4 = true := by
  decide +kernel

theorem certs112_5 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_5 = true := by
  decide +kernel

theorem certs112_6 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_6 = true := by
  decide +kernel

theorem certs112_7 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_7 = true := by
  decide +kernel

end Collatz
