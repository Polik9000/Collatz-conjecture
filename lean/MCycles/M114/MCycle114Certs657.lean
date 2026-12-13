import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2624..2627
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2624 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2624 = true := by
  decide +kernel

theorem certs114_2625 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2625 = true := by
  decide +kernel

theorem certs114_2626 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2626 = true := by
  decide +kernel

theorem certs114_2627 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2627 = true := by
  decide +kernel

end Collatz
