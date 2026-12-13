import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1608..1611
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1608 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1608 = true := by
  decide +kernel

theorem certs114_1609 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1609 = true := by
  decide +kernel

theorem certs114_1610 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1610 = true := by
  decide +kernel

theorem certs114_1611 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1611 = true := by
  decide +kernel

end Collatz
