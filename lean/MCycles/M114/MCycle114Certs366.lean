import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1460..1463
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1460 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1460 = true := by
  decide +kernel

theorem certs114_1461 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1461 = true := by
  decide +kernel

theorem certs114_1462 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1462 = true := by
  decide +kernel

theorem certs114_1463 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1463 = true := by
  decide +kernel

end Collatz
