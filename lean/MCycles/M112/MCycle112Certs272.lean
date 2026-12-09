import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1084..1087
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1084 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1084 = true := by
  decide +kernel

theorem certs112_1085 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1085 = true := by
  decide +kernel

theorem certs112_1086 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1086 = true := by
  decide +kernel

theorem certs112_1087 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1087 = true := by
  decide +kernel

end Collatz
