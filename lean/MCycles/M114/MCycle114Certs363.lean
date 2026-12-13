import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1448..1451
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1448 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1448 = true := by
  decide +kernel

theorem certs114_1449 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1449 = true := by
  decide +kernel

theorem certs114_1450 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1450 = true := by
  decide +kernel

theorem certs114_1451 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1451 = true := by
  decide +kernel

end Collatz
