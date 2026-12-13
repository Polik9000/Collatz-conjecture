import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1508..1511
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1508 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1508 = true := by
  decide +kernel

theorem certs114_1509 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1509 = true := by
  decide +kernel

theorem certs114_1510 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1510 = true := by
  decide +kernel

theorem certs114_1511 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1511 = true := by
  decide +kernel

end Collatz
