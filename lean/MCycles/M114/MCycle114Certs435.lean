import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1736..1739
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1736 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1736 = true := by
  decide +kernel

theorem certs114_1737 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1737 = true := by
  decide +kernel

theorem certs114_1738 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1738 = true := by
  decide +kernel

theorem certs114_1739 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1739 = true := by
  decide +kernel

end Collatz
