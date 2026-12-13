import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1312..1315
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1312 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1312 = true := by
  decide +kernel

theorem certs114_1313 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1313 = true := by
  decide +kernel

theorem certs114_1314 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1314 = true := by
  decide +kernel

theorem certs114_1315 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1315 = true := by
  decide +kernel

end Collatz
