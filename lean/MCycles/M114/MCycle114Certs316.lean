import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1260..1263
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1260 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1260 = true := by
  decide +kernel

theorem certs114_1261 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1261 = true := by
  decide +kernel

theorem certs114_1262 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1262 = true := by
  decide +kernel

theorem certs114_1263 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1263 = true := by
  decide +kernel

end Collatz
