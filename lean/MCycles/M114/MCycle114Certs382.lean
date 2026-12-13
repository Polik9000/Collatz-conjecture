import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1524..1527
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1524 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1524 = true := by
  decide +kernel

theorem certs114_1525 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1525 = true := by
  decide +kernel

theorem certs114_1526 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1526 = true := by
  decide +kernel

theorem certs114_1527 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1527 = true := by
  decide +kernel

end Collatz
