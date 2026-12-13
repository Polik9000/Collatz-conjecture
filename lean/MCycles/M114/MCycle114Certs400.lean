import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1596..1599
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1596 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1596 = true := by
  decide +kernel

theorem certs114_1597 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1597 = true := by
  decide +kernel

theorem certs114_1598 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1598 = true := by
  decide +kernel

theorem certs114_1599 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1599 = true := by
  decide +kernel

end Collatz
