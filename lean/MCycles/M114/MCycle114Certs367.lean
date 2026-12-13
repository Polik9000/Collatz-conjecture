import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1464..1467
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1464 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1464 = true := by
  decide +kernel

theorem certs114_1465 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1465 = true := by
  decide +kernel

theorem certs114_1466 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1466 = true := by
  decide +kernel

theorem certs114_1467 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1467 = true := by
  decide +kernel

end Collatz
