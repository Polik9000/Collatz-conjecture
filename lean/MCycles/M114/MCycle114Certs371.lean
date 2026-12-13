import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1480..1483
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1480 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1480 = true := by
  decide +kernel

theorem certs114_1481 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1481 = true := by
  decide +kernel

theorem certs114_1482 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1482 = true := by
  decide +kernel

theorem certs114_1483 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1483 = true := by
  decide +kernel

end Collatz
