import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2452..2455
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2452 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2452 = true := by
  decide +kernel

theorem certs114_2453 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2453 = true := by
  decide +kernel

theorem certs114_2454 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2454 = true := by
  decide +kernel

theorem certs114_2455 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2455 = true := by
  decide +kernel

end Collatz
