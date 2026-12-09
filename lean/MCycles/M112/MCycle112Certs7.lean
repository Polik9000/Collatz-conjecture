import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 24..27
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_24 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_24 = true := by
  decide +kernel

theorem certs112_25 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_25 = true := by
  decide +kernel

theorem certs112_26 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_26 = true := by
  decide +kernel

theorem certs112_27 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_27 = true := by
  decide +kernel

end Collatz
