import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2524..2527
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2524 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2524 = true := by
  decide +kernel

theorem certs114_2525 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2525 = true := by
  decide +kernel

theorem certs114_2526 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2526 = true := by
  decide +kernel

theorem certs114_2527 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2527 = true := by
  decide +kernel

end Collatz
