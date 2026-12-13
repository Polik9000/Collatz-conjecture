import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1132..1135
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1132 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1132 = true := by
  decide +kernel

theorem certs114_1133 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1133 = true := by
  decide +kernel

theorem certs114_1134 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1134 = true := by
  decide +kernel

theorem certs114_1135 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1135 = true := by
  decide +kernel

end Collatz
