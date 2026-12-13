import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1656..1659
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1656 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1656 = true := by
  decide +kernel

theorem certs114_1657 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1657 = true := by
  decide +kernel

theorem certs114_1658 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1658 = true := by
  decide +kernel

theorem certs114_1659 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1659 = true := by
  decide +kernel

end Collatz
