import MCycles.M112.MCycle112Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_112Def

/-!
# Certificates of the listed shapes of `data112`, chunks 1052..1055
-/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Collatz

theorem certs112_1052 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1052 = true := by
  decide +kernel

theorem certs112_1053 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1053 = true := by
  decide +kernel

theorem certs112_1054 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1054 = true := by
  decide +kernel

theorem certs112_1055 : certsOK3D 112 20 grid111 grid3_112 data112.certs shapes112_1055 = true := by
  decide +kernel

end Collatz
