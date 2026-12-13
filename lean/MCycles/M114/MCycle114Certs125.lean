import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 496..499
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_496 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_496 = true := by
  decide +kernel

theorem certs114_497 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_497 = true := by
  decide +kernel

theorem certs114_498 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_498 = true := by
  decide +kernel

theorem certs114_499 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_499 = true := by
  decide +kernel

end Collatz
