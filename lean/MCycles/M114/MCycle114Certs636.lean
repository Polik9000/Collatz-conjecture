import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2540..2543
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2540 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2540 = true := by
  decide +kernel

theorem certs114_2541 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2541 = true := by
  decide +kernel

theorem certs114_2542 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2542 = true := by
  decide +kernel

theorem certs114_2543 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2543 = true := by
  decide +kernel

end Collatz
