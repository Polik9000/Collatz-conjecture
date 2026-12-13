import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1140..1143
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1140 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1140 = true := by
  decide +kernel

theorem certs114_1141 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1141 = true := by
  decide +kernel

theorem certs114_1142 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1142 = true := by
  decide +kernel

theorem certs114_1143 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1143 = true := by
  decide +kernel

end Collatz
