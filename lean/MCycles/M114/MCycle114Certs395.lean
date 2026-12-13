import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1576..1579
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1576 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1576 = true := by
  decide +kernel

theorem certs114_1577 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1577 = true := by
  decide +kernel

theorem certs114_1578 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1578 = true := by
  decide +kernel

theorem certs114_1579 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1579 = true := by
  decide +kernel

end Collatz
