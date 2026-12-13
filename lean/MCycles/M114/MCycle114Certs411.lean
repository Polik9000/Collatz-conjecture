import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1640..1643
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1640 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1640 = true := by
  decide +kernel

theorem certs114_1641 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1641 = true := by
  decide +kernel

theorem certs114_1642 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1642 = true := by
  decide +kernel

theorem certs114_1643 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1643 = true := by
  decide +kernel

end Collatz
