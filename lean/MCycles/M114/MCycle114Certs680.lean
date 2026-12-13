import MCycles.M114.MCycle114Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_114Def

/-!
# Certificates of the listed shapes of `data114`, chunks 2716..2719
-/

set_option Elab.async false
set_option maxRecDepth 400000
set_option maxHeartbeats 2000000

namespace Collatz

theorem certs114_2716 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2716 = true := by
  decide +kernel

theorem certs114_2717 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2717 = true := by
  decide +kernel

theorem certs114_2718 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2718 = true := by
  decide +kernel

theorem certs114_2719 : certsOK3D 114 20 grid111 grid3_114 data114.certs shapes114_2719 = true := by
  decide +kernel

end Collatz
