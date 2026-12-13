import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1604..1607
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1604 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1604 = true := by
  decide +kernel

theorem certs114_1605 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1605 = true := by
  decide +kernel

theorem certs114_1606 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1606 = true := by
  decide +kernel

theorem certs114_1607 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1607 = true := by
  decide +kernel

end Collatz
