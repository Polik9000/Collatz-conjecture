import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 524..527
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_524 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_524 = true := by
  decide +kernel

theorem certs114_525 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_525 = true := by
  decide +kernel

theorem certs114_526 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_526 = true := by
  decide +kernel

theorem certs114_527 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_527 = true := by
  decide +kernel

end Collatz
