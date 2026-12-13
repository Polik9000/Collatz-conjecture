import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1572..1575
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1572 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1572 = true := by
  decide +kernel

theorem certs114_1573 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1573 = true := by
  decide +kernel

theorem certs114_1574 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1574 = true := by
  decide +kernel

theorem certs114_1575 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1575 = true := by
  decide +kernel

end Collatz
