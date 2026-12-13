import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1296..1299
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1296 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1296 = true := by
  decide +kernel

theorem certs114_1297 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1297 = true := by
  decide +kernel

theorem certs114_1298 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1298 = true := by
  decide +kernel

theorem certs114_1299 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1299 = true := by
  decide +kernel

end Collatz
