import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1560..1563
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1560 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1560 = true := by
  decide +kernel

theorem certs114_1561 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1561 = true := by
  decide +kernel

theorem certs114_1562 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1562 = true := by
  decide +kernel

theorem certs114_1563 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1563 = true := by
  decide +kernel

end Collatz
