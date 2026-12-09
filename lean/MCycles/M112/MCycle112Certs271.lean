import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1080..1083
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1080 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1080 = true := by
  decide +kernel

theorem certs112_1081 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1081 = true := by
  decide +kernel

theorem certs112_1082 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1082 = true := by
  decide +kernel

theorem certs112_1083 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1083 = true := by
  decide +kernel

end Collatz
