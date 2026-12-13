import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1440..1443
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1440 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1440 = true := by
  decide +kernel

theorem certs114_1441 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1441 = true := by
  decide +kernel

theorem certs114_1442 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1442 = true := by
  decide +kernel

theorem certs114_1443 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1443 = true := by
  decide +kernel

end Collatz
