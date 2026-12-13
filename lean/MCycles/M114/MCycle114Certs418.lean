import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1668..1671
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1668 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1668 = true := by
  decide +kernel

theorem certs114_1669 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1669 = true := by
  decide +kernel

theorem certs114_1670 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1670 = true := by
  decide +kernel

theorem certs114_1671 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1671 = true := by
  decide +kernel

end Collatz
