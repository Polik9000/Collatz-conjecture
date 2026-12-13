import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1688..1691
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1688 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1688 = true := by
  decide +kernel

theorem certs114_1689 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1689 = true := by
  decide +kernel

theorem certs114_1690 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1690 = true := by
  decide +kernel

theorem certs114_1691 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1691 = true := by
  decide +kernel

end Collatz
