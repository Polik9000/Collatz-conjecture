import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2696..2699
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2696 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2696 = true := by
  decide +kernel

theorem certs114_2697 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2697 = true := by
  decide +kernel

theorem certs114_2698 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2698 = true := by
  decide +kernel

theorem certs114_2699 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2699 = true := by
  decide +kernel

end Collatz
