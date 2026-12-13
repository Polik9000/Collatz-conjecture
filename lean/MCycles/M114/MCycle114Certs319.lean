import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1272..1275
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1272 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1272 = true := by
  decide +kernel

theorem certs114_1273 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1273 = true := by
  decide +kernel

theorem certs114_1274 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1274 = true := by
  decide +kernel

theorem certs114_1275 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1275 = true := by
  decide +kernel

end Collatz
