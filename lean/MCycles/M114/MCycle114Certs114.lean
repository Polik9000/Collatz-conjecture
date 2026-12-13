import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 452..455
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_452 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_452 = true := by
  decide +kernel

theorem certs114_453 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_453 = true := by
  decide +kernel

theorem certs114_454 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_454 = true := by
  decide +kernel

theorem certs114_455 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_455 = true := by
  decide +kernel

end Collatz
