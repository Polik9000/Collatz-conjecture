import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 364..367
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_364 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_364 = true := by
  decide +kernel

theorem certs114_365 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_365 = true := by
  decide +kernel

theorem certs114_366 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_366 = true := by
  decide +kernel

theorem certs114_367 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_367 = true := by
  decide +kernel

end Collatz
