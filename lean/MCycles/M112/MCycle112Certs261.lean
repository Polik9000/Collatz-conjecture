import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1040..1043
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1040 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1040 = true := by
  decide +kernel

theorem certs112_1041 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1041 = true := by
  decide +kernel

theorem certs112_1042 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1042 = true := by
  decide +kernel

theorem certs112_1043 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1043 = true := by
  decide +kernel

end Collatz
