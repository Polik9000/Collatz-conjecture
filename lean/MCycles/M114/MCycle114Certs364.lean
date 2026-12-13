import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1452..1455
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1452 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1452 = true := by
  decide +kernel

theorem certs114_1453 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1453 = true := by
  decide +kernel

theorem certs114_1454 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1454 = true := by
  decide +kernel

theorem certs114_1455 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1455 = true := by
  decide +kernel

end Collatz
