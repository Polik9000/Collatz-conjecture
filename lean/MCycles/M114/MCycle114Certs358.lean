import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1428..1431
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1428 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1428 = true := by
  decide +kernel

theorem certs114_1429 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1429 = true := by
  decide +kernel

theorem certs114_1430 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1430 = true := by
  decide +kernel

theorem certs114_1431 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1431 = true := by
  decide +kernel

end Collatz
