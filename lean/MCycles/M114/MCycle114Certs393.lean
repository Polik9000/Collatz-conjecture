import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1568..1571
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1568 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1568 = true := by
  decide +kernel

theorem certs114_1569 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1569 = true := by
  decide +kernel

theorem certs114_1570 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1570 = true := by
  decide +kernel

theorem certs114_1571 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1571 = true := by
  decide +kernel

end Collatz
