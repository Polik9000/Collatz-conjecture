import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2652..2655
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2652 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2652 = true := by
  decide +kernel

theorem certs114_2653 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2653 = true := by
  decide +kernel

theorem certs114_2654 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2654 = true := by
  decide +kernel

theorem certs114_2655 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2655 = true := by
  decide +kernel

end Collatz
