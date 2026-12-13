import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1680..1683
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1680 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1680 = true := by
  decide +kernel

theorem certs114_1681 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1681 = true := by
  decide +kernel

theorem certs114_1682 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1682 = true := by
  decide +kernel

theorem certs114_1683 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1683 = true := by
  decide +kernel

end Collatz
