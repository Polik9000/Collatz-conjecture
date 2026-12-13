import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 464..467
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_464 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_464 = true := by
  decide +kernel

theorem certs114_465 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_465 = true := by
  decide +kernel

theorem certs114_466 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_466 = true := by
  decide +kernel

theorem certs114_467 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_467 = true := by
  decide +kernel

end Collatz
