import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1472..1475
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1472 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1472 = true := by
  decide +kernel

theorem certs114_1473 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1473 = true := by
  decide +kernel

theorem certs114_1474 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1474 = true := by
  decide +kernel

theorem certs114_1475 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1475 = true := by
  decide +kernel

end Collatz
