import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1636..1639
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1636 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1636 = true := by
  decide +kernel

theorem certs114_1637 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1637 = true := by
  decide +kernel

theorem certs114_1638 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1638 = true := by
  decide +kernel

theorem certs114_1639 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1639 = true := by
  decide +kernel

end Collatz
