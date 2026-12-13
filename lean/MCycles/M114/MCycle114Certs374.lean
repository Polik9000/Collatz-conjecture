import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1492..1495
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1492 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1492 = true := by
  decide +kernel

theorem certs114_1493 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1493 = true := by
  decide +kernel

theorem certs114_1494 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1494 = true := by
  decide +kernel

theorem certs114_1495 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1495 = true := by
  decide +kernel

end Collatz
