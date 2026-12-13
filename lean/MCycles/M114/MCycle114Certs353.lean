import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1408..1411
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1408 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1408 = true := by
  decide +kernel

theorem certs114_1409 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1409 = true := by
  decide +kernel

theorem certs114_1410 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1410 = true := by
  decide +kernel

theorem certs114_1411 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1411 = true := by
  decide +kernel

end Collatz
