import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1672..1675
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1672 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1672 = true := by
  decide +kernel

theorem certs114_1673 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1673 = true := by
  decide +kernel

theorem certs114_1674 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1674 = true := by
  decide +kernel

theorem certs114_1675 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1675 = true := by
  decide +kernel

end Collatz
