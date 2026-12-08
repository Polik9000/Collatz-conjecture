import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1000..1003
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1000 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1000 = true := by
  decide +kernel

theorem certs112_1001 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1001 = true := by
  decide +kernel

theorem certs112_1002 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1002 = true := by
  decide +kernel

theorem certs112_1003 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1003 = true := by
  decide +kernel

end Collatz
