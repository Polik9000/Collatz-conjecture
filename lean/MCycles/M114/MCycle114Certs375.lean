import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1496..1499
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1496 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1496 = true := by
  decide +kernel

theorem certs114_1497 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1497 = true := by
  decide +kernel

theorem certs114_1498 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1498 = true := by
  decide +kernel

theorem certs114_1499 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1499 = true := by
  decide +kernel

end Collatz
