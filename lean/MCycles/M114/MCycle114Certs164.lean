import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 652..655
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_652 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_652 = true := by
  decide +kernel

theorem certs114_653 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_653 = true := by
  decide +kernel

theorem certs114_654 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_654 = true := by
  decide +kernel

theorem certs114_655 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_655 = true := by
  decide +kernel

end Collatz
