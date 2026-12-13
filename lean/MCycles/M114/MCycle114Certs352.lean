import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 1404..1407
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_1404 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1404 = true := by
  decide +kernel

theorem certs114_1405 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1405 = true := by
  decide +kernel

theorem certs114_1406 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1406 = true := by
  decide +kernel

theorem certs114_1407 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_1407 = true := by
  decide +kernel

end Collatz
