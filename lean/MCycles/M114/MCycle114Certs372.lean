import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1484..1487
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1484 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1484 = true := by
  decide +kernel

theorem certs114_1485 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1485 = true := by
  decide +kernel

theorem certs114_1486 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1486 = true := by
  decide +kernel

theorem certs114_1487 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1487 = true := by
  decide +kernel

end Collatz
